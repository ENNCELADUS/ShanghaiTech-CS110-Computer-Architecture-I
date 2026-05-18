# 2026 Midterm 1 考点汇总

## 1. 一句话先讲清

这张 2026 Midterm 1 主要考查从信息表示、C/RISC-V 基础、函数调用，到 datapath、pipeline、数字电路和性能分析的综合理解。

来源文件：`2026_mid1_solution.pdf`

试卷结构：

| 题号 | 分值 | 主要范围 | 对应 slides |
|---|---:|---|---|
| Q1 | 1 | 填写姓名和邮箱 | 无知识点 slides |
| Q2 | 14 | 杂项基础：浮点舍入、ISA、C 内存错误、CMOS/逻辑、电路/FSM/pipeline 判断 | [L02](<slides/L02. Info Representation_26.pdf>), [L04](<slides/L04. C memory management_26.pdf>), [L05](<slides/L05. RISC-V-1_26.pdf>), [L06](<slides/L06. RISC-V-2_26.pdf>), [L07](<slides/L07. RISC-V 3_26.pdf>), [L08](<slides/L08. CALL_26.pdf>), [L09](<slides/L09. Digital circuits and systems 1_26.pdf>), [L10](<slides/L10. Digital circuits and systems 2_26.pdf>), [L13](<slides/L13. Pipeline_26.pdf>) |
| Q3 | 10 | 浮点扩展与 fCSR 异常标志 | [L02](<slides/L02. Info Representation_26.pdf>) |
| Q4 | 28 | RISC-V 调用约定、汇编翻译、寄存器状态、RAW hazard、forwarding、机器码编码 | [L05](<slides/L05. RISC-V-1_26.pdf>), [L06](<slides/L06. RISC-V-2_26.pdf>), [L07](<slides/L07. RISC-V 3_26.pdf>), [L13](<slides/L13. Pipeline_26.pdf>), [L14](<slides/L14. Pipeline II_26.pdf>) |
| Q5 | 11 | CALL：编译/汇编/链接/加载、内存区域、重定位 | [L03](<slides/L03. C Language_26.pdf>), [L04](<slides/L04. C memory management_26.pdf>), [L08](<slides/L08. CALL_26.pdf>) |
| Q6 | 11 | Datapath：`auipc` 数据通路和控制信号 | [L07](<slides/L07. RISC-V 3_26.pdf>), [L11](<slides/L11. Datapath_26.pdf>), [L12](<slides/L12. Datapath & Controller 26.pdf>) |
| Q7 | 20 | 数字电路：逻辑门、真值表、布尔化简、时序图、FSM、时序分析和流水线 | [L09](<slides/L09. Digital circuits and systems 1_26.pdf>), [L10](<slides/L10. Digital circuits and systems 2_26.pdf>), [L13](<slides/L13. Pipeline_26.pdf>) |
| Q8 | 5 | 性能公式：CPU time、CPI、clock period、stall cycle | [L13](<slides/L13. Pipeline_26.pdf>) |

---

## 2. 总体考查范围

按课程知识线来看，这张卷子大致覆盖：

- 信息表示与浮点数
- C 语言内存与编译流程
- RV32I 指令、寄存器、寻址和机器码
- RISC-V calling convention
- 静态链接、动态链接、加载和运行时内存布局
- 单周期 datapath 和控制信号
- 经典 5-stage pipeline 和数据冒险
- 组合逻辑、时序逻辑、FSM 和 timing analysis
- 性能分析黄金公式

一句话说：这不是只背指令的卷子，而是考你能不能把 C 程序、汇编、硬件数据通路、流水线和性能公式连起来理解。

---

## 3. 对应 Slides 速查

按复习模块看，对应 slides 是：

