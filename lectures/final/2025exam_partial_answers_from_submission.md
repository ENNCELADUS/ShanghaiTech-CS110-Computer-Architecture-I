# 2025 CS110 Final Exam 部分答案（根据提交记录）

说明：

- 这不是官方完整答案，只整理提交记录中明确得分、或能由 True/False 对错反推出的部分。
- 开放题如果提交只拿部分分，只写已经能确认的正确部分；不把错误解释补成正确答案。
- `?` 表示提交记录不足以确认。

## 1. First Task

已得满分：填写姓名并把答案写在 answer sheets。

## 2. True or False

根据提交的 T/F 表和 Gradescope 每小题对错反推：

| 小题 | 正确答案 |
|---|---|
| (a) | T |
| (b) | T |
| (c) | F |
| (d) | T |
| (e) | F |
| (f) | T |
| (g) | F |
| (h) | T |
| (i) | T |
| (j) | T |
| (k) | F |
| (l) | F |
| (m) | T |

## 3. Cluster and Multi-threading

### 3(a) MTTF

提交记录显示本小题满分。可写：

```text
总 SSD 数 = 25 * 4 = 100
2025 年小时数 = 365 * 24 = 8760
要求总 AFR <= 4% = 0.04

100 * 8760 / MTTF <= 0.04
MTTF >= 21,900,000 hours
```

手写提交里的末尾零不够清晰，但评分给了满分；按题目数据计算应为 `21,900,000 hours`。

### 3(b)(i)

已确认得分部分：

- `val` 可以最终得到 `0x233`。

数据竞争解释部分在提交记录中被扣分，先不写成正确答案。

### 3(b)(ii)

提交记录满分，可写：

- True sharing: Yes. 两个线程都会 load/store 同一个 `val`。
- False sharing: Yes. `lock` 和 `val` 在同一个 cache line，不同变量也会导致同一 cache line 的一致性流量。

## 4. Digital Circuit and FSM

### 4(a) LRU-2 FSM

提交记录满分，可写：

- `{0, 1}` 自环：`B`，即 block 0 cache hit。
- `{1, 0}` 自环：`C`，即 block 1 cache hit。
- `{0, 1} -> {1, 0}`：`A, C`，即 cache miss 或 block 1 cache hit。
- `{1, 0} -> {0, 1}`：`A, B`，即 cache miss 或 block 0 cache hit。

### 4(b) Legal-input truth table

提交记录满分。`Legal = 1` 当且仅当三个输入中恰好一个为 `1`。

| cache miss | block 0 hit | block 1 hit | Legal |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 |
| 0 | 1 | 0 | 1 |
| 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 1 | 1 | 0 |

Detector 类型提交得分：

- A. digital circuit

Detector 电路图本身只拿部分分，且评语指出 wrong function / legal inverse；先不收录为正确电路。

### 4(c) LRU-2 manager truth table

提交记录满分，可写：

| M | hit0 | hit1 | L_n | L_{n+1} |
|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 1 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 | 1 |

提交记录中 `L_{n+1}` 也满分，可写为 sum of minterms：

```text
L_{n+1} =
  M * ~L * ~hit1 * ~hit0
+ ~M * L * hit1 * ~hit0
+ ~M * ~L * hit1 * ~hit0
```

最后的 LRU-2 manager circuit design 是 0 分/blank，先不写。

## 5. RISC-V

### 5(a) Fill in assembly

提交记录为 `5.5 / 8`，只说明有 5 行错误，没有标出具体哪几行错。因此这里先记录“提交中较可信、但不是完整官方答案”的部分：

```asm
addi sp, sp, -12
sw ra, 0(sp)
sw s0, 4(sp)
sw s1, 8(sp)

addi s0, a0, 0
addi s1, a1, 0

slli t0, s1, 2
add t0, t0, s0
lw t1, 0(t0)

add a0, a0, t1
j exit

base_case:
addi a0, x0, 0

lw ra, 0(sp)
lw s0, 4(sp)
lw s1, 8(sp)
addi sp, sp, 12
ret
```

注意：递归调用前的参数准备和 base-case branch 在提交中有明显涂改，不能仅凭提交记录确认完整正确。

### 5(b)(ii) Return address register

提交记录拿到部分分，可写核心结论：

- 如果递归函数不把 `ra` 保存到栈上，后续 `jal recursive_sum` 会覆盖当前调用者的返回地址。
- 结果是函数无法正确返回到调用它的位置。

5(b)(i) Stack Frames 为 0 分，先不收录。

## 6. Numbers, Pipeline, and Memory Hierarchy

### 6(b)(i) Least correct `beqz`

提交记录满分，可写：

```asm
(C) beqz t2, I4
```

含义：`lw t2, 0(t0)` 后，如果当前元素为 0，就跳过 `add t3, t3, t2`，直接执行 `I4` 更新指针。

### 6(b)(ii) Hazards

提交记录中得分确认的格子：

| Pair | 答案 | 状态 |
|---|---|---|
| I1-I3 | C | confirmed correct |
| I2-I3 | D | confirmed correct |
| I2-I4 | N | confirmed correct |
| I3-I4 | N | 题面已给 |

其他 hazard 格子提交记录未确认正确，先不写。

### 6(c) Page table

提交记录中只有一项被确认正确：

| VPN | PPN |
|---|---|
| `0x07` | `0x03` |

Hamming ECC、cache hit rate、VA trace、cache tags 在提交记录中为 0 分或未确认，先不收录。

## 7. Datapath

### 7(a)(ii) Data on wires A, B, C

提交记录显示本小题 `5 / 5`，可写：

| instruction | A | B | C |
|---|---:|---:|---:|
| `addi` | 8 | 8 | 8 |
| `lw` | -4 | 4 | 2 |
| `add` | X | 4 | 4 |
| `beq` | -8 | 0 | X |
| `sw` | 4 | 8 | X |

这里 `X` 表示 don't care / cannot be determined。

### 7(b)(i) Component delays

提交记录中确认正确的 delay 项：

| Component | Delay after clock edge |
|---|---:|
| PC Reg | 20 ps |
| IMem | 820 ps |
| Ctrl. | 1070 ps |
| Regfile | 1120 ps |

其他 delay 项提交记录未确认正确，先不写。

### 7(b)(iii) Maximal frequency

提交记录满分，可写：

```text
f_max = 1 / (t_clk-to-q + t_comb + t_setup)
```

7(a)(i) control signals 是部分得分，7(b)(ii) critical path 是 0 分；先不收录为正确答案。
