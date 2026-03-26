# Notes

## Implementation notes

- The local `work/` directory already contains the starter files referenced by the Lab 3 page.
- `lab3_ex2_1.s` keeps odd `dest` entries at `1` by skipping the store on odd indices and doubling the source value only on even indices.
- `lab3_ex2_2.s` branches on index parity: even indices store `2 * source[i]`, odd indices store `i`.
- `seriesOp` in `lab3_ex3.s` is implemented iteratively to avoid stack overhead.

## Answer notes

- In Venus' default layout, `.data` begins at `0x10000000`, so `n` in `lab3_ex1.s` is stored at `0x10000000`.
- `lab3_ex1.s` prints `34`, which is `F(9)` under 0-indexed Fibonacci numbering.
- To obtain the 13th Fibonacci number without editing the file, change `t3` from `9` to `13` in the simulator after loading `n`; the result should become `233`.

## Verification notes

- Exercise 2.1 expected destination array: `6 1 8 1 10 1`
- Exercise 2.2 expected destination array: `6 1 8 3 10 5`
- Exercise 3 expected outputs for the provided inputs: `3 2 3 6`
- Full execution in Venus was not run locally in this workspace; outputs were verified from the implemented control flow and the lab's stated expectations.
