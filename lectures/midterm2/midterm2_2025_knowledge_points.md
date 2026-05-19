# Midterm II 2025 考点汇总

## 1. 一句话先讲清

这套卷子主要考察“机器级程序怎样在流水线、多发射、缓存和并行系统里真正跑起来”，重点是性能、hazard、calling convention、cache trace 和并行正确性。

## 2. 总体考查范围

- RISC-V 调用约定：参数寄存器、返回值、`ra`、callee-saved 寄存器、递归栈帧、尾递归。
- Pipeline 与性能：CPI、IPC、data hazard、structural hazard、forwarding、stall、load-use delay。
- Loop scheduling / unrolling：用指令重排和循环展开隐藏 load 与浮点运算 latency。
- VLIW / multi-issue：不同 slot 的功能限制、同一 VLIW 指令内部不能有数据依赖。
- Cache：tag/index/offset、结构体对齐、write-back/write-through、write-allocate/no-write-allocate、LRU、AMAT、多级缓存 local miss rate。
- Performance formulas：CPU time、平均 CPI、Amdahl's Law。
- Parallelism / OpenMP：data-level parallelism、thread-level parallelism、data race、`reduction`。
- Digital circuits 基础判断：combinational circuit、FSM、Mealy/Moore、同步电路。

## 3. 对应 Slides 速查

| 知识模块 | 对应 slides | 说明 |
|---|---|---|
| RISC-V 分支、函数调用、栈帧、calling convention | [L06. RISC-V-2_26.pdf](<../slides/L06. RISC-V-2_26.pdf>) | `a0-a7`、`ra`、`sp`、callee/caller-saved、`jal`/`jalr` |
| CALL、tail call、汇编到链接加载 | [L08. CALL_26.pdf](<../slides/L08. CALL_26.pdf>) | `tail` / `jalr x0` 形式与函数调用上下文 |
| 组合逻辑 | [L09. Digital circuits and systems 1_26.pdf](<../slides/L09. Digital circuits and systems 1_26.pdf>) | combinational circuit 的输出只依赖当前输入 |
| 同步电路、FSM、Moore/Mealy | [L10. Digital circuits and systems 2_26.pdf](<../slides/L10. Digital circuits and systems 2_26.pdf>) | FSM、状态寄存器、Moore/Mealy 输出差异 |
| Pipeline、CPI、hazard、forwarding、stall | [L13. Pipeline_26.pdf](<../slides/L13. Pipeline_26.pdf>) | 平均 CPI、RAW hazard、load delay slot、code scheduling |
| Control hazard / pipeline II | [L14. Pipeline II_26.pdf](<../slides/L14. Pipeline II_26.pdf>) | 与分支预测、控制 hazard 相关的背景 |
| Multi-issue / VLIW / ILP | [L15. Multi-issue26.pdf](<../slides/L15. Multi-issue26.pdf>) | static multi-issue、VLIW、instruction scheduling |
| Cache 入门、locality、cache hierarchy | [L16. Cache I_26.pdf](<../slides/L16. Cache I_26.pdf>) | cache 基本术语、hit/miss、层次结构 |
| Direct-mapped cache | [L18. DM Cache_2026.pdf](<../slides/L18. DM Cache_2026.pdf>) | tag/index/offset、direct-mapped trace |
| Set-associative cache、write policy、AMAT | [L19. SA Cache_2026_update.pdf](<../slides/L19. SA Cache_2026_update.pdf>) | N-way SA、LRU、write-back/write-through、single/multi-level AMAT |
| Amdahl's Law、SIMD、data-level parallelism | [L20. Parallelism_2026.pdf](<../slides/L20. Parallelism_2026.pdf>) | Amdahl、Flynn taxonomy、SIMD、loop unrolling 背景 |
| OpenMP / reduction | [L20. Parallelism_2026.pdf](<../slides/L20. Parallelism_2026.pdf>) | 现有 `slides/*.pdf` 未直接搜到 OpenMP/reduction 关键词；此处按并行主题给出最近对应 |

## 4. 按题号看考点

### Q1. First Task [1 point]

对应 slides：无。

考的是考试流程，不是课程知识点。

易错点：不要把这种题当成技术题，按要求填写姓名和邮箱即可。

### Q2. MISC [26 points]

