#include "allocator.h"
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <string.h>

#define NUM_BLOCKS 1000
#define BLOCK_SIZE 64

static long diff_ns(struct timespec a, struct timespec b) {
    return (b.tv_sec - a.tv_sec) * 1000000000L + (b.tv_nsec - a.tv_nsec);
}

int main(void) {
    srand(42);
    pool_init(BLOCK_SIZE, NUM_BLOCKS);

    void* ptrs[500];

    /* --- Basic alloc/free cycle --- */
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);
    for (int i = 0; i < 500; i++) ptrs[i] = pool_alloc();
    for (int i = 0; i < 500; i++) pool_free(ptrs[i]);
    clock_gettime(CLOCK_MONOTONIC, &t1);
    printf("500 alloc + 500 free: %ld ns\n", diff_ns(t0, t1));

    /* --- Randomised mixed alloc/free --- */
    void* live[NUM_BLOCKS];
    memset(live, 0, sizeof(live));
    int allocated = 0;
    for (int round = 0; round < 2000; round++) {
        if (allocated < NUM_BLOCKS && (allocated == 0 || rand() % 2)) {
            live[allocated++] = pool_alloc();
        } else if (allocated > 0) {
            int idx = rand() % allocated;
            pool_free(live[idx]);
            live[idx] = live[--allocated];
        }
    }
    for (int i = 0; i < allocated; i++) pool_free(live[i]);

    /* --- Deliberate bugs for Memcheck to catch --- */
#ifdef INJECT_BUGS
    void* p = pool_alloc();
    pool_free(p);
    /* use-after-free */
    ((char*)p)[0] = 0xAB;
    /* double-free */
    pool_free(p);
#endif

    pool_destroy();
    printf("Done.\n");
    return 0;
}
