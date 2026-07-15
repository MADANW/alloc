# Custom Memory Allocator + Valgrind Profiling

A fixed-size pool allocator built from scratch in C, profiled and debugged with Valgrind (Memcheck, Cachegrind, Callgrind).

## Build

```bash
make          # builds test_harness and test_harness_bugs
```

## Run

```bash
./test_harness
```

## Valgrind

```bash
# Memcheck (bug detection)
valgrind --leak-check=full --track-origins=yes ./test_harness_bugs

# Cachegrind (cache profiling)
valgrind --tool=cachegrind ./test_harness
cg_annotate cachegrind.out.<pid>

# Callgrind (call profiling)
valgrind --tool=callgrind ./test_harness
callgrind_annotate callgrind.out.<pid>
```

> Note: Valgrind requires Linux (native or WSL2). It does not run on macOS ARM.

## Project Structure

- `allocator.h` / `allocator.c` — pool allocator implementation
- `test_harness.c` — randomised alloc/free test + timing + optional injected bugs
- `Makefile` — build targets

## References

- [Valgrind manual](https://valgrind.org/docs/manual/manual.html)
- "What Every Programmer Should Know About Memory" — Ulrich Drepper
