# 2025 Computer Architecture Final Exam - Complete Solution

This solution follows the answers confirmed in the supplied partial-answer record and fills in the remaining derivations. Where the exam wording is slightly ambiguous, the intended course convention is stated explicitly.

## 1. First Task

This is administrative: write the required name/email information on every answer-sheet page and place answers on the answer sheets.

---

## 2. True or False

| Part | Answer | Explanation |
|---|:---:|---|
| (a) | **T** | In a load-store ISA, an arithmetic instruction does not perform a **data-memory access**. In a physically implemented five-stage pipeline it may still occupy/pass through the MEM pipeline slot, but that stage does no memory operation for the instruction. |
| (b) | **T** | Polling keeps the current execution context running in a loop; unlike interrupt handling, it need not trap into an interrupt handler and switch context. |
| (c) | **F** | A conditional branch is an ordinary instruction and a normal control-flow event. An exception is a trap-causing event such as an illegal instruction, page fault, or arithmetic fault. |
| (d) | **T** | After `PC <- PC + 4`, fetching the next instruction can cross a virtual-page or cache-block boundary, so the subsequent instruction fetch can miss in the TLB and/or cache. |
| (e) | **F** | A 4-way L2 can be inclusive of a direct-mapped L1. Inclusion requires every L1 block to also be represented in L2. When L2 evicts an inclusive block, it can invalidate any L1 copy; the fact that some L2 blocks have no L1 copy is harmless. |
| (f) | **T** | A 2-way superscalar processor has a peak IPC of 2, but dependences, branch effects, cache misses, and issue restrictions normally make sustained IPC less than 2. |
| (g) | **F** | FPGA routing is crucial for timing and area, but routing does not reduce the logical amount of computation, and the required logical connections are fixed by the design. It mainly maps those connections efficiently onto available routing resources. |
| (h) | **T** | DMA removes bulk copying work from the CPU, but DMA and CPU memory traffic can contend for the memory system, interconnect, and coherence resources. |
| (i) | **T** | MapReduce is data-parallel; its runtime schedules map/reduce work and the shuffle communication between machines, so network-aware scheduling matters. |
| (j) | **T** | Loop unrolling reduces branch frequency and exposes more independent operations, which can reduce control/data stalls, but it increases code size and register pressure. |
| (k) | **F** | LR/SC provides conditional atomic update through a reservation. It does not promise detection of every load and store to the exact variable: ordinary loads do not necessarily break a reservation, reservations are maintained at an implementation-defined granularity, and SC may also fail spuriously. |
| (l) | **F** | FIFO and LRU differ even for two ways. For accesses `A, B, A, C`, FIFO evicts `A` (oldest inserted), while LRU evicts `B` (least recently accessed). |
| (m) | **T** | The reliability gain predicted for RAID commonly assumes drive failures are independent. Correlated failures reduce the effective protection. |

---

## 3. Cluster and Multi-threading

### 3(a) Minimum SSD MTTF

There are

```text
25 machines * 4 SSDs/machine = 100 SSDs.
```

The year 2025 has

```text
365 * 24 = 8760 hours.
```

Using the course's usual small-failure-rate approximation,

```text
fleet AFR ~= number of SSDs * hours per year / MTTF.
```

Require this to be at most `0.04`:

```text
100 * 8760 / MTTF <= 0.04
MTTF >= (100 * 8760) / 0.04
     >= 21,900,000 hours.
```

**Answer: `MTTF_min = 21,900,000 hours` per SSD.**

### 3(b)(i) Final value and data race

Each thread uses the atomic swap as a spin lock:

- `amoswap.w.aq` atomically writes `1` to `lock` and returns the old lock value in `x4`.
- A thread enters the critical section only when the returned old value is `0`.
- `amoswap.w.rl x0, x0, 0(x1)` atomically writes `0` to release the lock.

Thus only one thread at a time executes the load/add/store sequence on `val`. The updates are serialized:

```text
initial val = 0x033
first critical section:  0x033 + 0x100 = 0x133
second critical section: 0x133 + 0x100 = 0x233
```

**Yes, the final value can be `0x233`; in fact, assuming both threads finish, it is the expected final value.**

