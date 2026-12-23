// POSIX functions missing from newlib/Vita but referenced by the Rust standard library.
#include <errno.h>
#include <pthread.h>
#include <stdlib.h>
#include <psp2/kernel/cpu.h>
#include <psp2/kernel/threadmgr.h>
#include <sys/types.h>
#include <sys/stat.h>

int symlink(const char *a, const char *b) { (void)a; (void)b; errno = ENOSYS; return -1; }
int dup2(int a, int b) { (void)a; (void)b; errno = ENOSYS; return -1; }
int mkfifo(const char *p, mode_t m) { (void)p; (void)m; errno = ENOSYS; return -1; }
int lchown(const char *p, uid_t u, gid_t g) { (void)p; (void)u; (void)g; errno = ENOSYS; return -1; }
int fchown(int fd, uid_t u, gid_t g) { (void)fd; (void)u; (void)g; errno = ENOSYS; return -1; }
ssize_t readlink(const char *p, char *b, size_t n) { (void)p; (void)b; (void)n; errno = ENOSYS; return -1; }
pid_t getppid(void) { return 1; }

// vitaGL's boot splash (its logo during vglInit) is replaced by our own loading screen; linked with --wrap=invoke_splashscreen.
void __wrap_invoke_splashscreen(void) {}

// The engine's own threads (it reads pictures and fonts on them) stay off the cores of the game and the display: one that
// landed on the game's core held it until a large picture was decoded. Linked with --wrap=pthread_create.
typedef struct { void *(*run)(void *); void *arg; } Worker;
static void *worker_main(void *p) {
    Worker w = *(Worker *)p;
    free(p);
    sceKernelChangeThreadCpuAffinityMask(sceKernelGetThreadId(), SCE_KERNEL_CPU_MASK_USER_2);
    return w.run(w.arg);
}
int __real_pthread_create(pthread_t *t, const pthread_attr_t *attr, void *(*run)(void *), void *arg);
int __wrap_pthread_create(pthread_t *t, const pthread_attr_t *attr, void *(*run)(void *), void *arg) {
    Worker *w = malloc(sizeof *w);
    if (!w) return ENOMEM;
    *w = (Worker){run, arg};
    int r = __real_pthread_create(t, attr, worker_main, w);
    if (r) free(w);
    return r;
}
