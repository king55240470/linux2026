/* 课堂示例的对照版，所有并发访问都受同一把互斥锁保护。 */
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { THREADS = 4, LOOPS = 1000000 };
static pthread_mutex_t mutex = PTHREAD_MUTEX_INITIALIZER;
static long counter;

static void check(int code, const char *where)
{
    if (code != 0) {
        fprintf(stderr, "%s: %s\n", where, strerror(code));
        exit(EXIT_FAILURE);
    }
}

static void *worker(void *arg)
{
    const int id = *(const int *)arg;
    long snapshot = 0;
    for (int i = 0; i < LOOPS; ++i) {
        check(pthread_mutex_lock(&mutex), "lock");
        snapshot = ++counter;  /* 取到自己最后一次递增的结果 */
        check(pthread_mutex_unlock(&mutex), "unlock");
    }
    printf("thread %d done, snapshot=%ld\n", id, snapshot);
    return NULL;
}

int main(void)
{
    pthread_t threads[THREADS];
    int ids[THREADS];
    for (int i = 0; i < THREADS; ++i) {
        ids[i] = i;
        check(pthread_create(&threads[i], NULL, worker, &ids[i]), "create");
    }
    for (int i = 0; i < THREADS; ++i)
        check(pthread_join(threads[i], NULL), "join");
    check(pthread_mutex_destroy(&mutex), "destroy");
    const long expected = (long)THREADS * LOOPS;
    printf("final counter = %ld (expected %ld)\n", counter, expected);
    return counter != expected;
}