**No data race occurs on `val`**, because its conflicting accesses are protected by the same acquire/release lock. The accesses to `lock` are atomic, so they do not constitute a non-atomic data race either.

### 3(b)(ii) True sharing and false sharing

**True sharing: yes.** Both cores access the same `lock` word, and both eventually read and write the same `val` word. Coherence traffic caused by the same memory location is true sharing.

**False sharing: yes.** `lock` and `val` are distinct words but reside in one cache line. For example, an atomic write to `lock` can invalidate another core's cached copy of the line containing `val`, even though the operation did not logically modify `val`. Likewise, writing `val` affects the line containing `lock`.

---

## 4. Digital Circuit and Finite-State Machine

Let

- `S0 = {0,1}`: block 0 is the most recently used block;
- `S1 = {1,0}`: block 1 is the most recently used block.

On a miss, the least recently used way is replaced, and the newly installed block becomes most recently used; therefore a miss flips the state.

### 4(a) FSM transitions

| Current state | Event | Next state |
|---|---|---|
| `{0,1}` | **B: block 0 hit** | `{0,1}` (self-loop) |
| `{0,1}` | **A: miss** or **C: block 1 hit** | `{1,0}` |
| `{1,0}` | **C: block 1 hit** | `{1,0}` (self-loop) |
| `{1,0}` | **A: miss** or **B: block 0 hit** | `{0,1}` |

### 4(b) Legal-input detector

Exactly one of the three event inputs must be `1`.

| `M` (miss) | `hit0` | `hit1` | `Legal` |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 0 |

The combinational logic is

```text
Legal = M * ~hit0 * ~hit1
      + ~M * hit0 * ~hit1
      + ~M * ~hit0 * hit1.
```

Implementation with the permitted gates:

1. Invert `M`, `hit0`, and `hit1` as needed.
2. Use three 3-input AND gates for the three product terms.
3. Feed the three products to one 3-input OR gate.

The detector is:

- **A. a digital circuit**;
- not a synchronous circuit;
- not a register.

### 4(c) One-bit LRU FSM

Use `L = 0` for block 0 most recently accessed and `L = 1` for block 1 most recently accessed.

| `M` | `hit0` | `hit1` | `L_n` | `L_(n+1)` |
|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 1 |
| 0 | 0 | 1 | 1 | 1 |

The rows for which `L_(n+1) = 1` give the required unsimplified sum of minterms:

```text
L_(n+1) = M * ~hit0 * ~hit1 * ~L
        + ~M * ~hit0 * hit1 * ~L
        + ~M * ~hit0 * hit1 * L.
```

Circuit construction:

- Generate the complemented inputs with NOT gates.
- Use three 4-input AND gates, one per minterm.
- OR the three minterms and connect the result to `D` of a D flip-flop.
- Feed the DFF output `Q` back as `L` and also expose it as the `LRU` output.

Under the one-hot legal-input assumption, the function simplifies to `L_(n+1) = (M and ~L) or hit1`, but the exam explicitly asks for the unsimplified minterm circuit above.

---

## 5. RISC-V

### 5(a) Complete recursive function

The key issue is preserving the current array element across the recursive call. Register `t1` is caller-saved, so it cannot safely hold the element across `jal`. The solution below moves the element into callee-saved `s1` before the call.

A strict RISC-V ABI call boundary keeps `sp` 16-byte aligned, so the 12 bytes of saved registers are placed in a 16-byte frame.

```asm
recursive_sum:
    # Prologue
    addi sp, sp, -16
    sw   ra, 12(sp)
    sw   s0,  8(sp)
    sw   s1,  4(sp)

    # Base case: if index >= length, return 0
    bge  a1, a2, base_case

    # Preserve values needed by this activation
    addi s0, a0, 0              # s0 = array base
    addi s1, a1, 0              # s1 = current index

    # t1 = array[index]
    slli t0, s1, 2              # byte offset = index * 4
    add  t0, s0, t0             # address of array[index]
    lw   t1, 0(t0)

    # recursive_sum(array, index + 1, length)
    addi a0, s0, 0              # optional; a0 is already the base
    addi a1, s1, 1
    addi s1, t1, 0              # preserve this element across jal
    # a2 already contains length
    jal  recursive_sum

    # a0 = recursive result + current element
    add  a0, a0, s1
    j    exit

base_case:
    addi a0, x0, 0

exit:
    # Epilogue
    lw   s1,  4(sp)
    lw   s0,  8(sp)
    lw   ra, 12(sp)
    addi sp, sp, 16
    ret
```

