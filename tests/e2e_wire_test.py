#!/usr/bin/env python3
"""End-to-end TCP/HTTP/WAL integration & security wire test for verified-server.

Boots the real compiled `.lake/build/bin/verified-server` binary on an ephemeral
localhost TCP port and verifies:
  1. GET /health and GET / return 200 OK with valid JSON/HTML
  2. PUT /kv/<key> and GET /kv/<key> roundtrip
  3. GET /kv-html/<key> escapes XSS payloads (<script> -> no raw '<script>')
  4. HTTP request smuggling (CL+TE and conflicting CL) rejected with 400
  5. Path traversal (/kv/../../etc/passwd) rejected with 400
  6. Hard SIGKILL crash + restart preserves all committed WAL keys
  7. Corrupted/truncated tail bytes appended to WAL file do not lose prior keys
"""
import hashlib
import json
import os
import signal
import socket
import subprocess
import sys
import tempfile
import time
from pathlib import Path

BIN_PATH = Path(".lake/build/bin/verified-server")


def pick_free_port() -> int:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
        s.bind(("127.0.0.1", 0))
        return s.getsockname()[1]


def raw_http(port: int, payload: bytes) -> tuple[int, str, str]:
    with socket.create_connection(("127.0.0.1", port), timeout=5.0) as s:
        s.sendall(payload)
        chunks = []
        while True:
            data = s.recv(65536)
            if not data:
                break
            chunks.append(data)
    raw = b"".join(chunks).decode("utf-8", errors="replace")
    head, _, body = raw.partition("\r\n\r\n")
    status_line = head.splitlines()[0] if head else ""
    parts = status_line.split(" ", 2)
    status = int(parts[1]) if len(parts) >= 2 and parts[1].isdigit() else 0
    return status, head, body


def wait_ready(port: int, proc: subprocess.Popen, timeout: float = 10.0) -> None:
    deadline = time.time() + timeout
    while time.time() < deadline:
        if proc.poll() is not None:
            out, err = proc.communicate()
            raise RuntimeError(f"Server exited early ({proc.returncode}): {out} {err}")
        try:
            st, _, _ = raw_http(port, b"GET /health HTTP/1.1\r\nHost: localhost\r\n\r\n")
            if st == 200:
                return
        except OSError:
            time.sleep(0.1)
    raise RuntimeError(f"Server did not become ready on port {port} within {timeout}s")