| 复习模块 | 对应 slides | 这张卷子里怎么考 |
|---|---|---|
| 信息表示、整数解释、浮点舍入、NaN | [L02. Info Representation_26.pdf](<slides/L02. Info Representation_26.pdf>) | Q2 舍入和整数解释；Q3 fCSR 异常标志 |
| C 语言、宏、编译基本流程 | [L03. C Language_26.pdf](<slides/L03. C Language_26.pdf>) | Q5 宏 `MAG` 和编译阶段 |
| C memory management、stack/heap/static/code、`malloc/free` | [L04. C memory management_26.pdf](<slides/L04. C memory management_26.pdf>) | Q2 `free(p++)`；Q5 内存区域 |
| RV32I 基础、load/store、ISA 概念 | [L05. RISC-V-1_26.pdf](<slides/L05. RISC-V-1_26.pdf>) | Q2 ISA 与 RV32I 存储宽度；Q4 汇编基础 |
| RISC-V branch/jump、calling convention | [L06. RISC-V-2_26.pdf](<slides/L06. RISC-V-2_26.pdf>) | Q2 `jal/jalr`；Q4 参数、返回值、caller/callee saved |
| RISC-V 编码、U-type、`auipc` | [L07. RISC-V 3_26.pdf](<slides/L07. RISC-V 3_26.pdf>) | Q4 `bge` 机器码；Q6 `auipc` |
| CALL：assembler/linker/loader、relocation、memory layout | [L08. CALL_26.pdf](<slides/L08. CALL_26.pdf>) | Q5 静态链接、动态链接、加载、`.o` 文件信息 |
| 组合逻辑、CMOS、truth table、NAND | [L09. Digital circuits and systems 1_26.pdf](<slides/L09. Digital circuits and systems 1_26.pdf>) | Q2 CMOS 电路；Q7 逻辑门、真值表、布尔表达式 |
| 时序逻辑、register、FSM、Moore/Mealy、timing | [L10. Digital circuits and systems 2_26.pdf](<slides/L10. Digital circuits and systems 2_26.pdf>) | Q2 FSM 判断；Q7 时序图、FSM、timing analysis |
| Datapath 基础 | [L11. Datapath_26.pdf](<slides/L11. Datapath_26.pdf>) | Q6 数据通路补线 |
| Datapath & Controller、控制信号 | [L12. Datapath & Controller 26.pdf](<slides/L12. Datapath & Controller 26.pdf>) | Q6 `auipc` 控制信号表 |
| Pipeline、CPI、RAW hazard、forwarding、load-use | [L13. Pipeline_26.pdf](<slides/L13. Pipeline_26.pdf>) | Q2 pipeline 判断；Q4 RAW/forwarding；Q8 性能公式 |
| Pipeline II、control hazard 和更完整 pipeline 视角 | [L14. Pipeline II_26.pdf](<slides/L14. Pipeline II_26.pdf>) | Q4/Q8 的 pipeline 背景补充 |

最重要的复习顺序：

1. [L06](<slides/L06. RISC-V-2_26.pdf>) + [L07](<slides/L07. RISC-V 3_26.pdf>)：先把 RISC-V 调用和编码补牢。
2. [L13](<slides/L13. Pipeline_26.pdf>)：再看 RAW、forwarding、load-use 和 CPI。
3. [L09](<slides/L09. Digital circuits and systems 1_26.pdf>) + [L10](<slides/L10. Digital circuits and systems 2_26.pdf>)：最后看数字电路和时序。
4. [L08](<slides/L08. CALL_26.pdf>)：专门复习编译、链接、加载和运行时内存区域。

---

## 4. 按题号看考点

### Q2. MISC 基础判断

这一题考很多小知识点，特点是每个点都不长，但容易因为概念混淆丢分。

对应 slides：

- [L02. Info Representation_26.pdf](<slides/L02. Info Representation_26.pdf>)：浮点舍入、整数表示。
- [L04. C memory management_26.pdf](<slides/L04. C memory management_26.pdf>)：`malloc/free` 和 heap。
- [L05. RISC-V-1_26.pdf](<slides/L05. RISC-V-1_26.pdf>)、[L06. RISC-V-2_26.pdf](<slides/L06. RISC-V-2_26.pdf>)、[L07. RISC-V 3_26.pdf](<slides/L07. RISC-V 3_26.pdf>)：ISA、RV32I、`jal/jalr`。
- [L08. CALL_26.pdf](<slides/L08. CALL_26.pdf>)：loader 概念。
- [L09. Digital circuits and systems 1_26.pdf](<slides/L09. Digital circuits and systems 1_26.pdf>)、[L10. Digital circuits and systems 2_26.pdf](<slides/L10. Digital circuits and systems 2_26.pdf>)：CMOS、FSM。
- [L13. Pipeline_26.pdf](<slides/L13. Pipeline_26.pdf>)：pipeline 基本性能判断。