For `[5, -3, 2]`, the recursive returns are `0`, then `2`, then `-1`, then `4`.

### 5(b)(i) Stack frames and total stack space

Starting with `index = 0`, calls are made for indices

```text
0, 1, 2, ..., n-1, n.
```

The call with `index = n` is the base case. Because the skeleton performs the prologue before checking the base case, it also allocates a frame.

Therefore:

```text
number of simultaneous stack frames = n + 1.
```

Each frame contains:

- saved `ra`: 4 bytes;
- saved `s0`: 4 bytes;
- saved `s1`: 4 bytes;
- alignment padding: 4 bytes.

Thus the maximum stack space is

```text
16 * (n + 1) bytes.
```

The raw saved-register payload is `12 * (n+1)` bytes, but a strict ABI-compliant implementation rounds each frame to 16 bytes.

### 5(b)(ii) Omitting the saved `ra`

Every `jal recursive_sum` overwrites `ra` with the address of the instruction after that `jal`. Without a separate saved copy in each stack frame, outer activations lose their callers' return addresses.

When recursion unwinds, `ret` uses the overwritten `ra`. In this function it typically jumps back to the instruction after the recursive `jal` inside `recursive_sum` instead of returning to the preceding activation or original caller, causing repeated execution/infinite looping or otherwise corrupted control flow.

---

## 6. Numbers, Pipeline, and Memory Hierarchy

### 6(a) Hamming ECC

Use the course convention: Hamming bit positions are numbered from 1 at the **left**, parity positions are `1, 2, 4, 8`, and parity is even.

1. Eight-bit two's-complement form of `-25`:

```text
-25 = 1110 0111 = 0xE7.
```

2. Shift left by 3 and take the least significant 11 bits:

```text
1110 0111 << 3  -> low 11 bits = 11100111000 = 0x738.
```

Thus the 11 data bits, left to right, are

```text
1 1 1 0 0 1 1 1 0 0 0.
```

3. Place data and parity bits:

```text
position:  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15
contents: p1 p2  1 p4  1  1  0 p8  0  1  1  1  0  0  0
```

Even-parity values are

```text
p1 = 1, p2 = 0, p4 = 1, p8 = 1.
```

Therefore the codeword is

```text
101111010111000₂ = 0x5EB8.
```

**Answer: `0x5EB8`.**

### 6(b)(i) Minimum `beqz` insertion

Place one instruction at location **(C)**, immediately after the load:

```asm
I2: lw   t2, 0(t0)
(C) beqz t2, I4
I3: add  t3, t3, t2
I4: addi t0, t0, 4
```

A zero element contributes nothing, so this skips only the unnecessary addition while still advancing the array pointer.

### 6(b)(ii) Pipeline hazards

Assume the branch is resolved in EX. Then the two younger instructions already in IF/ID are affected by the branch. Separate instruction and data caches eliminate a fetch/load structural conflict.

| Pair | Hazard | Reason |
|---|:---:|---|
| `I1-I2` | **C** | `I1` may branch to `I6`, so `I2` is on a possibly wrong path. |
| `I1-I3` | **C** | `I3` may also have been fetched before the branch resolves. |
| `I1-I4` | **N** | `I4` is not yet fetched when an EX-stage branch resolves; the apparent `t0` read/write is a WAR dependence, not an in-order five-stage hazard. |
| `I2-I3` | **D** | `I3` immediately consumes `t2` loaded by `I2` (load-use RAW hazard). |
| `I2-I4` | **N** | `I2` reads `t0`; `I4` later writes it. This WAR dependence causes no hazard in this in-order pipeline. |
| `I3-I4` | **N** | No relevant register or control dependence. |

Matrix form:

