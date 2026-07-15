CC      = gcc
CFLAGS  = -g -O0 -Wall -Wextra

all: test_harness test_harness_bugs

test_harness: allocator.c test_harness.c allocator.h
	$(CC) $(CFLAGS) allocator.c test_harness.c -o test_harness

test_harness_bugs: allocator.c test_harness.c allocator.h
	$(CC) $(CFLAGS) -DINJECT_BUGS allocator.c test_harness.c -o test_harness_bugs

clean:
	rm -f test_harness test_harness_bugs cachegrind.out.* callgrind.out.*

.PHONY: all clean
