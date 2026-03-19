# Notes

- Questions:
- `malloc(size)` allocates `size` bytes on the heap and returns a pointer to the new block, or `NULL` if allocation fails. The memory is uninitialized.
- `realloc(ptr, new_size)` resizes a heap block that was allocated earlier. It may return the same pointer or move the block to a new location. On failure it returns `NULL` and the original block is still valid, so the result should be stored in a temporary pointer first.
- `free(ptr)` releases a heap block previously allocated by `malloc`, `calloc`, or `realloc`. After `free`, that pointer must not be dereferenced again.
- `another_queue_free(Queue **queue)` takes a pointer to the caller's pointer, so it can both free the queue and set the caller's variable to `NULL`. That avoids leaving a dangling pointer behind after `free`.

- Exercise 3 gdb Q&A:
- Compile with the provided `Makefile`: `make`
- The `Makefile` already includes `-g` in `CFLAGS`, so `./lab2` has debug information for gdb
- Start gdb with `gdb ./lab2`
- 1. How do you pass command line arguments to a program when using gdb?
- Use `set args arg1 arg2`, then `run`. You can also use `run arg1 arg2`.
- 2. How do you set a breakpoint which only occurs when a set of conditions is true?
- Use `break LOCATION if CONDITION`, for example `break main.c:14 if i == 10`.
- To cancel a breakpoint, use `delete BREAKPOINT_NUMBER`, for example `delete 1`. You can check breakpoint numbers with `info breakpoints`.
- 3. How do you execute the next line of C code in the program after stopping at a breakpoint?
- Use `next`.
- 4. How do you debug inside the function instead of running the whole function call at once?
- Use `step`.
- 5. How do you resume the program after stopping at a breakpoint?
- Use `continue`.
- 6. How can you see the value of a variable or expression in gdb?
- Use `print EXPR`, for example `print queue` or `print 1+2`.
- 7. How do you configure gdb so it prints the value of a variable after every step?
- Use `display EXPR`, for example `display i`.
- 8. How do you print a list of all variables and their values in the current function?
- Use `info locals`.
- 9. How do you exit out of gdb?
- Use `quit`.

- Checkoff notes:
- Verified `gdb` starts on `./lab2`, `break main` stops at `main`, and `next`, `step`, `print`, `display`, and `info locals` work on this build.

```
cd ~/projects/cs110/labs/lab-02/work/lab2
make
gdb ./lab2
break main
set args arg1 arg2
run
next
step
print queue
print 1+2
display i
info locals
continue
quit
```