| Instructions | `I1` | `I2` | `I3` | `I4` |
|---|:---:|:---:|:---:|:---:|
| `I1` | - | C | C | N |
| `I2` | - | - | D | N |
| `I3` | - | - | - | N |
| `I4` | - | - | - | - |

### 6(c) Virtual memory and cache

#### Address breakdown

- Page size = 32 bytes = `0x20`, so the page offset is 5 bits.
- Cache block size = 8 bytes, so block offset is 3 bits.
- Four direct-mapped cache blocks require a 2-bit index.
- With a 10-bit PA, the cache tag has `10 - 3 - 2 = 5` bits.
- Because the cache's total data capacity is also 32 bytes, the cache tag equals the PPN:

```text
index = (PA >> 3) & 0x3
 tag  = PA >> 5.
```

Instruction virtual addresses are:

```text
I0 0x11C, I1 0x120, I2 0x124, I3 0x128,
I4 0x12C, I5 0x130, I6 0x134.
```

The array contains one element because `t0 = 0x0F8` and `t4 = 0x0FC`.

#### Table 1: memory-access trace

The trace below counts architectural instruction fetches and explicit load/store data accesses, not OS page-fault-handler traffic.

| # | Access | VA | PPN | Page result | PA |
|---:|---|---:|---:|---|---:|
| 1 | fetch `I0` | `0x11C` | `0x02` | hit | `0x05C` |
| 2 | fetch `I1` | `0x120` | `0x01` | **fault**, allocate first free page | `0x020` |
| 3 | fetch `I2` | `0x124` | `0x01` | hit | `0x024` |
| 4 | load array word | `0x0F8` | `0x03` | **fault**, allocate next free page | `0x078` |
| 5 | fetch `I3` | `0x128` | `0x01` | hit | `0x028` |
| 6 | fetch `I4` | `0x12C` | `0x01` | hit | `0x02C` |
| 7 | fetch `I5` | `0x130` | `0x01` | hit | `0x030` |
| 8 | fetch `I1` again | `0x120` | `0x01` | hit | `0x020` |
| 9 | fetch `I6` | `0x134` | `0x01` | hit | `0x034` |
| 10 | store result | `0x020` | `0x05` | **fault**, allocate next free page | `0x0A0` |

#### Table 2: final VPN-to-PPN entries

| VPN | Final PPN |
|---:|---:|
| `0x01` | `0x05` |
| `0x06` | `0x00` |
| `0x07` | `0x03` |
| `0x08` | `0x02` |
| `0x09` | `0x01` |
| `0x0A` | `0x04` |
| `0x0C` | `0x06` |
| `0x0E` | `0x08` |

All other displayed entries remain invalid/blank.

#### Cache trace

Initial tags are `[0x0A, 0x0B, 0x0C, 0x0D]` for blocks `[0,1,2,3]`.

| # | PA | Index | Tag | Cache result | Effect |
|---:|---:|---:|---:|---|---|
| 1 | `0x05C` | 3 | `0x02` | miss | block 3 tag <- `0x02` |
| 2 | `0x020` | 0 | `0x01` | miss | block 0 tag <- `0x01` |
| 3 | `0x024` | 0 | `0x01` | hit | unchanged |
| 4 | `0x078` | 3 | `0x03` | miss | block 3 tag <- `0x03` |
| 5 | `0x028` | 1 | `0x01` | miss | block 1 tag <- `0x01` |
| 6 | `0x02C` | 1 | `0x01` | hit | unchanged |
| 7 | `0x030` | 2 | `0x01` | miss | block 2 tag <- `0x01` |
| 8 | `0x020` | 0 | `0x01` | hit | unchanged |
| 9 | `0x034` | 2 | `0x01` | hit | unchanged |
| 10 | `0x0A0` | 0 | `0x05` | miss, write-allocate | block 0 tag <- `0x05` |

Final cache tags:

| Block number | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| Final tag | `0x05` | `0x01` | `0x01` | `0x03` |

There are 4 hits among 10 accesses:

```text
cache hit rate = 4 / 10 = 40%.
```

---

## 7. Datapath

### 7(a)(i) Control signals