对应 slides：[L09](<../slides/L09. Digital circuits and systems 1_26.pdf>)、[L10](<../slides/L10. Digital circuits and systems 2_26.pdf>)、[L13](<../slides/L13. Pipeline_26.pdf>)、[L15](<../slides/L15. Multi-issue26.pdf>)、[L16](<../slides/L16. Cache I_26.pdf>)、[L19](<../slides/L19. SA Cache_2026_update.pdf>)、[L20](<../slides/L20. Parallelism_2026.pdf>)。

这一题是概念快速判断，覆盖范围很广。

- Data-level parallelism：同一条指令同时处理多个数据。例子是 vector processor 一次加四对数组元素。
- Pipeline data hazard：没有 forwarding 时，后面指令读前面指令刚写的寄存器会有 RAW hazard。`LW R1,...; SW R2,...` 不读 `R1`，所以不构成这个数据 hazard。
- IPC/CPI 不单独决定速度。真正比较时间要看 `CPU time = Instruction count × CPI × Clock cycle time`。
- Combinational circuit：输出只由当前输入决定，没有状态记忆。
- Synchronous circuit：通常可以用 FSM 描述，因为它有状态寄存器和时钟。
- Direct-mapped cache：每个 memory block 只能去一个 cache line，所以不需要 LRU 这种替换策略。
- 更高 associativity 不保证所有程序 miss rate 都更低；具体访问模式可能让差距消失。
- Cache eviction 不等于 data race。data race 是多个线程对同一共享变量并发访问且至少一个写，缺少同步。
- CISC 算术指令可以直接访问内存；RISC-V 这种 load/store ISA 通常算术只操作寄存器。

易错点：RAW 是 data hazard，不是 structural hazard；cache miss、eviction、data race 是三件不同的事。

### Q3. Calling Convention [11 points]

对应 slides：[L06. RISC-V-2_26.pdf](<../slides/L06. RISC-V-2_26.pdf>)、[L08. CALL_26.pdf](<../slides/L08. CALL_26.pdf>)。

这一题给了链表反转的递归 C 代码，让你补 RV32I 汇编。

核心知识点：

- `a0`、`a1` 是参数寄存器，也常用于返回值。
- `ra` 保存返回地址。函数里如果还要 `jal` 调用别人，原来的 `ra` 会被覆盖，所以递归函数必须保存 `ra`。
- `s0`、`s1` 是 callee-saved registers。callee 用了它们，就要在返回前恢复。
- `struct node { int val; struct node *next; }` 中，`val` offset 是 0，`next` offset 是 4。
- 递归调用 `reverse(next_node, head)`：第一个参数放 `a0 = t0`，第二个参数放 `a1 = s0`。
- 尾递归优化版本可以用 `j reverse_opt` 或 `jal x0, reverse_opt`，因为不需要返回到当前函数继续执行。

小例子：

```asm
lw t0, 4(a0)   # t0 = head->next
sw a1, 4(a0)   # head->next = prev
mv a1, a0      # prev = head
mv a0, t0      # head = next
j reverse_opt  # tail call，不改 ra
```

栈空间计算：非优化版本每层 12 bytes，长度 6 的链表递归深度是 7 层，包括最后一次 `head == NULL` 检查，所以节省 `12 × 7 = 84` bytes。

易错点：只保存 `a0/a1` 不是 calling convention 的重点；真正必须保存的是被本函数使用且有规则要求的 `ra` 和 `s*`。

### Q4. Scalar and Loop Unrolling [10 points]

对应 slides：[L13. Pipeline_26.pdf](<../slides/L13. Pipeline_26.pdf>)、[L15. Multi-issue26.pdf](<../slides/L15. Multi-issue26.pdf>)、[L20. Parallelism_2026.pdf](<../slides/L20. Parallelism_2026.pdf>)。

这一题考单发射 in-order pipeline 上的 stall 计算，以及怎样通过 loop unrolling 消除 stall。

已知：

- single-issue：每 cycle 最多发射一条指令。
- full bypassing：可以把结果直接转发给后续指令，减少等待。
- load latency = 2 cycles。
- floating-point latency = 3 cycles。

关键判断：

- `I1 -> I3` 和 `I2 -> I5` 的 load-use 距离足够远，不 stall。
- `I3 -> I5` 是 `fmul` 到 `fadd`，需要等浮点结果，stall 1 cycle。
- `I5 -> I7` 是 `fadd` 到 `fsw`，也 stall 1 cycle。
- 每轮 8 条指令 + 2 个 stall = 10 cycles。
- 每轮有 2 个 floating-point arithmetic operations：`fmul` 和 `fadd`。
- 平均 FLOPs/cycle = `2 / 10 = 0.2`。

