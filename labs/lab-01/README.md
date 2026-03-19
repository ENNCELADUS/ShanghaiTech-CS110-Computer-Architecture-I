# Lab 01

- Status: in progress
- Release: Week 1
- Checkoff deadline: beginning of your Week 2 lab session
- Source page: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/Lab1.html>
- Canonical course links: see `course/links.md`

## Goals

- Set up a real 64-bit Linux environment
- Confirm Gradescope access and HW1 completion
- Practice core Linux commands
- Practice terminal history and tab completion
- Complete the `sizes.c` exercise and compare 32-bit vs 64-bit builds

## Local artifacts

- `materials/lab1-summary.md`: distilled instructions and checkoff list
- `work/sizes.c`: Exercise 5 implementation
- `work/Makefile`: convenience targets for 64-bit and 32-bit builds
- `submission/README.md`: what to show during checkoff
- `notes.md`: working notes and open questions

## Task breakdown

1. Environment setup
   - Use real Linux, preferably Ubuntu 24.04 LTS 64-bit
   - WSL is not allowed
2. Gradescope
   - Be ready to show your Gradescope account
   - Be ready to show HW1 completion
3. Linux commands
   - Explain `cd`, `ls`, `pwd`, `mkdir`, `touch`, `cat`, `cp`, `mv`, `rm`
4. Bash shortcuts
   - Demonstrate command history with up/down
   - Demonstrate autocomplete with `Tab`
5. Sizes program
   - Build `work/sizes.c` with strict warnings
   - Build both 64-bit and 32-bit versions if the host has multilib support
   - Be ready to explain type sizes and struct padding

## Build commands

From `labs/lab-01/work`:

```bash
make build64
./sizes64
make build32
./sizes32
```

If `make build32` fails, install `gcc-multilib` on your Linux system and retry.