The `op2` mux uses `0` for register `rs2` and `1` for the immediate. The writeback mux uses `0` for data-memory output and `1` for ALU output.

| Instruction | `imm` | `reg_en` | `is_beq` | `op2` | `ALU` | `re` | `we` | `wb_src` |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| `addi` | 1 | 1 | 0 | 1 | 1 | 0 | 0 | 1 |
| `lw`   | 1 | 1 | 0 | 1 | 1 | 1 | 0 | 0 |
| `add`  | X | 1 | 0 | 0 | 1 | 0 | 0 | 1 |
| `beq`  | 2 | 0 | 1 | 0 | 4 | 0 | 0 | X |
| `sw`   | 0 | 0 | 0 | 1 | 1 | 0 | 1 | X |

### 7(a)(ii) Values on wires A, B, and C

- `A` is the immediate-generator output.
- `B` is the ALU output.
- `C` is the register-file writeback bus after the writeback mux.

Execution state:

```text
addi: t0 <- 8
lw:   address = 8 - 4 = 4, memory[4] = 2, so t0 <- 2
add:  t0 <- 2 + 2 = 4
beq:  4 == 0 is false, so branch result = 0
sw:   address = 4 + 4 = 8, store x0 there
```

| Instruction | A | B | C |
|---|---:|---:|---:|
| `addi` | 8 | 8 | 8 |
| `lw` | -4 | 4 | 2 |
| `add` | X | 4 | 4 |
| `beq` | -8 | 0 | X |
| `sw` | 4 | 8 | X |

After the program, memory location `0x08` contains `0`.

### 7(b)(i) Component output-availability times

All times are measured from the active clock edge.

1. PC output:

```text
PC Reg = 20 ps.
```

2. Instruction memory:

```text
IMem = 20 + 800 = 820 ps.
```

3. Controller:

```text
Ctrl = 820 + 250 = 1070 ps.
```

4. Register-file read:

```text
Regfile = 820 + 300 = 1120 ps.
```

5. Immediate generator waits for both instruction bits and the controller's `imm` selection; the latter is later:

```text
Imm = max(820, 1070) + 120 = 1190 ps.
```

6. Operand-2 mux waits for register data, immediate data, and `op2` select:

```text
MUX(op2) = max(1120, 1190, 1070) + 70 = 1260 ps.
```

7. ALU waits for both operands and its control:

```text
ALU = max(1120, 1260, 1070) + 200 = 1460 ps.
```

8. Data-memory read waits for its address and read control:

```text
DMem = max(1460, 1070) + 800 = 2260 ps.
```

9. Writeback mux:

```text
MUX(wb) = max(2260, 1460, 1070) + 70 = 2330 ps.
```

Final table:

| PC Reg | IMem | Ctrl. | Imm. | Regfile | MUX(op2) | ALU | DMem | MUX(wb) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 20 ps | 820 ps | 1070 ps | 1190 ps | 1120 ps | 1260 ps | 1460 ps | 2260 ps | 2330 ps |

### 7(b)(ii) Critical path

For each instruction that writes the register file:

```text
add:
PC Reg -> Instruction memory -> Register file read
-> MUX(op2) -> ALU -> MUX(wb) -> register-file setup

addi:
PC Reg -> Instruction memory -> Controller -> Immediate generator
-> MUX(op2) -> ALU -> MUX(wb) -> register-file setup

lw:
PC Reg -> Instruction memory -> Controller -> Immediate generator
-> MUX(op2) -> ALU -> Data memory -> MUX(wb)
-> register-file setup
```

The **global critical path** is the `lw` path because it includes data-memory read.

Including the destination register-file setup time:

```text
T_min = 2330 ps + 10 ps = 2340 ps.
```

Therefore this datapath's corresponding maximum clock frequency is approximately

```text
1 / 2340 ps = 4.2735e8 Hz ~= 427 MHz.
```

### 7(b)(iii) General maximum-frequency expression

For a register-to-register synchronous path,

```text
T_clk >= t_clk-to-q + t_comb,max + t_setup
```

and therefore

```text
f_max = 1 / (t_clk-to-q + t_comb,max + t_setup).
```