Loop unrolling 的直觉：把两轮循环交错排布，用第 2 轮中独立的 load / addi 去填第 1 轮的等待时间。最小展开因子是 2。

易错点：unrolling factor 是最终循环体里复制了几份原始计算，不是额外复制几份。

### Q5. Very Long Instruction Word [6 points]

对应 slides：[L15. Multi-issue26.pdf](<../slides/L15. Multi-issue26.pdf>)。

这一题考 VLIW：软件显式把多条操作打包进同一个很长指令，让不同 slot 并行执行。

slot 限制：

- Slot 0：memory access。
- Slot 1：branch。
- Slot 2/3：integer arithmetic。

VLIW 内部规则：

- 同一条 VLIW 指令里的操作同时读寄存器、同时执行、同时写回。
- 同一条 VLIW 指令内部不能有数据依赖。
- 不能有两个操作写同一个目的寄存器。
- branch 不能在一条 VLIW 指令中间发生；整条 VLIW 指令从程序角度是 atomic。

这题的最优答案是 4 cycles。判断方法不是看原始顺序能不能随便乱排，而是看每条指令的依赖：

- `I6: mul x28, x28, x29` 依赖 `I4` 和 `I5`。
- `I7: add x10, x10, x28` 依赖 `I3` 和 `I6`。
- `I11: beq x5, x6, I4` 依赖 `I1` 和 `I10`。

易错点：两个指令在不同 slot 里，不代表一定能放同一 cycle；如果后者读前者本 cycle 才写的寄存器，就有 VLIW 内部数据依赖，不能同包。

### Q6. Cache [29 points]

对应 slides：[L16. Cache I_26.pdf](<../slides/L16. Cache I_26.pdf>)、[L18. DM Cache_2026.pdf](<../slides/L18. DM Cache_2026.pdf>)、[L19. SA Cache_2026_update.pdf](<../slides/L19. SA Cache_2026_update.pdf>)。

这是全卷分值最高的题，考 cache anatomy、C struct layout、trace、miss rate 和 AMAT。

#### Q6(a). Single-Level Cache [17 points]

Cache 参数：

- 32-bit address。
- cache size = 8 KiB = `2^13` bytes。
- 4-way set-associative。
- block size = 8 bytes = `2^3` bytes。

地址分解：

- offset bits = `log2(block size) = 3`。
- cache blocks = `2^13 / 2^3 = 2^10`。
- sets = `2^10 / 4 = 2^8`，所以 index bits = 8。
- tag bits = `32 - 8 - 3 = 21`。

Struct layout：

```c
struct A {
  short a; // offset 0
  int b;   // offset 4
  short c; // offset 8
};         // sizeof(struct A) = 12
```

原因：`int b` 需要 4-byte alignment，所以 `a` 后面有 padding；`c` 后面也 padding 到结构体整体 4-byte 对齐。

Loop X 的访问是连续写 `a,b,c`。8-byte block 下，`0x10000` 和 `0x10004` 在同一个 block；`0x10008` 和 `0x1000C` 在下一个 block。因此写 miss 后 write-allocate 会把 block 放进 cache，紧接着的同 block 写就是 hit。

Loop Y 的关键：`+=` 不是一次访问，而是 RHS read、LHS read、LHS write。比如：

```c
arr[32].a += arr[0].a;
```

访问顺序是读 `arr[0].a`，读 `arr[32].a`，写 `arr[32].a`。

AMAT 公式：

`AMAT = Hit Time + Miss Rate × Miss Penalty`

本题 traced overall miss rate 是 33%，所以 `1 + 0.33 × 80 = 27.4 cycles`。

#### Q6(b). Two-Level Cache [12 points]

L1 参数：

- size = 1 KiB = `2^10` bytes。
- direct-mapped。
- block size = 8 bytes = `2^3`。
- offset = 3，blocks/sets = `2^7`，index = 7，tag = `32 - 7 - 3 = 22`。

L2 参数：

- size = 16 KiB = `2^14` bytes。
- direct-mapped。
- block size = 16 bytes = `2^4`。
- offset = 4，blocks/sets = `2^10`，index = 10，tag = `32 - 10 - 4 = 18`。

策略重点：

- Write-through：写要继续传到下一层。
- No-write-allocate：写 miss 不把目标 block 装入 cache。
- 所以 Loop X 里连续写地址即使在同一 block，也都可能是 miss，因为写 miss 不分配。

多级 AMAT 公式：

