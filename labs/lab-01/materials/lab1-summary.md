# Lab 1 Summary

Source: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/Lab1.html>

## Goals

- Set up Linux
- Set up Gradescope
- Learn simple C programming
- Learn basic Linux commands

## Exercises

### 1. 64-bit Linux

- Real Linux is required
- WSL is not allowed
- Recommended OS: Ubuntu 24.04 LTS 64-bit
- Dual boot is preferred over a VM

Helpful links:

- Ubuntu desktop download: <https://ubuntu.com/download/desktop>
- Ubuntu bootable USB guide: <https://documentation.ubuntu.com/desktop/en/latest/how-to/create-a-bootable-usb-stick/>

### 2. Gradescope

- Show the TA your Gradescope account
- Show that HW1 is finished

### 3. Linux commands

Be ready to explain:

- `cd`
- `ls`
- `pwd`
- `mkdir`
- `touch`
- `cat`
- `cp`
- `mv`
- `rm`

### 4. Bash shortcuts

Be ready to demonstrate:

- command history with up and down
- autocomplete with `Tab`

### 5. Sizes program

Write a C program that prints the sizes of:

- `char`
- `short`
- `short int`
- `int`
- `long int`
- `unsigned int`
- `void *`
- `size_t`
- `float`
- `double`
- `int8_t`
- `int16_t`
- `int32_t`
- `int64_t`
- `time_t`
- `clock_t`
- `struct tm`
- `NULL`
- `struct { int a; short b; }`

Rules:

- only one `printf` in the whole program
- that `printf` must be inside a preprocessor macro
- the macro can have only one argument

Compile with:

```bash
gcc -Wpedantic -Wall -Wextra -Wvla -Werror -std=c11 -m64 sizes.c -o sizes64
gcc -Wpedantic -Wall -Wextra -Wvla -Werror -std=c11 -m32 sizes.c -o sizes32
```

## Checkoff

- Show and explain the source code
- Show compilation for both 32-bit and 64-bit
- Run both programs and explain the differences
- Explain why `struct { int a; short b; }` is larger than `sizeof(int) + sizeof(short)`
