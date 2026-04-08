# HW 03

Source: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/homeworks/hw3.html>

## Assignment

Homework 3 is a C programming assignment on building a vLLM-style PagedAttention memory manager. The implementation target is `llm_memory.c`, where the allocator manages a physical memory pool using a 2-level block table, reference counting, and copy-on-write.

## Core Model

- Physical memory is divided into fixed `64`-byte blocks.
- One KV record is one `int` (`4` bytes), so each block stores `16` KV records.
- Each sequence uses a 2-level block table with L1 size `16` and L2 size `16`.
- Maximum logical blocks per sequence: `256`
- The engine tracks per-block reference counts and a doubly linked intrusive list of active sequences.

## Required APIs

- `LLMEngine* llm_init(void *pool_addr, size_t pool_size);`
- `Sequence* create_sequence(LLMEngine *engine, int seq_id, int initial_kv_len);`
- `int free_sequence(LLMEngine *engine, int seq_id);`
- `Sequence* fork_sequence(LLMEngine *engine, int parent_seq_id, int new_seq_id);`
- `int append_kv(LLMEngine *engine, int seq_id, int kv_data);`
- `int llm_destroy(LLMEngine *engine);`

## Strict Constraints

- Any API receiving `LLMEngine *engine` must check `engine == NULL` first and return `NULL` or `-1`.
- Follow the required validation order: basic validity, then ID checks, then resource probing.
- Physical block allocation must use first-fit search from block `0` upward.
- Do not zero or otherwise modify a physical block during `create_sequence`.
- Update `free_local_blocks` consistently when blocks become allocated or fully freed.
- `free_sequence` must scan all `16` L1 slots and must not stop early on `NULL`.
- `append_kv` must enforce out-of-memory checks before any state mutation.
- Copy-on-write must copy exactly `64` bytes when a shared block needs to become private.

## Task Breakdown

1. Initialize the engine and `ref_count` array from the provided memory pool.
2. Create and free sequences with correct block-table allocation and cleanup.
3. Fork a sequence by copying block-table metadata while sharing physical blocks.
4. Append KV data using logical-to-physical translation, first-fit allocation, and copy-on-write.
5. Destroy the engine without freeing the injected memory pool itself.

## Compilation

The homework page specifies these strict flags:

```bash
gcc -std=c11 -Wall -Wextra -Wpedantic -Werror -O2 -ggdb -c llm_memory.c -o llm_memory.o
```

When linking with a grader or main program:

```bash
gcc -std=c11 -Wall -Wextra -Wpedantic -Werror -O2 -ggdb llm_memory.c <grader_or_main>.c -o <program>
```

Warnings are treated as errors, and the implementation is expected to pass memory checks such as Valgrind without leaks.

## Submission Notes

- Accept the GitHub Classroom assignment from the homework page.
- Clone the generated repository to the Ubuntu environment.
- Push completed work to GitHub.
- Submit through Gradescope by linking the GitHub repository.

## Academic Integrity

All submitted work must be your own and must follow the course academic integrity policy.