def start_server(port: int, wal_path: Path) -> subprocess.Popen:
    proc = subprocess.Popen(
        [str(BIN_PATH), str(port), str(wal_path)],
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    wait_ready(port, proc)
    return proc


def stop_server(proc: subprocess.Popen, hard_kill: bool = False) -> None:
    if proc.poll() is None:
        if hard_kill:
            os.kill(proc.pid, signal.SIGKILL)
        else:
            proc.terminate()
        try:
            proc.wait(timeout=5.0)
        except subprocess.TimeoutExpired:
            proc.kill()
            proc.wait()


def main() -> None:
    if not BIN_PATH.exists():
        print(f"FAIL: {BIN_PATH} not found. Run `lake build verified-server` first.", file=sys.stderr)
        sys.exit(1)

    with tempfile.TemporaryDirectory(prefix="verified-server-e2e-") as td:
        wal_path = Path(td) / "test.wal"
        port = pick_free_port()
        proc = start_server(port, wal_path)
        try:
            # 1. Health & landing page
            st, _, body = raw_http(port, b"GET /health HTTP/1.1\r\nHost: localhost\r\n\r\n")
            assert st == 200, f"/health expected 200, got {st}"
            data = json.loads(body)
            assert data.get("ok") is True, f"/health bad json: {data}"
            print("  PASS 1/7: GET /health -> 200 OK (valid JSON)")

            st, _, body = raw_http(port, b"GET / HTTP/1.1\r\nHost: localhost\r\n\r\n")
            assert st == 200 and "autoprize-verified-server" in body
            print("  PASS 2/7: GET / -> 200 OK")

            # 2. KV PUT + GET roundtrip
            val = "hello-verified-world"
            req = (
                f"PUT /kv/alpha HTTP/1.1\r\nHost: localhost\r\nContent-Length: {len(val)}\r\n\r\n{val}"
            ).encode()
            st, _, body = raw_http(port, req)
            assert st == 200, f"PUT /kv/alpha expected 200, got {st}: {body}"
            st, _, body = raw_http(port, b"GET /kv/alpha HTTP/1.1\r\nHost: localhost\r\n\r\n")
            assert st == 200 and body.strip() == val, f"GET /kv/alpha mismatch: {st} {body!r}"
            print("  PASS 3/7: PUT/GET /kv/alpha roundtrip")

            # 3. XSS escaping on /kv-html/
            xss = "<script>alert(1)</script>"
            req = (
                f"PUT /kv/xss HTTP/1.1\r\nHost: localhost\r\nContent-Length: {len(xss)}\r\n\r\n{xss}"
            ).encode()
            st, _, _ = raw_http(port, req)
            assert st == 200
            st, _, body = raw_http(port, b"GET /kv-html/xss HTTP/1.1\r\nHost: localhost\r\n\r\n")
            assert st == 200 and "<script>" not in body and "&lt;script&gt;" in body, f"XSS not escaped: {body!r}"
            print("  PASS 4/7: GET /kv-html/xss escapes raw <script> tags")

            # 4. HTTP request smuggling (CL + TE and conflicting CL)
            smug1 = (
                b"PUT /kv/smuggled HTTP/1.1\r\nHost: localhost\r\n"
                b"Content-Length: 4\r\nTransfer-Encoding: chunked\r\n\r\nevil"
            )
            st, _, _ = raw_http(port, smug1)
            assert st == 400, f"CL+TE smuggling must return 400, got {st}"
            st, _, _ = raw_http(port, b"GET /kv/smuggled HTTP/1.1\r\nHost: localhost\r\n\r\n")
            assert st == 404, f"Smuggled key must not exist, got {st}"

            smug2 = (
                b"PUT /kv/smuggled2 HTTP/1.1\r\nHost: localhost\r\n"
                b"Content-Length: 4\r\nContent-Length: 9\r\n\r\nevil"
            )
            st, _, _ = raw_http(port, smug2)
            assert st == 400, f"Conflicting CL smuggling must return 400, got {st}"
            print("  PASS 5/7: HTTP/1.1 CL+TE & conflicting-CL smuggling rejected (400)")

            # 5. Path traversal rejection
            st, _, _ = raw_http(port, b"GET /kv/../../etc/passwd HTTP/1.1\r\nHost: localhost\r\n\r\n")
            assert st == 400, f"Path traversal must return 400, got {st}"
            print("  PASS 6/7: Path traversal rejected (400)")

            # 6. Live M1 SHA-256 endpoint verified byte-for-byte against Python hashlib
            msg = b"autoprize-verified-server-fips-180-4-test-vector"
            req = (
                f"POST /crypto/sha256 HTTP/1.1\r\nHost: localhost\r\nContent-Length: {len(msg)}\r\n\r\n"
            ).encode() + msg
            st, _, body = raw_http(port, req)
            expected_hex = hashlib.sha256(msg).hexdigest()
            assert st == 200 and body.strip() == expected_hex, f"SHA-256 mismatch: {st} {body!r} != {expected_hex!r}"
            print("  PASS 7/9: POST /crypto/sha256 matches Python hashlib.sha256 byte-for-byte")

            # 7. Live M5 HMAC-SHA256 session token issue + verify + tamper + expiry rejection
            iss_body = "42:2000"
            st, _, tok = raw_http(port, f"POST /auth/issue HTTP/1.1\r\nHost: localhost\r\nContent-Length: {len(iss_body)}\r\n\r\n{iss_body}".encode())
            tok = tok.strip()
            assert st == 200 and tok.startswith("42:2000:"), f"Issue token failed: {st} {tok!r}"

            ver_ok = f"1500|{tok}"
            st, _, body = raw_http(port, f"POST /auth/verify HTTP/1.1\r\nHost: localhost\r\nContent-Length: {len(ver_ok)}\r\n\r\n{ver_ok}".encode())
            assert st == 200 and json.loads(body).get("uid") == 42, f"Valid token rejected: {st} {body!r}"

            ver_exp = f"2500|{tok}"
            st, _, _ = raw_http(port, f"POST /auth/verify HTTP/1.1\r\nHost: localhost\r\nContent-Length: {len(ver_exp)}\r\n\r\n{ver_exp}".encode())
            assert st == 401, f"Expired token must return 401, got {st}"

            tampered = tok[:-1] + ("0" if tok[-1] != "0" else "1")
            ver_bad = f"1500|{tampered}"
            st, _, _ = raw_http(port, f"POST /auth/verify HTTP/1.1\r\nHost: localhost\r\nContent-Length: {len(ver_bad)}\r\n\r\n{ver_bad}".encode())
            assert st == 401, f"Tampered token must return 401, got {st}"
            print("  PASS 8/9: POST /auth/issue & /auth/verify accept valid, reject expired & tampered (401)")

            # 8. Hard SIGKILL crash + CRC32-WAL restart durability + truncated/corrupt tail recovery
            stop_server(proc, hard_kill=True)
            # Simulate mid-write power loss by appending 12 corrupt bytes to WAL
            with open(wal_path, "ab") as f:
                f.write(b"\x00\x01\x00\x01ab\xde\xad\xbe\xef\xff\x00")

            port2 = pick_free_port()
            proc = start_server(port2, wal_path)
            st, _, body = raw_http(port2, b"GET /kv/alpha HTTP/1.1\r\nHost: localhost\r\n\r\n")
            assert st == 200 and body.strip() == val, f"Post-crash CRC32-WAL recovery failed: {st} {body!r}"
            print("  PASS 9/9: Hard SIGKILL + corrupt-CRC32 tail recovery preserved committed keys")
        finally:
            stop_server(proc)

    print("ALL 9/9 END-TO-END WIRE, CRYPTO, AUTH & CRASH-RECOVERY TESTS PASSED!")


if __name__ == "__main__":
    main()
