# Midterm II 2024 考点汇总

## 1. 一句话先讲清

这套卷子主要考“C 程序、cache、datapath 和 pipeline 怎样互相影响性能与正确性”，重点是地址计算、cache trace、控制信号、立即数生成和流水线 hazard。

## 2. 总体考查范围

- 计算机体系结构大思想：abstraction、Moore's law、common case fast、memory hierarchy、parallelism、pipeline、dependability、performance evaluation。
- CALL / assembler：两遍扫描解析 PC-relative target address。
- C 与性能：矩阵转置、1-D array 下标计算、矩阵乘法的 CPI 和 runtime。
- Cache：set-associative、direct-mapped、tag/index/offset、NRU/LRU/FIFO、multi-level cache、local miss rate。
- Datapath：single-cycle CPU、`reg_en` stuck-at fault、`lui` / `auipc` 控制信号、opcode 译码、immediate generator。
- Pipeline：5-stage pipeline、RAW hazard、forwarding、最大频率、structural hazard、WAW hazard。

## 3. 对应 Slides 速查

| 知识模块 | 对应 slides | 说明 |
|---|---|---|
| 课程大思想、性能公式 | [L01. Intro_26.pdf](<../slides/L01. Intro_26.pdf>) | great ideas、Amdahl、performance evaluation |
| C 数组、指针、`malloc`、`free` | [L03. C Language_26.pdf](<../slides/L03. C Language_26.pdf>)、[L04. C memory management_26.pdf](<../slides/L04. C memory management_26.pdf>) | 1-D array 索引、指针、动态分配 |
| RISC-V 基本指令、load/store | [L05. RISC-V-1_26.pdf](<../slides/L05. RISC-V-1_26.pdf>) | `lw`、`sw`、寄存器和内存访问 |
| 分支、PC-relative、函数调用 | [L06. RISC-V-2_26.pdf](<../slides/L06. RISC-V-2_26.pdf>) | `beq`、PC、branch target |
| RISC-V encoding、U-type、`lui`、`auipc` | [L07. RISC-V 3_26.pdf](<../slides/L07. RISC-V 3_26.pdf>) | opcode、立即数格式、U-type |
| CALL、assembler 两遍扫描 | [L08. CALL_26.pdf](<../slides/L08. CALL_26.pdf>) | assembler、label、PC-relative address |
| Datapath 与 controller | [L11. Datapath_26.pdf](<../slides/L11. Datapath_26.pdf>)、[L12. Datapath & Controller 26.pdf](<../slides/L12. Datapath & Controller 26.pdf>) | single-cycle datapath、control signals |
| Pipeline、hazard、forwarding、频率 | [L13. Pipeline_26.pdf](<../slides/L13. Pipeline_26.pdf>)、[L14. Pipeline II_26.pdf](<../slides/L14. Pipeline II_26.pdf>) | 5-stage pipeline、RAW、stall、forwarding |
| Cache 基础 | [L16. Cache I_26.pdf](<../slides/L16. Cache I_26.pdf>) | locality、hit/miss、cache hierarchy |
| Replacement policy、FIFO/LRU/write-back | [L17. Cache II-fully associative cache_2026.pdf](<../slides/L17. Cache II-fully associative cache_2026.pdf>) | LRU、FIFO、write-back |
| Direct-mapped cache | [L18. DM Cache_2026.pdf](<../slides/L18. DM Cache_2026.pdf>) | direct-mapped 地址划分、无需替换策略 |
| Set-associative cache、AMAT、多级缓存 | [L19. SA Cache_2026_update.pdf](<../slides/L19. SA Cache_2026_update.pdf>) | N-way set、LRU、write-through/write-back、local miss rate |

## 4. 按题号看考点

### Q1. First Task [1 point]

对应 slides：无。

这题是考试流程题，按要求填写姓名和邮箱。

易错点：不是技术题，不要漏写每页 email。

### Q2. MISC [10 points]

对应 slides：[L01](<../slides/L01. Intro_26.pdf>)、[L08](<../slides/L08. CALL_26.pdf>)、[L11](<../slides/L11. Datapath_26.pdf>)、[L12](<../slides/L12. Datapath & Controller 26.pdf>)。

这一题考三个小模块。

第一部分是体系结构八个“大思想”。可写任意四个，例如：

- Abstraction：用层次化接口隐藏复杂细节。
- Moore's Law：晶体管规模长期增长，推动硬件能力提升。
- Make common case fast：优化最常发生的情况。
- Memory hierarchy：用 cache 等层次结构弥合速度和容量差异。
- Parallelism：同时做多个工作。
- Pipeline：把一条任务拆成阶段，让多条指令重叠执行。
- Dependability with redundancy：用冗余提高可靠性。
- Performance evaluation：用可量化指标比较系统。

