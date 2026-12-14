#include <lean/lean.h>
#include <arpa/inet.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <signal.h>
#include <stdint.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <unistd.h>

LEAN_EXPORT lean_obj_res vs_tcp_listen(uint32_t port, lean_obj_arg w) {
    signal(SIGPIPE, SIG_IGN);
    int fd = socket(AF_INET, SOCK_STREAM, 0);
    if (fd < 0) return lean_io_result_mk_ok(lean_box_uint32(0xFFFFFFFFu));
    int opt = 1;
    setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));
    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = htonl(INADDR_ANY);
    addr.sin_port = htons((uint16_t)port);
    if (bind(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
        close(fd);
        return lean_io_result_mk_ok(lean_box_uint32(0xFFFFFFFFu));
    }
    if (listen(fd, 64) < 0) {
        close(fd);
        return lean_io_result_mk_ok(lean_box_uint32(0xFFFFFFFFu));
    }
    return lean_io_result_mk_ok(lean_box_uint32((uint32_t)fd));
}

LEAN_EXPORT lean_obj_res vs_tcp_accept(uint32_t listen_fd, lean_obj_arg w) {
    int cfd = accept((int)listen_fd, NULL, NULL);
    if (cfd < 0) return lean_io_result_mk_ok(lean_box_uint32(0xFFFFFFFFu));
    struct timeval tv;
    tv.tv_sec = 2;
    tv.tv_usec = 0;
    setsockopt(cfd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));
    return lean_io_result_mk_ok(lean_box_uint32((uint32_t)cfd));
}

static int find_header_end(const uint8_t *buf, size_t len) {
    if (len < 4) return -1;
    for (size_t i = 0; i + 3 < len; i++) {
        if (buf[i] == '\r' && buf[i+1] == '\n' && buf[i+2] == '\r' && buf[i+3] == '\n') {
            return (int)(i + 4);
        }
    }
    return -1;
}

static size_t parse_cl_hint(const uint8_t *buf, size_t hdr_end) {
    /* Case-insensitive scan for Content-Length: <num> to know how many body bytes to read.
       Full RFC 9112 CL+TE / conflicting-CL validation is still enforced in verified Lean 4. */
    const char *needle = "content-length:";
    size_t nlen = 15;
    for (size_t i = 0; i + nlen < hdr_end; i++) {
        if (i > 0 && buf[i - 1] != '\n') continue;
        size_t j = 0;
        for (; j < nlen; j++) {
            uint8_t c = buf[i + j];
            if (c >= 'A' && c <= 'Z') c = (uint8_t)(c + 32);
            if (c != (uint8_t)needle[j]) break;
        }
        if (j == nlen) {
            size_t k = i + nlen;
            while (k < hdr_end && (buf[k] == ' ' || buf[k] == '\t')) k++;
            size_t val = 0;
            while (k < hdr_end && buf[k] >= '0' && buf[k] <= '9') {
                val = val * 10 + (size_t)(buf[k] - '0');
                if (val > 65536) return 65536;
                k++;
            }
            return val;
        }
    }
    return 0;
}

LEAN_EXPORT lean_obj_res vs_tcp_read(uint32_t fd, uint32_t max_bytes, lean_obj_arg w) {
    if (max_bytes > 65536) max_bytes = 65536;
    lean_object *arr = lean_alloc_sarray(1, 0, max_bytes);
    uint8_t *buf = lean_sarray_cptr(arr);
    size_t total = 0;
    int hdr_end = -1;
    size_t target = 0;

    while (total < max_bytes) {
        ssize_t n = recv((int)fd, buf + total, max_bytes - total, 0);
        if (n <= 0) break;
        total += (size_t)n;
        if (hdr_end < 0) {
            hdr_end = find_header_end(buf, total);
            if (hdr_end >= 0) {
                size_t cl = parse_cl_hint(buf, (size_t)hdr_end);
                target = (size_t)hdr_end + cl;
                if (target > max_bytes) target = max_bytes;
            }
        }
        if (hdr_end >= 0 && total >= target) break;
    }

    lean_sarray_set_size(arr, total);
    return lean_io_result_mk_ok(arr);
}

LEAN_EXPORT lean_obj_res vs_tcp_write(uint32_t fd, b_lean_obj_arg data, lean_obj_arg w) {
    const uint8_t *buf = lean_sarray_cptr(data);
    size_t total = lean_sarray_size(data);
    size_t sent = 0;
    while (sent < total) {
        ssize_t n = send((int)fd, buf + sent, total - sent, 0);
        if (n <= 0) break;
        sent += (size_t)n;
    }
    return lean_io_result_mk_ok(lean_box(0));
}

LEAN_EXPORT lean_obj_res vs_tcp_close(uint32_t fd, lean_obj_arg w) {
    if (fd != 0xFFFFFFFFu) close((int)fd);
    return lean_io_result_mk_ok(lean_box(0));
}

LEAN_EXPORT lean_obj_res vs_fsync_path(b_lean_obj_arg path_obj, lean_obj_arg w) {
    const char *p = lean_string_cstr(path_obj);
    int fd = open(p, O_RDONLY);
    if (fd >= 0) {
        fsync(fd);
        close(fd);
    }
    return lean_io_result_mk_ok(lean_box(0));
}

LEAN_EXPORT lean_obj_res vs_tcp_read_tls_record(uint32_t fd, lean_obj_arg w) {
    uint8_t hdr[5];
    size_t got = 0;
    while (got < 5) {
        ssize_t n = recv((int)fd, hdr + got, 5 - got, 0);
        if (n <= 0) {
            lean_object *empty = lean_alloc_sarray(1, 0, 0);
            return lean_io_result_mk_ok(empty);
        }
        got += (size_t)n;
    }
    size_t body_len = ((size_t)hdr[3] << 8) | (size_t)hdr[4];
    if (body_len > 18432) {
        lean_object *empty = lean_alloc_sarray(1, 0, 0);
        return lean_io_result_mk_ok(empty);
    }
    size_t total_len = 5 + body_len;
    lean_object *arr = lean_alloc_sarray(1, total_len, total_len);
    uint8_t *buf = lean_sarray_cptr(arr);
    memcpy(buf, hdr, 5);
    size_t body_got = 0;
    while (body_got < body_len) {
        ssize_t n = recv((int)fd, buf + 5 + body_got, body_len - body_got, 0);
        if (n <= 0) {
            lean_sarray_set_size(arr, 5 + body_got);
            return lean_io_result_mk_ok(arr);
        }
        body_got += (size_t)n;
    }
    return lean_io_result_mk_ok(arr);
}
