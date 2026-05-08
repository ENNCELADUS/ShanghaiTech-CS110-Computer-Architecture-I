# Lab 09 Experiments

Source: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/lab9.html>

## Implementation

`code/can_pair.c` implements the lab pairing rules for adjacent instructions only:

- Branch instructions issue alone.
- Two memory instructions cannot issue together because there is only one LSU path.
- A RAW dependency blocks pairing when `inst1` writes a register used by `inst2`.
- Otherwise, the adjacent pair can issue together.

## Check

Commands:

```sh
gcc -std=c11 -Wall -Wextra -pedantic \
    code/can_pair.c code/check_can_pair.c \
    -o code/check_can_pair
./code/check_can_pair
```

Result:

```text
All can_pair checks passed.
```

## Results

Commands:

```sh
./sim --width 1 traces/arith.trace
./sim --width 2 traces/arith.trace
./sim --width 1 traces/memory.trace
./sim --width 2 traces/memory.trace
./sim --width 1 traces/mixed.trace
./sim --width 2 traces/mixed.trace
```

| Trace | Width | Instructions | Cycles | IPC | Unused issue slots | Blocked pairs |
|---|---:|---:|---:|---:|---:|---:|
| `arith.trace` | 1 | 10 | 10 | 1.00 | 0 | 0 |
| `arith.trace` | 2 | 10 | 5 | 2.00 | 0 | 0 |
| `memory.trace` | 1 | 10 | 10 | 1.00 | 0 | 0 |
| `memory.trace` | 2 | 10 | 9 | 1.11 | 8 | 7 |
| `mixed.trace` | 1 | 12 | 12 | 1.00 | 0 | 0 |
| `mixed.trace` | 2 | 12 | 8 | 1.50 | 4 | 3 |

## Speedup

`speedup = width-1 cycles / width-2 cycles`

| Trace | Width-1 cycles | Width-2 cycles | Speedup |
|---|---:|---:|---:|
| `arith.trace` | 10 | 5 | 2.00 |
| `memory.trace` | 10 | 9 | 1.11 |
| `mixed.trace` | 12 | 8 | 1.50 |

## Questions

1. In Example A, `add x1, x2, x3` and `sub x4, x5, x6` can issue together. Neither instruction is a branch, neither is a memory operation, and the first instruction's destination `x1` is not used by the second instruction.

2. In Example B, `add x1, x2, x3` and `sub x4, x1, x5` are blocked by a RAW dependency. The blocking register is `x1`, because the first instruction writes `x1` and the second instruction reads `x1`.

3. In Example C, `lw x1, 0(x2)` and `sw x3, 4(x4)` are blocked by the structural hazard rule. Both are memory operations, but the model has only one memory slot and one LSU path. Example D also shows the branch rule: `beq x1, x0, target` must issue alone.

4. `arith.trace` has the highest IPC with width 2: IPC is 2.00. Its adjacent arithmetic instructions are independent, so each cycle can issue two instructions.

5. `memory.trace` has the lowest speedup: 1.11. Its width-2 run has 7 blocked pairs and 8 unused issue slots because adjacent loads and stores compete for the single LSU path.

6. The two-issue machine is faster when adjacent instructions are independent because it can issue both in one cycle while preserving program order.

7. The measured speedup is less than ideal when adjacent pairs are blocked by RAW dependencies, memory structural limits, or branches. These blocks leave issue slots unused.

8. Increasing issue width would not make every trace keep speeding up. The memory trace is already limited by the single LSU path, and the mixed trace is limited by RAW dependencies and branches. Wider issue only helps when enough nearby independent instructions can issue together.