第二部分考 assembler two-pass。第一遍记录 label 地址，第二遍才能把 PC-relative branch/jump 的目标偏移填进去，所以答案是 True。

第三部分考 datapath 的 `reg_en` stuck at 1。`reg_en` 是 register file write enable。正常情况下，`beq` 和 `sw` 不应该写寄存器；如果 `reg_en=1`，它们会在时钟沿错误写回 `rd` 对应寄存器，所以 `beq` 和 `sw` 不能正常工作。

易错点：`lw` 本来就要写寄存器，`sub` 也要写寄存器；它们不因为 `reg_en=1` 本身出错。

### Q3. C, Basic Cache, and Performance [12 points]

对应 slides：[L03. C Language_26.pdf](<../slides/L03. C Language_26.pdf>)、[L04. C memory management_26.pdf](<../slides/L04. C memory management_26.pdf>)、[L13. Pipeline_26.pdf](<../slides/L13. Pipeline_26.pdf>)、[L16. Cache I_26.pdf](<../slides/L16. Cache I_26.pdf>)。

这一题把 C 数组访问、cache locality 和性能公式放在一起考。

#### Q3(a). Matrix Transpose

题目给的是一维数组表示矩阵，所以要手动把二维坐标换成一维下标。

如果原矩阵 `Y` 有 `m` 行、`n` 列，行优先存储时：

- `Y[i][j]` 的一维下标是 `i * n + j`。
- 转置后 `Z[j][i]` 的一维下标是 `j * m + i`。

小例子：

```c
Z[j * m + i] = Y[i * n + j];
```

这里 `malloc(m * n * sizeof(int))` 用来给转置矩阵分配空间，最后 `free(Y)` 说明原矩阵不再需要。

易错点：转置后 `Z` 的行数是 `n`，列数是 `m`，所以 `Z[j][i]` 的 stride 是 `m`，不是 `n`。

#### Q3(b). Matrix Multiplication CPI 和 Runtime

Line 6：

```c
W[i][j] += X[i][t] * Z[j][t];
```

题目简化规定：

- `X[i][t]`、`Z[j][t]`、`W[i][j]` 各需要一次 load，共 3 次 load。
- 乘法 1 次。
- 加法 1 次。
- 写回 `W[i][j]` 需要 1 次 store。

总指令数：`3 + 1 + 1 + 1 = 6`。

总 cycles：`3×2 + 1×4 + 1×1 + 1×2 = 13`。

平均 CPI：

`CPI = total cycles / instruction count = 13 / 6`

Runtime 公式：

`CPU time = total cycles / clock rate`

当 `m=32, n=16, k=8` 时，Line 6 执行 `m*n*k = 4096` 次，所以：

`time = 4096 × 13 / (2.5 × 10^9) ≈ 21.3 us`

易错点：平均 CPI 是 `13/6`，但估算 runtime 时用的是每次 Line 6 的总 cycles `13`。

### Q4. More Cache [22 points]

对应 slides：[L16. Cache I_26.pdf](<../slides/L16. Cache I_26.pdf>)、[L17. Cache II-fully associative cache_2026.pdf](<../slides/L17. Cache II-fully associative cache_2026.pdf>)、[L18. DM Cache_2026.pdf](<../slides/L18. DM Cache_2026.pdf>)、[L19. SA Cache_2026_update.pdf](<../slides/L19. SA Cache_2026_update.pdf>)。

这一题考矩阵转置的 cache trace。

代码：

```c
dst[j][i] = src[i][j];
```

数组是 `int array[4][4]`，每个 `int` 是 4 bytes，row-major 存储。

地址公式：

- `src[i][j]` 地址：`0x40 + (i * 4 + j) * 4`
- `dst[j][i]` 地址：`0x80 + (j * 4 + i) * 4`

Cache 参数：

- 8-bit address。
- cache size = 32 bytes。
- block size = 8 bytes，所以 offset = `log2(8)=3` bits。
- cache blocks = `32 / 8 = 4`。
- 2-way set-associative 时，sets = `4 / 2 = 2`，所以 set index = 1 bit。
- tag = `8 - 1 - 3 = 4` bits。

为什么 hit rate 是 25%：

- 一个 8-byte block 放两个 `int`。
- 顺序读 `src` 时，相邻两个元素常常同 block，所以第二个可能 hit。
- 写 `dst[j][i]` 是按列写，地址跨度大，更容易冲突或 miss。
- transpose 天然对 `src` 友好，对 `dst` 不友好。

