# Lab 03

- Status: prepared
- Release: Week 3
- Checkoff: during the corresponding lab session
- Source page: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/Lab3.html>
- Canonical course links: see `course/links.md`

## Goals

- Run and debug RISC-V assembly code in Venus
- Understand basic RISC-V pseudo instructions and memory directives
- Relate a C loop to its RISC-V translation
- Practice simple control flow and function implementation in RISC-V

## Local artifacts

- `materials/lab3-summary.md`: distilled lab instructions and checkoff list
- `work/lab3_ex1.s`: Exercise 1 starter
- `work/lab3_ex2.c`: C reference for Exercise 2
- `work/lab3_ex2.s`: original Exercise 2 translation template
- `work/lab3_ex2_1.s`: Exercise 2.1 solution
- `work/lab3_ex2_2.s`: Exercise 2.2 solution
- `work/lab3_ex3.s`: Exercise 3 with `seriesOp` implemented
- `submission/lab3-answers.md`: answers to the lab questions
- `submission/README.md`: checkoff artifacts to show
- `notes.md`: implementation and verification notes

## Task breakdown

1. Exercise 1
   - Load `lab3_ex1.s` into Venus
   - Step through the program and inspect registers and memory
   - Answer the five conceptual/debugging questions
2. Exercise 2.1
   - Explain how the provided assembly corresponds to the C code
   - Modify the copy loop so `dest[i] = 2 * source[i]` for even `i`
   - Keep odd positions as `1`
3. Exercise 2.2
   - Modify the loop so `dest[i] = 2 * source[i]` for even `i`
   - Set odd positions to `i`
4. Exercise 3
   - Implement `seriesOp`
   - Verify outputs for inputs `6`, `3`, `5`, and `12`

## Suggested workflow

1. Open the `.s` file in Venus editor
2. Assemble and step through the code
3. Inspect registers, memory, and console output
4. Save the completed `.s` files locally for checkoff
