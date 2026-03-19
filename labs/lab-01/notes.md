# Notes

## Questions

- Does the TA want a live explanation of each Linux command, or only examples?
- Is the host already set up for `gcc -m32`, or do I need `gcc-multilib` first?

## Implementation notes

- `sizes.c` uses exactly one `printf`, inside a single-argument macro.
- `struct { int a; short b; }` should demonstrate alignment and padding.
- `sizeof(NULL)` depends on how `NULL` is defined by the system headers.
- `make build64` succeeds on this machine.
- `make build32` currently fails because the system is missing 32-bit libc development headers; install `gcc-multilib` and the matching 32-bit headers on the Linux environment before retrying.

## Checkoff notes

- Show the Linux environment and confirm it is not WSL.
- Show Gradescope and HW1.
- Explain the command list.
- Demonstrate history and tab completion.
- Build and run both binaries if available.
- Explain the size differences and the struct padding result.
