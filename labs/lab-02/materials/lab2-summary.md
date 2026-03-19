# Lab 2 – Summary and Checklist

Source: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/Lab2.html>

---

## Goals

- Perform specific bit manipulations through compositions of bit operations.
- Learn the C debugger and gain practical experience using `gdb` to debug C programs.
- Identify potential issues with dynamic memory management.

---

## Setup

Extract the provided archive:

```bash
tar -xvf lab2.tar
```

---

## Exercise 1 – git init; git add; git commit

After extracting `lab2.tar`, initialize a git repository in the `lab2` directory and make your first commit.

```bash
tar -xvf lab2.tar
cd lab2
git init
git add .
git commit -m "initial commit"
```

**tar reference:**

| Command | Meaning |
|---|---|
| `tar -xvf lab2.tar` | extract (`-x` extract, `-v` verbose, `-f` filename) |
| `tar -cvf archive.tar f1 f2` | create an archive |
| `tar -xzvf archive.tar.gz` | extract gzip-compressed archive (`-z`) |
| `tar -tf lab2.tar` | list contents without extracting (`-t`) |

---

## Exercise 2 – Queue

Read `queue.h` and `queue.c`. The four declared functions are:

```c
Queue *queue_create(void);
void   push(Queue *queue, double element);
double back(Queue *queue);
void   queue_free(Queue *queue);
```

Before proceeding, explain to the TA what `malloc()`, `realloc()`, and `free()` do.

### Subtasks (commit after each)

1. Handle `malloc()` / `realloc()` failure – check the return value and respond gracefully.
2. Add a **null check** for `Queue *queue` at the start of every function.
3. In `back()`, handle the case where the queue is empty.
4. Add `void another_queue_free(Queue **queue)` and explain why a double-pointer can be beneficial.

> Commit only source files – no executables or `.o` files.  
> Always compile via the provided `Makefile`.

---

## Exercise 3 – Catch those bugs! (gdb / cgdb)

### Installation

```bash
sudo apt install cgdb   # or: sudo apt install gdb
```

### Compile with debug info

Always add `-g` when you want to debug with gdb:

```bash
gcc -std=c11 -Wall -Wextra -Wpedantic -Werror -Wvla -g -O0 -o lab2 <files>
```

### Start the debugger

```bash
cgdb ./lab2
# or
gdb  ./lab2
```

### Action items

1. Set a breakpoint at `main`.
2. Use `run` to start execution.
3. Use `step` (or `next`) to advance line by line.

> If you accidentally step **into** a library function (e.g. `printf`) and see `printf.c: No such file or directory`, use `finish` to return, then prefer `next` instead of `step` for such calls.

### GDB questions to answer

1. How do you pass command-line arguments inside gdb?
2. How do you set a **conditional** breakpoint?
3. How do you execute the next line of C code after stopping?
4. How do you step *into* a function instead of over it?
5. How do you resume execution after a breakpoint?
6. How do you print the value of a variable or expression?
7. How do you configure gdb to print a variable after every step?
8. How do you print all local variables and their values?
9. How do you exit gdb?

Reference card: `gdb5-refcard.pdf` (also in `materials/`).

---

## Exercise 4 – Memory Management

> Not checked off at the end of lab, but required for all future submissions.  
> All submitted code must be free of memory errors.

### AddressSanitizer (ASan) – fast, requires recompilation

```bash
gcc -Wpedantic -Wall -Wextra -Wvla -Werror -std=c11 -g -O0 \
    -fsanitize=address,undefined memleak.c -o memleak
./memleak
```

What ASan can detect:

| Sanitizer | Detects |
|---|---|
| `-fsanitize=address` | heap/stack/global buffer overflows, use-after-free, memory leaks |
| `-fsanitize=undefined` | integer overflow, null-pointer deref, misaligned access, UB |

### Valgrind – no recompilation needed

```bash
sudo apt install valgrind   # Ubuntu

valgrind --tool=memcheck --leak-check=full --track-origins=yes ./program
```

### Sanitizers vs. Valgrind

| | Sanitizers | Valgrind |
|---|---|---|
| Speed overhead | 2–5× | 10–50× |
| Requires recompile | yes | no |
| Error reporting | at point of occurrence | post-run summary |

**Guideline:** use sanitizers during development; use Valgrind for deeper analysis or when recompilation is not possible.

### Example: buggy 2-D array free (use-after-free)

```c
#include <stdlib.h>

int **create2Darray(int m, int n) {
    int **p = malloc(sizeof(int *) * n);
    for (int i = 0; i != n; ++i)
        p[i] = malloc(sizeof(int) * m);
    return p;
}

void free2Darray(int **pArray, int n) {
    free(pArray);              // BUG: freed first
    for (int i = 0; i != n; ++i)
        free(pArray[i]);       // BUG: use-after-free!
}

int main(void) {
    int **array_2D = create2Darray(3, 4);
    free2Darray(array_2D, 4);
}
```

Compile and run with ASan to catch the bug immediately:

```bash
gcc -g -O0 -fsanitize=address,undefined test.c -o test && ./test
```

---

## Responsible TA

Chaofan Li – <lichf2025@shanghaitech.edu.cn>