重点包括：

- 浮点舍入模式
  - `2.5 -> 2`、`-2.5 -> -2`
  - 涉及 round-to-nearest-ties-to-even 和 round-towards-0
- ISA 的定义
  - `x86/amd64`、`ARMv8` 是 ISA
  - `Ubuntu`、`CentOS` 是操作系统，不是 ISA
- C 动态内存错误
  - `malloc` 返回的原始指针被 `p++` 改掉后再 `free(p)` 是 undefined behavior
  - `free` 必须传回 malloc/calloc/realloc 返回的原始地址
- CMOS / transistor-level circuit
  - 根据 PMOS/NMOS 网络判断输出为 1 的输入组合
- RISC-V 指令格式
  - `jal` 是 J-type
  - `jalr` 是 I-type，不是 J-type
- 整数表示
  - 同一个 8-bit pattern 按 unsigned、two's complement、sign-magnitude 解释，值可能完全不同
- RV32I 存储宽度
  - RV32I 没有一条指令能直接 store 8-byte value
- loader / OS / memory
  - loader 负责把可执行文件装入内存，但不能说“从 operating system 装到 memory”
- 计算机与 FSM
  - 计算机可以抽象成 finite-state machine
- pipeline 性能理解
  - pipeline 提高吞吐率，不是减少单条指令本身的执行时间

易错点：

- “操作系统名字”不是 ISA。
- `free(p)` 的 `p` 必须是堆分配返回的起始地址。
- `jalr` 很容易被误认为 jump 类都是 J-type。
- pipeline 让多条指令重叠执行，不等于每条指令 latency 变短。

---

### Q3. Floating-Point Extension

这一题考 RISC-V 浮点扩展的硬件支持和异常标志。

对应 slides：

- [L02. Info Representation_26.pdf](<slides/L02. Info Representation_26.pdf>)：NaN、rounding modes、浮点异常的基础。

核心概念：

- FRF：floating-point register file，浮点寄存器堆，用来保存浮点寄存器。
- fALU：floating-point ALU，负责浮点运算。
- fCSR：floating control and status register，保存浮点异常标志。

需要掌握 5 个 flag：

| Flag | 含义 |
|---|---|
| `NV` | invalid operation，结果为 NaN 时置 1 |
| `DZ` | divide by zero，除以 0 时置 1 |
| `OF` | overflow，结果超出 single precision 范围 |
| `UF` | underflow，结果小到 single precision 无法正常表示 |
| `NX` | inexact，发生舍入，或出现上面任意异常 |

本题实际考法：

- 给出两个 32-bit 浮点数的十六进制表示。
- 执行 `fadd.s` 或 `fmul.s`。
- 判断哪些 fCSR flag 应该置 1。

易错点：

- `NaN` 要触发 `NV`。
- 只要发生异常，`NX` 也可能被置 1。
- 没有异常时 flag 要 reset to 0。
- 题目不是要求算出十进制结果，而是判断异常状态。

---

### Q4. Calling Convention, RISC-V and Pipeline

这是整张卷子分值最高的一题，综合考 C 结构体、RISC-V 汇编、调用约定和流水线冒险。

对应 slides：

- [L05. RISC-V-1_26.pdf](<slides/L05. RISC-V-1_26.pdf>)：RV32I 基础和 load/store。
- [L06. RISC-V-2_26.pdf](<slides/L06. RISC-V-2_26.pdf>)：calling convention、`jal/jalr`、caller/callee saved。
- [L07. RISC-V 3_26.pdf](<slides/L07. RISC-V 3_26.pdf>)：RISC-V instruction encoding、branch immediate、`auipc` 背景。
- [L13. Pipeline_26.pdf](<slides/L13. Pipeline_26.pdf>)：RAW hazard、forwarding、load-use。
- [L14. Pipeline II_26.pdf](<slides/L14. Pipeline II_26.pdf>)：pipeline 后续背景。

#### 4.1 RISC-V calling convention

要会：

- 参数传递：
  - 第 1 个参数放 `a0`
  - 第 2 个参数放 `a1`
- 返回值：
  - 放在 `a0`
- 返回地址：
  - 放在 `ra`

caller-saved 和 callee-saved：

| 寄存器类别 | 谁负责保存 | 例子 |
|---|---|---|
| callee-saved | 被调用者保存 | `s0`, `s1` |
| caller-saved | 调用者保存 | `a0`, `a1`, `t0`, `ra` |

易错点：

- `s` registers 要由 callee 恢复。
- `a` registers 和 `t` registers 不能指望函数调用后还保留旧值。
- `ra` 在 nested call 里也需要调用者自己保护。

#### 4.2 C 结构体到汇编

结构体：

```c
struct Batch {
   int count;
   int capacity;
};
```

在 RV32I 中 `int` 是 4 bytes，所以：

- `b->count` offset 是 `0`
- `b->capacity` offset 是 `4`

本题要求补全 `batch_add` 的汇编：

- 分配 stack frame
- 保存 `ra`, `s0`, `s1`
- 用 `s0` 保存 `b`
- 用 `s1` 保存 `x`
- 访问结构体字段
- 条件调用 `batch_close`
- 返回 `0`
- 恢复寄存器并 `ret`

易错点：

- stack pointer 在函数调用边界要保持 16-byte aligned。
- 不能只分配 12 bytes，因为对齐要求需要 16 bytes。
- 如果跨函数调用还要用某个值，应放在 `s` register 或保存到栈上。

#### 4.3 ISA-level register snapshot

题目给出：

- `batch_add` 起始地址
- 每条指令 4 bytes
- 初始寄存器状态
- `struct b` 在内存中的值

要求在某条指令执行前写出寄存器值。

要会：

- 逐条模拟指令执行。
- 区分“当前 pc”与“上一条执行完的 pc”。
- 理解 ISA-level sequential semantics：前面的指令都已经完成。

易错点：

- `pc` 是下一条要取指的地址。
- `sp` 已经经过 `addi sp, sp, -16`。
- `s0`, `s1` 已经被 `mv` 改成当前函数保存的值。

#### 4.4 Pipeline RAW hazards

RAW hazard 是 read-after-write data hazard。

意思是：

后一条指令要读某个寄存器，但前一条指令还没有把新值写回。

本题考：

- 找出所有 RAW instruction pairs。
- 写出是哪一个 register 造成 hazard。
- 判断哪些 hazard 不能只靠 forwarding 解决。

特别注意：

- `lw` 后面紧跟使用该结果的指令，是典型 load-use hazard。
- load-use hazard 通常不能只靠 forwarding 解决，需要 stall。

本题中不能只靠 forwarding 的核心类型：

- `lw t1, ...` 后立刻 `sub ... t1`
- `lw t0, ...` 后立刻 `add ... t0`

易错点：

- 不是所有 RAW hazard 都需要 stall。
- ALU-to-ALU 的 RAW 通常 forwarding 可以解决。
- load-use 因为数据到 MEM 后才可用，下一条 EX 阶段来不及用。

#### 4.5 RISC-V branch machine code

题目要求把 `bge` 编码成机器码。

要会：

- 判断 `bge` 是 B-type / SB-type 指令。
- 找出 `opcode`, `funct3`, `rs1`, `rs2`, immediate。
- 注意 branch immediate 的 bit 不是连续直接放进去的。

易错点：

- branch offset 是相对 PC 的偏移。
- B-type immediate 要拆开放到不同 bit fields。
- `call` pseudo-instruction 可能展开成多条指令，会影响 offset。

---

### Q5. CALL

这一题考从 C 源码到程序运行的全过程。

对应 slides：

- [L03. C Language_26.pdf](<slides/L03. C Language_26.pdf>)：宏、预处理、C 到目标文件的背景。
- [L04. C memory management_26.pdf](<slides/L04. C memory management_26.pdf>)：stack、heap、static data、code/text。
- [L08. CALL_26.pdf](<slides/L08. CALL_26.pdf>)：assembler、linker、loader、relocation、动态链接。

#### 5.1 运行时内存区域

需要区分：

| 内容 | 位置 |
|---|---|
| 函数机器指令 | TEXT |
| string literal | Static data |
| 局部变量 `p`, `c` | Stack |
| `calloc` 分配出来的数组 | Heap |
| preprocessing macro | 不在运行时内存区域 |
| executable file itself | 不是 main memory 中的某个运行时区域 |

易错点：

- 宏在预处理阶段就被展开，运行时没有一个叫 `MAG` 的对象。
- 指针变量 `p` 本身在 stack，但它指向的内存在 heap。
- string literal 通常在 static data，不在 stack。

#### 5.2 编译、汇编、链接、加载

本题问“最终机器码什么时候才能确定”。

关键区分：

- 编译/汇编后可确定：
  - 函数内部局部跳转，比如三目运算符对应的 branch label。
  - `return 0` 这类本地指令。
- 静态链接后可确定：
  - 静态链接函数，比如 `add`。
- 动态链接/加载后可确定：
  - 动态库函数，比如 `sqrt`, `printf`, `calloc`, `free`。

易错点：

- `main.o` 里通常还没有外部函数的最终绝对地址。
- `.o` 文件会保留 relocation information。
- 动态链接函数的地址要到 loading / dynamic linking 阶段才最终确定。

---

### Q6. Datapath

这一题考单周期 datapath 对 RV32I 指令的支持方式。

对应 slides：

- [L07. RISC-V 3_26.pdf](<slides/L07. RISC-V 3_26.pdf>)：`auipc` 和 U-type encoding。
- [L11. Datapath_26.pdf](<slides/L11. Datapath_26.pdf>)：datapath 基本结构。
- [L12. Datapath & Controller 26.pdf](<slides/L12. Datapath & Controller 26.pdf>)：controller 和控制信号。

核心指令：`auipc`

`auipc rd, imm` 的语义是：

```text
rd = PC + imm
```

所以 datapath 需要能把：

- `PC` 送到 ALU 的一个输入；
- U-type immediate 送到 ALU 的另一个输入；
- ALU 做 add；
- ALU 结果写回 register file。

本题控制信号重点：

| Signal | `auipc` 含义 |
|---|---|
| `PC_src` | 顺序执行，取下一条指令 |
| `wb_src` | 写回 ALU result |
| `re` / `we` | data memory 不读不写 |
| `ALU_op` | add |
| `op1_src` | 选择 PC |
| `op2_src` | 选择 immediate |
| `RegWr_en` | 写寄存器 |
| `imm_src` | U-type |

还考了：

- 哪些 RV32I 指令必须让 `wb_src = 2`
- 答案是 `jal` 和 `jalr`

因为它们要把 `PC + 4` 写回 `rd`。

易错点：

- `lui` 是 `rd = imm`，不是 `PC + imm`。
- `auipc` 一定需要 PC 参与 ALU 加法。
- `jal` 和 `jalr` 写回的是 return address，也就是 `PC + 4`。

---

### Q7. Digital Circuits

这一题考数字电路的基础和时序逻辑。

对应 slides：

- [L09. Digital circuits and systems 1_26.pdf](<slides/L09. Digital circuits and systems 1_26.pdf>)：逻辑门、truth table、组合逻辑。
- [L10. Digital circuits and systems 2_26.pdf](<slides/L10. Digital circuits and systems 2_26.pdf>)：register、FSM、时序电路、timing。
- [L13. Pipeline_26.pdf](<slides/L13. Pipeline_26.pdf>)：pipeline 作为时序优化的背景。

#### 7.1 逻辑门识别

要能从符号判断：

- AND gate 后面带 bubble 是 NAND。

#### 7.2 真值表与布尔表达式

题目给一个组合逻辑电路，要求：

- 写完整 truth table。
- 化简 boolean expression。

本题最终表达式：

```text
OUT = A(B + CD)
```

意思是：

- `A` 必须为 1；
- 并且 `B = 1`，或者 `C` 和 `D` 同时为 1。

易错点：

- 不要只看图猜，要逐级写中间信号。
- bubble 表示取反。
- 化简目标是用最少的 2-input and/or gates 和 not gates。

#### 7.3 时序图与寄存器

加入 register 后，输出不再只由当前输入直接决定。

要会：

- 看 clock edge。
- 判断寄存器什么时候采样输入。
- 输出 `Q` 在采样后更新。

易错点：

- 组合逻辑输出可以随输入变化。
- 寄存器输出只在时钟边沿更新。
- 不要把时序电路当成纯组合电路画。

#### 7.4 FSM 类型

本题答案是 Moore machine。

定义：

- Moore machine：输出只由当前状态决定。
- Mealy machine：输出由当前状态和当前输入共同决定。

易错点：

- 有 register 保存状态时，要先判断输出是否直接依赖当前输入。
- 如果输出来自寄存器状态，通常是 Moore。

#### 7.5 Timing analysis

核心公式：

```text
clock period >= clk-to-q delay + combinational logic delay + setup time
```

最大频率：

```text
f_max = 1 / critical path delay
```

本题未流水线化时：

```text
critical path = 2 ns + 3 ns + 4 ns + 1 ns = 10 ns
f_max = 100 MHz
```

加入 pipeline register 后：

```text
critical path = 2 ns + 3 ns + 3 ns = 8 ns
f_max = 125 MHz
```

易错点：

- critical path 是最长寄存器到寄存器路径。
- 要包括 launching register 的 clk-to-q delay。
- 要包括 receiving register 的 setup time。
- pipeline 能提高频率，但不等于没有寄存器开销。

---

### Q8. Performance Analysis

这一题考 CPU performance 的黄金公式：

对应 slides：

- [L13. Pipeline_26.pdf](<slides/L13. Pipeline_26.pdf>)：CPU time 公式、CPI、pipeline stall。

```text
CPU time = Instruction count * Average CPI * Clock period
```

其中：

- Instruction count：执行了多少条指令。
- Average CPI：平均每条指令多少个 clock cycle。
- Clock period：一个 clock cycle 多长时间，等于 `1 / frequency`。

本题设置：

- P1：不流水线，`f = 2.5 GHz`，`CPI = 1.0`
- P2：流水线，`f = 4 GHz`，理想 `CPI = 1.0`
- P2 有 load-use hazard，每个 hazard 多 1 个 stall cycle
- load 指令占 40%
- 其中 50% 会被下一条立刻使用

所以 P2 额外 stall 比例：

```text
40% * 50% = 20%
```

也就是 average CPI 从 `1.0` 变成：

```text
1.0 + 0.2 = 1.2
```

计算结果：

```text
P1: 1e9 * 1.0 * 0.4 ns = 0.4 s
P2: 1e9 * 1.2 * 0.25 ns = 0.3 s
```

易错点：

- frequency 越高，clock period 越短。
- stall cycle 会增加 CPI。
- pipeline 的理想 CPI 是 1，但现实 CPI 可能因为 hazard 大于 1。
- 不要忘记把 GHz 转成 ns：`2.5 GHz -> 0.4 ns`，`4 GHz -> 0.25 ns`。

---

## 5. 按知识模块复习

### A. 信息表示与浮点数

对应 slides：[L02. Info Representation_26.pdf](<slides/L02. Info Representation_26.pdf>)

要掌握：

- unsigned、two's complement、sign-magnitude 的区别
- 浮点舍入模式
- NaN、overflow、underflow、inexact
- fCSR flags：`NV`, `DZ`, `OF`, `UF`, `NX`

重点提醒：

- 同一串 bits 按不同格式解释，值不一样。
- ties-to-even 和 towards-zero 是常见选择题陷阱。
- `NX` 不只是普通舍入，异常也可能让它置 1。

### B. C 语言与内存

对应 slides：[L03. C Language_26.pdf](<slides/L03. C Language_26.pdf>)、[L04. C memory management_26.pdf](<slides/L04. C memory management_26.pdf>)

要掌握：

- `malloc` / `calloc` / `free`
- pointer 本身和它指向的对象的位置不同
- struct field offset
- macro 在预处理阶段展开

重点提醒：

- `free` 必须传原始分配地址。
- `p` 在 stack，`*p` 可能在 heap。
- 宏不是函数，运行时没有宏对象。

### C. RISC-V 指令与调用约定

对应 slides：[L05. RISC-V-1_26.pdf](<slides/L05. RISC-V-1_26.pdf>)、[L06. RISC-V-2_26.pdf](<slides/L06. RISC-V-2_26.pdf>)、[L07. RISC-V 3_26.pdf](<slides/L07. RISC-V 3_26.pdf>)

要掌握：

- `a0`-`a7` 参数和返回值
- `ra` 返回地址
- `s` registers callee-saved
- `a` / `t` registers caller-saved
- stack frame 和 16-byte alignment
- `lw`, `sw`, `addi`, `sub`, `bge`, `call`, `ret`
- `jal` / `jalr` 区别

重点提醒：

- `jalr` 是 I-type。
- 函数调用前后要想清楚哪些寄存器会被覆盖。
- struct offset 要按字段大小算。

### D. 编译、链接、加载

对应 slides：[L08. CALL_26.pdf](<slides/L08. CALL_26.pdf>)

要掌握：

- preprocessing
- compilation
- assembly
- static linking
- dynamic linking / loading
- relocation information
- TEXT / static data / heap / stack

重点提醒：

- 静态函数地址通常链接后确定。
- 动态库函数地址要加载/动态链接后确定。
- `.o` 文件里会有 unresolved external reference 的 relocation 信息。

### E. Datapath 和控制信号

对应 slides：[L11. Datapath_26.pdf](<slides/L11. Datapath_26.pdf>)、[L12. Datapath & Controller 26.pdf](<slides/L12. Datapath & Controller 26.pdf>)

要掌握：

- ALU 输入选择
- writeback source
- immediate generator
- register file write enable
- data memory read/write enable
- `auipc`, `jal`, `jalr` 的 datapath 行为

重点提醒：

- `auipc = PC + U-type imm`。
- `jal` / `jalr` 要写回 `PC + 4`。
- 控制信号要从“这条指令实际用哪些硬件部件”反推。

### F. Pipeline 和 Hazard

对应 slides：[L13. Pipeline_26.pdf](<slides/L13. Pipeline_26.pdf>)、[L14. Pipeline II_26.pdf](<slides/L14. Pipeline II_26.pdf>)

要掌握：

- 5-stage pipeline 基本思想
- RAW data hazard
- forwarding
- load-use hazard
- stall cycle
- pipeline 提高 throughput，不一定降低单条指令 latency

重点提醒：

- `lw` 后面紧跟使用结果，通常需要 stall。
- forwarding 不能解决所有 hazard。
- pipeline 性能题通常要把 stall 计入 CPI。

### G. 数字电路与 FSM

对应 slides：[L09. Digital circuits and systems 1_26.pdf](<slides/L09. Digital circuits and systems 1_26.pdf>)、[L10. Digital circuits and systems 2_26.pdf](<slides/L10. Digital circuits and systems 2_26.pdf>)

要掌握：

- NAND / AND / OR / NOT 符号
- truth table
- boolean simplification
- combinational logic vs sequential logic
- register sampling
- Moore vs Mealy
- critical path timing

重点提醒：

- 组合电路没有记忆，时序电路有状态。
- register output 在 clock edge 后更新。
- timing analysis 一定包括 clk-to-q 和 setup time。

---

## 6. 最容易混的点

1. `jal` 和 `jalr`
   - `jal` 是 J-type。
   - `jalr` 是 I-type。

2. pipeline 的作用
   - 提高吞吐率。
   - 不一定减少单条指令 latency。

3. pointer 的位置
   - 指针变量可能在 stack。
   - 指针指向的对象可能在 heap。

4. macro 的位置
   - 宏在预处理阶段展开。
   - 运行时内存里没有宏。

5. forwarding 和 stall
   - ALU result 通常可以 forwarding。
   - load-use 往往还要 stall。

6. critical path
   - 不是只看组合逻辑。
   - 要加上 clk-to-q 和 setup time。

7. `auipc`
   - 不是单纯加载 immediate。
   - 是 `PC + immediate`。

---

## 7. 复习优先级

最高优先级：

- Q4：calling convention + RISC-V assembly + pipeline hazards
- Q7：digital circuits + timing analysis
- Q6：datapath control signals

第二优先级：

- Q5：CALL、链接、加载、内存区域
- Q3：floating-point exception flags
- Q8：CPU performance formula

基础但不能丢：

- Q2 的选择判断题
- ISA / OS 区分
- integer representation
- `malloc/free`
- `jal/jalr`

你可以这样记：

**这张卷子主线是“C 程序怎么变成 RISC-V 指令，指令怎么在 datapath/pipeline 上跑，最后性能和电路时序怎么算”。**
