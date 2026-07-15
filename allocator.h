#ifndef ALLOCATOR_H
#define ALLOCATOR_H
#include <stddef.h>

void  pool_init(size_t block_size, size_t num_blocks);
void* pool_alloc(void);
void  pool_free(void* ptr);
void  pool_destroy(void);

#endif
