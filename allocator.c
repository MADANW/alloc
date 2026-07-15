#include "allocator.h"
#include <sys/mman.h>
#include <stdint.h>
#include <stdio.h>

typedef struct FreeNode {
    struct FreeNode* next;
} FreeNode;

static void*     pool_base   = NULL;
static FreeNode* free_list   = NULL;
static size_t    g_block_size;
static size_t    g_num_blocks;

void pool_init(size_t block_size, size_t num_blocks) {
    if (block_size < sizeof(FreeNode)) block_size = sizeof(FreeNode);
    g_block_size = block_size;
    g_num_blocks = num_blocks;

    size_t total = block_size * num_blocks;
    pool_base = mmap(NULL, total, PROT_READ | PROT_WRITE,
                      MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);

    free_list = NULL;
    for (size_t i = 0; i < num_blocks; i++) {
        FreeNode* node = (FreeNode*)((char*)pool_base + i * block_size);
        node->next = free_list;
        free_list = node;
    }
}

void* pool_alloc(void) {
    if (!free_list) return NULL;
    FreeNode* node = free_list;
    free_list = free_list->next;
    return (void*)node;
}

void pool_free(void* ptr) {
    FreeNode* node = (FreeNode*)ptr;
    node->next = free_list;
    free_list = node;
}

void pool_destroy(void) {
    munmap(pool_base, g_block_size * g_num_blocks);
    pool_base = NULL;
    free_list = NULL;
}