NRU 与 LRU 在这里等价的直觉：2-way set 里只有两个位置，访问模式较短，NRU 选“最近未用”的效果和 LRU 选“最久未用”的效果一致。

FIFO 与 direct-mapped 表格题的做法：

1. 按循环顺序列访问：先读 `src[i][j]`，再写 `dst[j][i]`。
2. 把地址除以 block size，得到 memory block。
3. 用 index 找 set/line。
4. set-associative 下如果 set 满了，FIFO 淘汰最早进入的 block。
5. direct-mapped 下同 index 的新 block 直接替换旧 block。

易错点：`dst[j][i]` 不是 `dst[i][j]`；转置写入的访问顺序和 `src` 读取顺序完全不同。

### Q5. Multilevel Cache [17 points]

对应 slides：[L16. Cache I_26.pdf](<../slides/L16. Cache I_26.pdf>)、[L19. SA Cache_2026_update.pdf](<../slides/L19. SA Cache_2026_update.pdf>)。

这一题考多级缓存的概念判断和访问时间计算。

#### Q5(a). True / False

关键点：

- 算术指令在 IF 阶段取指会访问 instruction cache；之后没有 data memory access，所以如果 IF 已经访问到 L2，后续执行期间不会再访问 cache。这题答案 True。
- 4-way set-associative 的意思是“一个 set 里有 4 个 way”，不是“可能在 4 个 set 里”。一个地址只映射到一个 set，所以该说法 False。
- L1 write-through 表示 L1 写命中也要把写传到下一层，所以会写 L2，答案 True。
- CPI 大不必然说明 cache miss rate 大。CPI 还可能受指令类型、分支、流水线 stall、长延迟运算影响，答案 False。

#### Q5(b). Multi-level Access Time

已知：

- L1I 和 L1D hit time = 2 cycles。
- L2 hit time = 12 cycles。
- Main memory access time = 80 cycles。
- 程序有 5 条 load/store 指令。
- 所有 instruction fetch 都 hit in L1I。

如果 5 次 data access 都 miss in L1D 但 hit in L2：

- 取指：`5 × 2`
- data 先访问 L1D：`5 × 2`
- L1D miss 后访问 L2：`5 × 12`

总 cycles：

`5×2 + 5×2 + 5×12 = 80 cycles`

第二问限制总 memory access cycles 不超过 200。把 5 次 data access 分成：

- `x`：L1D hit 数量。
- `y`：L1D miss 但 L2 hit 数量。
- `z`：L2 miss 数量。

其中 `x + y + z = 5`。

题解推得最多可以有 `z=2` 次访问到 main memory。因为 local miss rate of L2 是 `L2 misses / L2 accesses`，在最极端情况下 L2 accesses 也可以都是 miss，所以最大 local miss rate 可以达到 100%。

易错点：local miss rate 只看“进入 L2 的访问”，不是除以全部 5 条指令。

### Q6. Datapath [20 points]

对应 slides：[L07. RISC-V 3_26.pdf](<../slides/L07. RISC-V 3_26.pdf>)、[L11. Datapath_26.pdf](<../slides/L11. Datapath_26.pdf>)、[L12. Datapath & Controller 26.pdf](<../slides/L12. Datapath & Controller 26.pdf>)。

这一题考如何修改 single-cycle datapath 来支持 U-type 指令。

#### Q6(a). Control Signals

`lui rd, imm`：

- 语义：`rd = imm << 12`。
- 不需要 ALU 真正计算。
- 写回来源选择 shifted immediate，所以 `wb_src = 2`。
- 要写寄存器，所以 `reg_en = 1`。
- 不读/写 data memory，所以 `re=0, we=0`。
- `op1_src`、`op2_src` 不影响结果，可以是 `x`。

`auipc rd, imm`：

- 语义：`rd = PC + (imm << 12)`。
- ALU 左输入要选 PC，所以 `op1_src = 1`。
- ALU 右输入要选 immediate，所以 `op2_src = 1`。
- 写回 ALU result，所以 `wb_src = 1`。

`add rd, rs1, rs2`：

- ALU 左输入选 `x[rs1]`，右输入选 `x[rs2]`。
- 所以 `op1_src = 0, op2_src = 0`。
- 写回 ALU result，`wb_src = 1`。

#### Q6(b). Opcode Logic

只用 opcode 识别 `auipc` 和 `lui`。

- `auipc` opcode 是 `0010111`。
- `lui` opcode 是 `0110111`。

所以：