`AMAT = HT1 + L1 miss rate × (HT2 + L2 local miss rate × MMAT)`

注意 `local miss rate` 是“到达这一层的访问里 miss 的比例”，不是总访问里的比例。

本题按 read AMAT 可算：

`1 + 67% × (10 + 100% × 120) = 88.1 cycles`

但因为 write-through/no-write-allocate 下写路径固定访问 L2 和 memory，write AMAT 也可写成 `1 + 10 + 120 = 131 cycles`。题目答案接受两种。

易错点：write-back/write-through 和 write-allocate/no-write-allocate 是两组独立策略，不要混成一个概念。

### Q7. Performance and Amdahl's Law [10 points]

对应 slides：[L01. Intro_26.pdf](<../slides/L01. Intro_26.pdf>)、[L13. Pipeline_26.pdf](<../slides/L13. Pipeline_26.pdf>)、[L20. Parallelism_2026.pdf](<../slides/L20. Parallelism_2026.pdf>)。

这一题考三个性能公式。

#### Q7(a). 指令数和 CPI 同时变化

原程序 10 秒。新编译器让 instruction count 变成 50%，但其中一半指令 CPI 变为原来的 140%，另一半不变。

新时间比例：

`50% × (50% × 1 + 50% × 1.4) = 0.5 × 1.2 = 0.6`

新运行时间：

`10 × 0.6 = 6.0 seconds`

#### Q7(b). 平均 CPI 和处理器比较

平均 CPI 是加权平均：

`Average CPI = Σ(某类指令比例 × 该类 CPI)`

P1：

`0.1×1 + 0.2×2 + 0.5×3 + 0.2×3 = 2.6`

P2：

`0.1×3 + 0.2×2 + 0.5×2 + 0.2×2 = 2.1`

比较速度要看：

`CPU time = Instruction count × CPI / Clock rate`

同一个程序 instruction count 相同，所以比 `CPI / clock rate`：

- P1：`2.6 / 2.5`
- P2：`2.1 / 3`

P2 更快。

#### Q7(c). Amdahl's Law

Amdahl's Law：

`Speedup = 1 / ((1 - fE) + fE / N)`

其中：

- `fE` 是可被加速/并行化的时间比例。
- `N` 是并行执行单元数量。
- `1 - fE` 是永远串行的部分。

本题 `fE = 0.80`，目标 speedup = 4：

`4 = 1 / (0.20 + 0.80 / N)`

所以：

`0.25 = 0.20 + 0.80 / N`

`N = 16`

易错点：可并行部分占 80%，所以最大加速上限是 `1 / 0.2 = 5×`，目标 4× 是可能的，但需要 16 个执行单元。

### Q8. Multithreading and OpenMP [7 points]

对应 slides：[L20. Parallelism_2026.pdf](<../slides/L20. Parallelism_2026.pdf>)。注：本地 slides 未直接搜到 OpenMP/reduction 关键词，下面按并行主题归类。

这一题考并行程序正确性，而不是只考“开更多线程会不会更快”。

原程序：

```c
if (A[i] < 0) negatives += 1;
else non_negatives += 1;
```

多个线程会同时更新 `negatives` 或 `non_negatives`。`+= 1` 不是原子操作，它通常包含 read、add、write 三步。所以两个线程可能读到同一个旧值，然后都写回同一个新值，导致计数丢失。

这叫 data race：多个线程并发访问同一共享变量，至少一个是写，并且没有同步。

正确写法用 reduction：

```c
#pragma omp parallel for reduction(+:zeros)
for (i = 0; i < size; i++) {
  if (A[i] == 0) zeros++;
}
```

`reduction(+:zeros)` 的意思是：每个线程先有自己的局部 `zeros`，最后再用 `+` 合并，避免多个线程同时写同一个共享变量。

易错点：`parallel for` 只负责分配循环迭代，不会自动保护共享变量更新。

## 5. 按知识模块复习

### 5.1 Calling Convention

先记住三类寄存器：

- 参数/返回值：`a0-a7`，其中 `a0/a1` 常放返回值。
- 返回地址：`ra`，执行 `jal` 会覆盖它。
- callee-saved：`s0-s11`，callee 用了就要保存和恢复。

递归函数最容易考 `ra`。因为每次递归 `jal` 都会写新的返回地址；如果不保存旧 `ra`，函数回不去。

### 5.2 Pipeline Hazard 与 Scheduling

Hazard 是“下一步想做但条件还没准备好”。

- Data hazard：数据还没产生，后面就要读。
- Structural hazard：两个操作抢同一个硬件资源。
- Control hazard：分支方向/目标还没确定。

Forwarding 可以减少等待，但不能消灭所有等待。load-use 和长 latency 浮点结果常常还要 stall。

### 5.3 Loop Unrolling

Loop unrolling 的目的不是让代码变短，而是创造更多独立指令。独立指令可以填进等待空隙，让 pipeline 少 stall，也能帮助 VLIW/SIMD 找到并行度。

你可以这样判断：如果一轮循环里有等待，就看两轮循环交错后，另一轮的独立指令能不能塞进去。

### 5.4 VLIW / Multi-Issue

VLIW 是 static multi-issue：编译器或软件决定哪些操作同 cycle 发射。

做题步骤：

1. 给每条指令标出依赖。
2. 看每条指令属于 memory、branch 还是 arithmetic。
3. 每一行 VLIW 指令内，检查 slot 类型、写寄存器冲突、读写依赖。
4. branch 通常放在依赖满足之后，不能“半条指令执行完就跳”。

### 5.5 Cache Trace

Cache trace 题要按固定流程做：

1. 先算 struct layout 和每个字段地址。
2. 算 offset/index/tag 位数。
3. 对每个内存访问写出地址。
4. 判断这个地址所在 block 是否已经在对应 cache set/line。
5. 根据 write policy 更新 cache 状态。

地址公式：

- `offset bits = log2(block size)`
- `number of blocks = cache size / block size`
- direct-mapped：`index bits = log2(number of blocks)`
- N-way set-associative：`sets = number of blocks / N`
- `tag bits = address bits - index bits - offset bits`

### 5.6 AMAT

Single-level：

`AMAT = Hit Time + Miss Rate × Miss Penalty`

Two-level：

`AMAT = HT1 + MR1 × (HT2 + MR2_local × MP2)`

其中 `MR2_local` 是“进入 L2 的访问里有多少 miss”，不是“所有内存访问里有多少 L2 miss”。

### 5.7 Amdahl's Law

Amdahl's Law 说的是：总加速被不能加速的部分限制。

公式：

`Speedup = 1 / ((1 - fE) + fE / S)`

如果加速方式是并行化，`S` 常写成 `N`，表示 N 个执行单元。

### 5.8 OpenMP Reduction

并行循环里，如果多个线程都写同一个计数器，就要同步。

- `critical`：大家排队更新，正确但可能慢。
- `atomic`：保护单个简单更新。
- `reduction`：每个线程局部算，最后合并，最适合求和/计数。

## 6. 最容易混的点

1. CPI 高不一定慢：还要看 clock rate 和 instruction count。
2. IPC 高不一定快：同样要看 frequency、instruction count 和程序本身。
3. RAW 是 data hazard，不是 structural hazard。
4. Direct-mapped cache 不需要 replacement policy；set-associative 才要在一个 set 里选 victim。
5. Write-through 不等于 no-write-allocate；write policy 和 allocation policy 要分开看。
6. `+=` 在并行程序里不是自动原子的。
7. `j reverse_opt` 是 tail call，不会改 `ra`；`jal reverse_opt` 会改 `ra`。
8. Struct 图里 bit 编号从右到左，不代表 C 代码字段声明顺序反了；本题实际地址 offset 是 `a=0`、`b=4`、`c=8`。
9. AMAT 的二级 cache 公式用 L2 local miss rate，不要直接拿 global miss rate 塞进去。
10. VLIW 同一行的操作同时读写，所以不能把“本行刚算出来的结果”给本行另一条操作用。

## 7. 复习优先级

最高优先级：

- Q6 cache：地址分解、struct layout、trace、write policy、AMAT。
- Q3 calling convention：递归保存 `ra/s0/s1`、参数传递、尾递归。
- Q4/Q5 pipeline scheduling、unrolling、VLIW slot 打包。

第二优先级：

- Q7 performance：CPU time、平均 CPI、Amdahl's Law。
- Q8 OpenMP：data race 和 reduction。

基础保分点：

- Q2 概念判断：combinational circuit、FSM、IPC/CPI、cache associativity、CISC vs RISC。
- 常见术语定义：hit/miss、miss penalty、local miss rate、data-level parallelism、thread-level parallelism。

你可以这样记：**函数调用看 `ra/s`，流水线看依赖距离，VLIW 看同包依赖，cache 先算地址，性能公式永远先写 CPU time 或 Amdahl。**
