/-
  Executable ByteArray core wiring for autoprize-verified-server.
  As community proofs for Layer 13 (Executable ByteArray Crypto, TLS 1.3, HTTP/1.1-3,
  TCP/IP/DNS/QUIC, Server Runtime/AuthZ, and Database/WAL/B-Tree) are solved on
  https://autoprize.org/challenges, their verified implementations plug directly in here.
-/

namespace VerifiedServerCore

def encodeFrameHdr (tag : UInt8) (len : Nat) : ByteArray :=
  ByteArray.mk #[tag, UInt8.ofNat (len / 256), UInt8.ofNat (len % 256)]

def decodeFrameHdr (b : ByteArray) : Option (UInt8 × Nat) :=
  if 3 ≤ b.size then
    some (b.get! 0, (b.get! 1).toNat * 256 + (b.get! 2).toNat)
  else none

theorem frameHdr_roundtrip (tag : UInt8) (len : Nat) (h : len < 65536) :
    decodeFrameHdr (encodeFrameHdr tag len) = some (tag, len) := by
  unfold decodeFrameHdr encodeFrameHdr
  simp [ByteArray.size, ByteArray.get!, UInt8.toNat_ofNat]
  omega

def handleBytes (req : ByteArray) : ByteArray :=
  match decodeFrameHdr req with
  | some (tag, _) => encodeFrameHdr tag req.size
  | none => encodeFrameHdr 0xFF 0

end VerifiedServerCore