```text
op1_src   = ~i6 & ~i5 &  i4 & ~i3 & i2 & i1 & i0
wb_src[1] = ~i6 &  i5 &  i4 & ~i3 & i2 & i1 & i0
```

直觉：

- `op1_src=1` 只给 `auipc`，因为只有它要用 PC 作为 ALU 输入。
- `wb_src[1]=1` 只给 `lui`，因为它要从 write-back mux 的第 2 路写回 shifted immediate。

易错点：不要把 `beq` 加进 `op1_src`。本 datapath 中 branch target 的 `PC+imm` 由左侧独立 adder 计算，不由 ALU 计算。

#### Q6(c). Immediate Generator

立即数生成器要同时支持 I/S/B/U 类型。

核心记法：

- I-type：`imm[11:0] = inst[31:20]`，高位符号扩展。
- S-type：`imm[11:5] = inst[31:25]`，`imm[4:0] = inst[11:7]`。
- B-type：`imm[12] = inst[31]`，`imm[11] = inst[7]`，`imm[10:5] = inst[30:25]`，`imm[4:1] = inst[11:8]`，`imm[0]=0`。
- U-type：`imm[31:12] = inst[31:12]`，`imm[11:0]=0`。

题图中补 U-type 的重点是：`lui/auipc` 的 lower 12 bits 必须是 0，而 upper 20 bits 来自 `inst[31:12]`。

易错点：`lui` 写的是 `imm << 12`，不是把 20-bit immediate 原样写进低 20 位。

### Q7. Pipeline [18 points]

对应 slides：[L13. Pipeline_26.pdf](<../slides/L13. Pipeline_26.pdf>)、[L14. Pipeline II_26.pdf](<../slides/L14. Pipeline II_26.pdf>)。

这一题考 5-stage pipeline 和非典型 pipeline 里的 hazard。

程序：

```asm
lw  t1, 0(a0)
add t2, t1, t1
xor t4, t3, t2
sub t6, t5, t2
sw  t5, 1(t1)
```

#### Q7(a). Data Hazards

RAW hazard 是 read-after-write：前一条还没写完，后一条就要读。

本题需要识别：

- `lw(1)` 写 `t1`，`add(2)` 读 `t1`。
- `add(2)` 写 `t2`，`xor(3)` 读 `t2`。
- `add(2)` 写 `t2`，`sub(4)` 读 `t2`。

题解没有把 `lw(1)` 到 `sw(5)` 的 `t1` 算进去，因为距离已经足够远，按该题空格设计不要求列更多 hazard。

#### Q7(b). Forwarding Only

可以只靠 forwarding 解决的是 `add(2)->xor(3)` 和 `add(2)->sub(4)`。

`lw(1)->add(2)` 是典型 load-use hazard。load 的数据要到 MEM 后才有，紧跟着的 `add` 在 EX 阶段就要用，单靠 forwarding 不够，仍需要 stall 或 nop。

#### Q7(c). Max Frequency

流水线时钟周期由最慢 stage 决定。

各 stage：

- IF = 200 ps
- ID = 100 ps
- EXE = 100 ps
- MEM = 500 ps
- WB = 100 ps

最长是 500 ps，所以：

`frequency = 1 / 500 ps = 2 GHz`

#### Q7(d). Pipelined Instruction Latency

题目问的是“单条指令从 IF 到 WB 的总时间”，不是 throughput。

流水线后每条指令要经历 5 个 500 ps cycle，总 latency 是 `5 × 500 ps = 2500 ps`。非流水线单周期大约是各阶段延迟之和 `200+100+100+500+100 = 1000 ps`。所以单条指令 latency 变长，答案 True。

易错点：pipelining 提高的是吞吐率，不一定缩短单条指令完成时间。

#### Q7(e). Structural Hazard

非典型设计中：

- `add` 第 5 cycle 写 register file。
- `xor` 第 5 cycle 也写 register file。
- 题目规定 register file 在一个上升沿只能写一个 32-bit value。

两个指令争用同一个写端口，所以是 structural hazard。

Structural hazard 的定义：硬件资源不够，两个操作同一时间想用同一个资源。

#### Q7(f). WAW Hazard

程序：

```asm
lw  t2, 0(a0)
add t2, t1, t0
```

按程序顺序，最后 `t2` 应该是 `add` 的结果。但时序图里：

- `add` 在 CC6 写 `t2`。
- `lw` 在 CC7 写 `t2`。

后面的 `lw` 写回覆盖了更晚指令 `add` 的结果，违反程序顺序。这是 WAW hazard，即 write-after-write。

易错点：在经典 5-stage in-order pipeline 中通常不出现 WAW，但在不同指令有不同执行长度、写回时间乱序时，WAW 就可能出现。

