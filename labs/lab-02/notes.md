# Notes

- Questions:
- `malloc(size)` allocates `size` bytes on the heap and returns a pointer to the new block, or `NULL` if allocation fails. The memory is uninitialized.
- `realloc(ptr, new_size)` resizes a heap block that was allocated earlier. It may return the same pointer or move the block to a new location. On failure it returns `NULL` and the original block is still valid, so the result should be stored in a temporary pointer first.
- `free(ptr)` releases a heap block previously allocated by `malloc`, `calloc`, or `realloc`. After `free`, that pointer must not be dereferenced again.
- Implementation notes:
- `another_queue_free(Queue **queue)` takes a pointer to the caller's pointer, so it can both free the queue and set the caller's variable to `NULL`. That avoids leaving a dangling pointer behind after `free`.
- Checkoff notes:
