# Lab 3 - Summary and Checklist

Source: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/Lab3.html>

---

## Goals

- Run and debug RISC-V assembly code
- Write RISC-V functions with the correct calling procedure
- Build intuition for translating C into RISC-V

---

## Setup

- Use the Venus RISC-V simulator: <https://venus.cs61c.org>
- Keep each completed `.s` file saved locally for checkoff

---

## Exercise 1 - Familiarizing Yourself with Venus

Use `lab3_ex1.s`.

### Venus basics

- Put `main` first because execution starts at the first instruction in the file
- Programs terminate with an `ecall` whose service number is `10`
- Labels end with `:`
- Comments start with `#`
- Use one instruction per line
- Use the `Memory` panel to inspect data memory

### Questions to answer

1. What do `.data`, `.word`, and `.text` do?
2. What real instructions do pseudo instructions such as `la`, `mv`, and `j` expand to?
3. What number does the program print, and what does it represent?
4. At what address is `n` stored?
5. Without editing the file, how can you make the program compute the 13th Fibonacci number (0-indexed)?

### Checkoff

- Show that you can assemble, step, run, reset, and inspect registers/memory
- Show the written answers

---

## Exercise 2.1 - Translating from C to RISC-V

Use `lab3_ex2.c` and `lab3_ex2.s`.

### Explain in your answers

- Which register represents `k`
- Which registers act as pointers to `source` and `dest`
- Which instructions form the loop
- How the pointers/addresses are updated

### Code task

Produce a version where:

- `dest[i] = 2 * source[i]` for even `i`
- `dest[i] = 1` for odd `i`

Expected output:

```text
3 6 4 2 5 9
6 1 8 1 10 1
```

### Checkoff

- Show `lab3_ex2_1.s`
- Run it in Venus and show the expected output

---

## Exercise 2.2 - Going a Step Further

Starting from the Exercise 2 template, produce a version where:

- `dest[i] = 2 * source[i]` for even `i`
- `dest[i] = i` for odd `i`

Expected output:

```text
3 6 4 2 5 9
6 1 8 3 10 5
```

### Checkoff

- Show `lab3_ex2_2.s`
- Run it in Venus and show the expected output

---

## Exercise 3 - `seriesOp`

Implement `seriesOp` in `lab3_ex3.s` using recursion or iteration.

Definition:

```text
ans = n - (n - 1) + (n - 2) - ... 1
```

Required test cases:

- `6 -> 3`
- `3 -> 2`
- `5 -> 3`
- `12 -> 6`

### Checkoff

- Show `lab3_ex3.s`
- Run it in Venus and show the four correct outputs

---

## Responsible TA

- Chaofan Li - <lichf2025@shanghaitech.edu.cn>