## 5. 按知识模块复习

### 5.1 C 数组与矩阵转置

C 的二维数组按 row-major 存储。对 `int A[R][C]`：

`A[i][j]` 地址 = `base + (i * C + j) * sizeof(int)`

转置时 `Z[j][i] = Y[i][j]`，所以 `Z` 的 stride 要用转置后的列数。

### 5.2 Cache 地址分解

做 cache anatomy 时按三步：

1. `offset bits = log2(block size)`
2. `sets = cache size / block size / associativity`
3. `tag bits = address bits - index bits - offset bits`

本卷典型例子：8-bit address、32B cache、8B block、2-way。

- blocks = 4
- sets = 2
- offset = 3
- index = 1
- tag = 4

### 5.3 Replacement Policy

- Direct-mapped：每个 block 只有一个位置，不需要 replacement policy。
- Set-associative：每个 set 有多个 way，需要选 victim。
- LRU：淘汰最久未使用。
- FIFO：淘汰最早进入 cache。
- NRU：用“最近是否使用过”的近似信息做选择。

### 5.4 Multi-Level Cache

多级缓存题要分清：

- L1I：取指访问。
- L1D：load/store 数据访问。
- L2：L1 miss 后才访问。
- Main memory：L2 miss 后才访问。

Local miss rate：

`L2 local miss rate = L2 misses / L2 accesses`

不要除以所有 instruction count。

### 5.5 Datapath Control

控制信号的本质是“让数据走正确的路”。

- `reg_en`：是否写 register file。
- `re/we`：是否读/写 data memory。
- `op1_src`：ALU 左输入选 PC 还是 `rs1`。
- `op2_src`：ALU 右输入选 immediate 还是 `rs2`。
- `wb_src`：写回 register file 的数据来自 memory、ALU result，还是 immediate。

判断一条指令控制信号时，先写语义，再看数据从哪里来、到哪里去。

### 5.6 RISC-V Immediate Formats

最常考的是立即数位拼接：

- I-type 连续：`inst[31:20]`
- S-type 拆成两段：`inst[31:25]` 和 `inst[11:7]`
- B-type 更分散，最低位补 0
- U-type 高 20 位直接放到 `imm[31:12]`，低 12 位补 0

### 5.7 Pipeline Hazards

三类大 hazard：

- Data hazard：数据依赖，例如 RAW。
- Structural hazard：硬件资源冲突，例如两个指令同 cycle 写同一个单写口 register file。
- Control hazard：分支下一条 PC 不确定。

三类数据依赖：

- RAW：后读前写，最经典。
- WAR：后写前读，在乱序或特殊 pipeline 中可能出现。
- WAW：两个写同一寄存器，写回顺序错了。

## 6. 最容易混的点

1. `dst[j][i] = src[i][j]` 中，`dst` 是按列写，不是连续写。
2. 平均 CPI 是 cycles / instructions；runtime 用总 cycles / frequency。
3. 4-way set-associative 是一个 set 里 4 个 way，不是一个 block 可以去 4 个 set。
4. L1 write-through 会把 L1 写命中继续传到 L2。
5. CPI 大不等于 cache miss rate 一定大。
6. `lui` 是 `rd = imm << 12`；`auipc` 是 `rd = PC + (imm << 12)`。
7. `beq` 的 branch target 在本 datapath 中由左侧 adder 算，不是 ALU 的 `op1_src` 负责。
8. Pipelining 提高 throughput，但单条指令 latency 可能更长。
9. Load-use hazard 通常不能只靠 forwarding 完全解决。
10. WAW 在经典 5-stage in-order pipeline 不常见，但不同指令写回时间不同就可能出现。

## 7. 复习优先级

最高优先级：

- Q4 cache trace：矩阵转置地址、tag/index/offset、replacement policy。
- Q6 datapath：`lui` / `auipc` 控制信号、opcode 逻辑、立即数生成。
- Q7 pipeline：RAW、forwarding、structural hazard、WAW、频率计算。

第二优先级：

- Q5 multi-level cache：L1I/L1D/L2/main memory 访问时间、local miss rate。
- Q3 C 与性能：一维数组下标、CPI、runtime。

基础保分点：

- Q2 大思想、assembler two-pass、`reg_en` stuck-at fault。
- 基本公式：`CPU time = cycles / clock rate`，`frequency = 1 / clock period`。

你可以这样记：**2024 这卷先算地址，再看数据路；cache 题看 block 和替换，datapath 题看控制信号，pipeline 题看谁读写同一个资源或寄存器。**
