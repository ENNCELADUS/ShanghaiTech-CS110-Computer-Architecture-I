# Lab 3 Answers

Source page: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/Lab3.html>

## Exercise 1

### 1. What do `.data`, `.word`, and `.text` mean?

- `.data` starts the data section, used for static data stored in memory.
- `.word` allocates a 32-bit word and optionally initializes it.
- `.text` starts the code section, where executable instructions live.

In terms of memory layout, `.text` corresponds to program instructions, while `.data` corresponds to initialized static/global data.

### 2. What basic instructions are the pseudo instructions converted to?

- `mv rd, rs` expands to `addi rd, rs, 0`
- `j label` expands to `jal x0, label`
- `la rd, symbol` expands to address-materialization instructions, typically `auipc` plus `addi` in Venus/toolchain output

### 3. What number did the program output? What does it represent?

The program outputs `34`.

This is the 9th Fibonacci number under 0-indexed numbering:

```text
F(0)=0, F(1)=1, ..., F(9)=34
```

The program loads `n = 9`, then iterates the Fibonacci update loop 9 times.

### 4. At what address is `n` stored in memory?

In Venus' default memory layout, `n` is stored at `0x10000000`.

That is the first word in the `.data` segment of this program.

### 5. How do you make it compute the 13th Fibonacci number without editing the file?

Change the loop counter register from `9` to `13` in the simulator after `lw t3, 0(t3)` executes.

- Register to modify: `t3`
- New value: `13`
- Result: the program should print `233`, which is `F(13)`

## Exercise 2.1

### The register representing `k`

- `t0` is the loop variable `k`

### The registers acting as pointers to `source` and `dest`

- `t1` holds the base address of `source`
- `t2` holds the base address of `dest`
- `t4` and `t6` are temporary element addresses for `source[k]` and `dest[k]`

### The assembly code for the loop

The loop is the block from `loop:` to `jal x0, loop`:

```text
loop:
    slli t3, t0, 2
    add t4, t1, t3
    lw t5, 0(t4)
    beq t5, x0, exit
    add t6, t2, t3
    ...
    addi t0, t0, 1
    jal x0, loop
```

### How the pointers are manipulated

The code does not increment the base pointers directly. Instead, it computes an offset from the index:

- `slli t3, t0, 2` computes `k * 4`
- `add t4, t1, t3` computes `&source[k]`
- `add t6, t2, t3` computes `&dest[k]`

Because each array element is one 32-bit word, the byte offset is `4 * k`.

## Exercise 2.2

For the modified version:

- even `i`: store `2 * source[i]`
- odd `i`: store `i`

Expected `dest` output:

```text
6 1 8 3 10 5
```

## Exercise 3

`seriesOp` computes:

```text
n - (n - 1) + (n - 2) - ... + 1
```

For the required inputs:

- `6 -> 3`
- `3 -> 2`
- `5 -> 3`
- `12 -> 6`
