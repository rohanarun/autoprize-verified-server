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

LEAN_EXPORT lean_obj_res vs_tcp_read(uint32_t fd, uint32_t max_bytes, lean_obj_arg w) {
    if (max_bytes > 65536) max_bytes = 65536;
    lean_object *arr = lean_alloc_sarray(1, 0, max_bytes);
    uint8_t *buf = lean_sarray_cptr(arr);
    ssize_t n = recv((int)fd, buf, max_bytes, 0);
    if (n > 0) {
        lean_sarray_set_size(arr, (size_t)n);
    }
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
