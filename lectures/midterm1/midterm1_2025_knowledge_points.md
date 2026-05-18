# Midterm 1 两张试卷考点总结（按 Lecture 顺序）

这份笔记把两张试卷：

- `exam_midterm1.pdf`（2024）
- `midterm1_2025_solution.pdf`（2025）

里出现过的考点，按 lecture 顺序重新整理。  
目标不是按题号背答案，而是回答一个更重要的问题：

**从 `L01` 到 `L14`，每一讲在 midterm 1 里到底会怎么考。**

默认记号：

- `2024 Qx` 表示 `exam_midterm1.pdf` 对应题号
- `2025 Qx` 表示 `midterm1_2025_solution.pdf` 对应题号

---

## L01 Intro

### 这讲在两张卷子里考了什么
- memory hierarchy 的基本方向
- Amdahl’s Law / Make Common Case Faster
- 并行不等于任何程序都更快
- 异构和体系结构的大图景

### 重点考点

#### 1. Memory hierarchy 的方向要分清
- 核心结论：
  越靠近 CPU 的层通常越快、越小、越贵。
  越远离 CPU 的层通常越慢、越大、越便宜。
- 典型考法：
  `2024 Q2(a)`：cache 不会因为“离 CPU 更近”就比 main memory 容量更大。
- 易错点：
  近不等于大。
  cache 的优势是速度，不是容量。

#### 2. Amdahl’s Law 要会反推“最少可并行比例”
- 核心结论：
  只加速一部分，整体收益受限。
- 典型考法：
  `2024 Q2(b)`：要做到 `5x` speedup，理论上至少要有 `80%` 可并行。
- 易错点：
  不是“想提 5 倍，就把 20% 优化 5 倍”。
  要用整体加速公式反推。

#### 3. 多核 / 高频不是绝对优势
- 核心结论：
  `更多核心` 和 `更高频率` 都不是对所有程序无条件更快。
- 典型考法：
  `2024 Q2(g)`：`256-core @ 1GHz` 不一定比 `1-core @ 1.2GHz` 快。
- 易错点：
  忽略串行部分、线程开销、并行性不足。

### 对应 source
- `L01. Intro_26.pdf`：`Memory Hierarchy`、`Amdahl’s Law`、`parallelism` 相关页
- `L1.md` 第 51-67 行、第 81-87 行

---

## L02 Info Representation

### 这讲在两张卷子里考了什么
- unsigned / sign-magnitude / two’s complement
- overflow / underflow
- bitwise arithmetic and logic
- FP32 / BF16 / NaN / denormal / rounding

### 重点考点

#### 1. 同一串 bit 可以有不同解释
- 核心结论：
  相同比特串，按 unsigned、sign-magnitude、two’s complement、floating point 去解释，答案会完全不同。
- 典型考法：
  `2024 Q3(a)`：同一 16-bit 分别按 unsigned、sign-magnitude、2’s complement、BF16 解读。
- 易错点：
  不要先入为主地把一串 bits 只看成“普通整数”。

#### 2. Two’s complement 的范围不对称
- 核心结论：
  `n` 位补码范围是
  `-2^(n-1)` 到 `2^(n-1)-1`
- 典型考法：
  `2025 Q3(d)`：最小负数的绝对值不可表示。
- 易错点：
  “可表示的数，其绝对值也一定可表示”是错的。

#### 3. unsigned 运算不要混成 signed 直觉
- 核心结论：
  unsigned subtraction 不是看“结果是不是负数”，而是看模 `2^n` 下的结果。
- 典型考法：
  `2024 Q2(f)`：`(00001011)_2 - (01111111)_2` 不该简单说成 underflow。
- 易错点：
  把 signed 的“负”概念硬套到 unsigned。

#### 4. 十六进制常量的按位运算和算术要会
- 核心结论：
  `+`、`&`、`^` 操作的是 bit pattern。
- 典型考法：
  `2024 Q3(b)`：`0x00000011 + 0xFFFFFFF1`、`&`、`^` 的打印结果。
- 易错点：
  先转十进制再做，容易乱；最好先按二进制位理解。

#### 5. FP32 / BF16 的字段规则要会拆
- 核心结论：
  浮点数至少要会拆：
  sign、exponent、mantissa。
- 典型考法：
  `2024 Q3(a)(iv)`：16 bits 按 BF16 解读
  `2025 Q3(a)(b)(c)`：BF16 解码、加法、最小正数
- 易错点：
  `NaN`、`Inf`、denormal 的判别条件容易混。
  denormal 没有 hidden leading `1`。

#### 6. rounding 默认是 round-to-nearest-ties-to-even
- 典型考法：
  `2025 Q3(b)`：BF16 中 `6.0 + 1024.0` 最后为什么是 `1032`，不是 `1030`

### 对应 source
- `L02. Info Representation_26.pdf` p.19-p.36
- `L2.md` 第 63-98 行、第 149-223 行

---

## L03 C Language

### 这讲在两张卷子里考了什么
- `sizeof`
- 32-bit machine 上 pointer 大小
- 宏、预处理、括号和副作用
- 三目运算符
- `argc/argv`
- 未初始化变量 / undefined behavior

### 重点考点

#### 1. `sizeof` 是机器相关的
- 核心结论：
  在 32-bit machine 上，pointer 通常是 4 bytes。
- 典型考法：
  `2024 Q4(a)`：`sizeof(void *)`
  `2025 Q4(e)`：`sizeof(type)` 宏打印
- 易错点：
  别把 64-bit 机器的经验直接带到 32-bit 题里。

#### 2. 宏是文本替换，不是函数
- 核心结论：
  宏最容易出两类错：
  运算优先级
  重复求值副作用
- 典型考法：
  `2025 Q4(b)`：`MUL(a, b)` 不加括号
  `2025 Q4(c)(d)`：`MIN(add_two(&a), b)` 导致 `add_two` 可能执行两次
- 易错点：
  看起来像函数，不代表它只求值一次。

#### 3. 三目运算符要会直接翻逻辑
- 典型考法：
  `2025 Q4(c)`：用 `?:` 写 `MIN`

#### 4. `argc/argv` 的含义要清楚
- 核心结论：
  `argc` 包括程序名本身。
  `argv[0]` 是程序路径或程序名。
- 典型考法：
  `2024 Q4(d)`：执行 `./main.out Make CS110 great again!`
- 易错点：
  经常漏掉 `argv[0]`。

#### 5. 未初始化变量 / 字段是 bug
- 典型考法：
  `2024 Q4(c)`：`file1.others` 未初始化就访问
- 易错点：
  C 不会自动把局部变量置零。

### 对应 source
- `L03. C Language_26.pdf` p.15, p.31-p.39
- `L3.md` 第 58-63 行、第 79-112 行

---

## L04 C Memory Management

### 这讲在两张卷子里考了什么
- pass-by-value
- 指针参数 / pointer to pointer
- stack / heap / static data / code
- `malloc`
- struct 和指针字段写入

### 重点考点

#### 1. C 永远是 pass-by-value
- 核心结论：
  传指针，只是传“地址这个值”的副本。
- 典型考法：
  `2025 Q2(g)`：`p = p + 1` 不能改调用者指针
  `2025 Q4(a)`：要改原变量必须传地址
- 易错点：
  “传指针”不等于“按引用传递”。

#### 2. 地址空间四块要分清
- 核心结论：
  stack / heap / static data / code 各自放什么。
- 典型考法：
  `2025 Q2(d)`：heap、stack frame、memory leak
- 易错点：
  heap 不是 function call frame。
  未初始化 global 不在 code segment。

#### 3. `malloc` 是 heap，递归里要特别注意返回值和结构写入
- 典型考法：
  `2024 Q6`：递归 `foo` 里 `malloc(sizeof(struct node))`
- 易错点：
  `char` 字段写入要用 `sb`
  pointer 字段写入要用 `sw`

### 对应 source
- `L04. C memory management_26.pdf` p.6, p.18-p.19, p.39-p.47
- `L4.md` 第 32-44 行、第 123-156 行

---

## L05 RISC-V-1

### 这讲在两张卷子里考了什么
- `lw/lh/lb/lbu/sw/sb`
- alignment
- `slt/sltu`
- struct field offset + base/offset addressing
- load-store architecture

### 重点考点

#### 1. load/store 宽度一定要分清
- 核心结论：
  `lw` 读 32 bits / 4 bytes  
  `lh` 读 16 bits / 2 bytes  
  `lb` 读 8 bits / 1 byte
- 典型考法：
  `2024 Q2(d)`：`lw` 和 `lh` 分别加载多少 bits / bytes
  `2025 Q2(b)(c)`：byte load / byte store / alignment
- 易错点：
  把 bits 和 bytes 混掉。

#### 2. `sltu` 按 unsigned 比较
- 典型考法：
  `2024 Q2(h)`：`li t0,-5; li t1,5; sltu x5,t0,t1`
- 易错点：
  `0xFFFFFFFB` 作为 unsigned 其实很大，所以结果不是 `1`。

#### 3. 数组 / struct / linked list 的地址计算
- 核心结论：
  地址 = base + offset
- 典型考法：
  `2024 Q5(a)`：双向链表节点字段偏移
  `2025 Q9(a)`：1D convolution
- 易错点：
  RISC-V 不能 memory-to-memory 直接算。
  先 `lw` 到寄存器，再运算，再 `sw`。

#### 4. load-store architecture 是所有汇编大题的基础
- 典型考法：
  `2024 Q5(a)`
  `2025 Q9(a)`

### 对应 source
- `L05. RISC-V-1_26.pdf` p.26, p.33, p.36, p.38-p.40
- `L5.md` 第 95-177 行

---

## L06 RISC-V-2

### 这讲在两张卷子里考了什么
- `beq` / branch 控制流
- `jal` / `jalr` / `j` / `jr` / `ret`
- calling convention
- stack frame
- recursive function / nested call

### 重点考点

#### 1. `beq` 的语义要非常熟
- 核心结论：
  相等则跳 label，不等则继续下一条。
- 典型考法：
  `2025 Q2(e)(i)`
  `2025 Q9(a)(b)`
  `2024 Q5(b)` 里 branch 到 `main`

#### 2. `jal`、`jalr`、`j`、`jr` 谁改 `ra`
- 核心结论：
  `jal` 改 `ra`
  `jalr rd,...` 可改 `ra`
  `j = jal x0,...` 不改 `ra`
  `jr = jalr x0,...` 不改 `ra`
- 典型考法：
  `2025 Q2(f)(i)`

#### 3. calling convention 是递归题核心
- 核心结论：
  `a0-a7`：参数
  `a0-a1`：返回值
  `ra`：返回地址
  `s*`：callee-saved
- 典型考法：
  `2024 Q6`
  `2025 Q8`
- 易错点：
  nested call 忘了保存 `ra`
  用了 `s0/s1` 却不保存恢复

#### 4. stack frame 的最小空间要会算
- 典型考法：
  `2024 Q6`
  `2025 Q8`
- 易错点：
  题目说 ignore alignment 时，不要多存没必要的空间。

### 对应 source
- `L06. RISC-V-2_26.pdf` p.4-p.5, p.15-p.16, p.20-p.22, p.25-p.38
- `L6.md` 第 25-30 行、第 74-163 行

---

## L07 RISC-V 3

### 这讲在两张卷子里考了什么
- instruction encoding / decoding
- `opcode/funct3/funct7`
- branch immediate / PC-relative
- `li` 展开
- `jal` 编码

### 重点考点

#### 1. 编码题统一套路
- 核心结论：
  先认格式，再拆字段。
- 典型考法：
  `2024 Q5(b)(c)`
  `2025 Q9(b)`

#### 2. branch offset 是 PC-relative
- 典型考法：
  `2024 Q2(c)`：`bge` offset 在 assembler 计算
  `2024 Q5(b)`：把 `beq a0, zero, main` 编成机器码
  `2025 Q9(b)`：把机器码反解成 `beq x6, x14, 48`

#### 3. `li` 往往不是一条真指令
- 典型考法：
  `2024 Q5(c)`：`li a0, 2048`

#### 4. compressed instruction / RVC
- 备注：
  这在 2024 题里出现了，但属于 exam-specific 扩展。
  复习时重点还是普通 32-bit 编码逻辑。

### 对应 source
- `L07. RISC-V 3_26.pdf` 编码相关页
- `L7.md` 第 25-152 行

---

## L08 CALL

### 这讲在两张卷子里考了什么
- compiler / assembler / linker / loader
- object file 格式
- symbol table / relocation
- static vs dynamic linking
- two-pass assembler

### 重点考点

#### 1. 哪一步决定什么
- 典型考法：
  `2024 Q2(c)`：branch offset 由 assembler 算
  `2025 Q5(b)`：哪条语句到 linking 才能完全定 machine code bits

#### 2. object file 里不只有 text
- 典型考法：
  `2025 Q5(a)`：symbol table、debug info、argv 在 stack 不是 `.data`

#### 3. static 和 dynamic linking 的取舍
- 典型考法：
  `2025 Q2(h)`
  `2025 Q5(a)(c)`

#### 4. dynamic linking 是运行期复杂度
- 典型考法：
  `2025 Q5(c)`：PLT / GOT / dynamic linker / loader

### 对应 source
- `L08. CALL_26.pdf` p.10, p.21-p.23, p.28-p.39
- `L8.md` 第 67-121 行

---

## L09 Digital Circuits and Systems 1

### 这讲在两张卷子里考了什么
- logic gates
- Boolean algebra
- NOR
- truth table
- sum of minterms
- 从真值表到最少门实现

### 重点考点

#### 1. Boolean algebra 定律要会用，不只是会背
- 典型考法：
  `2024 Q7(a)`
  `2025 Q6(b)`

#### 2. NOR 的定义
- 典型考法：
  `2025 Q6(a)`

#### 3. 从 truth table 到逻辑表达式
- 典型考法：
  `2024 Q7(b)(c)(d)`
  `2025 Q6(c)`

#### 4. sum of minterms 是标准套路
- 核心结论：
  先挑出输出为 1 的行，再写 minterm，再化简。

### 对应 source
- `L09. Digital circuits and systems 1_26.pdf` p.19-p.29
- `L9.md` 第 102-149 行

---

## L10 Digital Circuits and Systems 2

### 这讲在两张卷子里考了什么
- DFF
- setup time / hold time
- `tclk-to-Q`
- critical path
- max frequency

### 重点考点

#### 1. 最大频率由 critical path 决定
- 核心结论：
  不是看某个门最快，而是看最慢路径。
- 典型考法：
  `2024 Q8(c)`：LFSR 最大频率

#### 2. 公式要会直接套
- 核心结论：
  \[
  t_{clk\to Q} + t_{comb} \le \text{min clock period} - \text{setup time}
  \]
- 易错点：
  别忘了把 `setup time` 和 `clk-to-Q` 都算进 critical path。

### 对应 source
- `L10. Digital circuits and systems 2_26.pdf` p.29-p.34
- `L10.md` 第 147-168 行

---

## L11 Datapath

### 这讲在两张卷子里考了什么
- ALU 支持哪些操作
- ALU 不是一个块，而是多个候选功能块 + MUX
- register file / MUX / compare / shifter
- FSM warm-up

### 重点考点

#### 1. ALU 的本质是“并行候选结果 + selector”
- 典型考法：
  `2024 Q9`：给 ALU 图，让你填 selector

#### 2. compare / shift / add / sub 都在 ALU 范围内
- 典型考法：
  `2024 Q9`：`addi`、`sub`、`sra`、`sltu`

#### 3. FSM 的标准步骤
- 典型考法：
  `2024 Q8(a)(b)`：LFSR 的 truth table 和 state transition diagram

### 对应 source
- `L11. Datapath_26.pdf` p.3, p.6-p.17
- `L11.md` 第 19-73 行

---

## L12 Datapath & Controller

### 这讲在两张卷子里考了什么
- controller 发 control signals
- datapath 上不同指令走不同路径
- ALU / memory / write-back / PC update 的控制
- bus-based datapath 是 exam extension，但思想仍来自 datapath/controller

### 重点考点

#### 1. datapath 是路网，controller 是红绿灯
- 典型考法：
  `2024 Q9`
  `2025 Q7`

#### 2. `lw/sw/beq` 各走什么路径要清楚
- 典型考法：
  `2025 Q7(b)(c)`：多周期 bus-based datapath timing / control

#### 3. register write enable、memory read/write enable 这类信号要会看
- 典型考法：
  `2025 Q7`

### 对应 source
- `L12. Datapath & Controller 26.pdf` 对应 control/datatpath pages
- `L12.md` 第 19-107 行

---

## L13 Pipeline

### 这讲在两张卷子里考了什么
- hazard 分类
- structural hazard
- “不是所有实现都能直接 pipeline”

### 重点考点

#### 1. Structural hazard 是资源不够导致的冲突
- 典型考法：
  `2025 Q7(d)`：为什么不能直接把这个 bus-based datapath pipeline 化
- 核心结论：
  不是“已经分阶段”就等于 pipeline 可行。
  如果多个阶段要同时争同一条 bus/同一个资源，就会 structural hazard。

### 对应 source
- `L13. Pipeline_26.pdf`：`hazard`、`structural hazards` 相关页
- 题目官方解答也直接点名 `structural hazard`

---

## L14 Pipeline II

### 这讲在两张卷子里考了什么
- 这两张 midterm 里几乎没有直接单独考 `L14` 的后半部分内容。
- 但如果从知识连续性看，它和 `L13` 一起补全了：
  control hazard
  更完整的 pipeline hazard 处理

### 复习建议
- midterm 1 阶段，这讲一般不是主力大题来源。
- 但如果老师把 pipeline hazard 当综合概念来问，`L13/L14` 要一起看。

### 对应 source
- `L14. Pipeline II_26.pdf`：hazard 分类与 control hazard 相关页

---

## 两张试卷合并后，最常反复考的 8 个大主题

### 1. 信息表示
- unsigned / sign-magnitude / two’s complement
- BF16 / FP32 / NaN / denormal / rounding

### 2. C 与内存
- `sizeof`
- pointer / pass-by-value
- struct layout
- stack / heap / malloc

### 3. RISC-V 基础语义
- `lw/lh/lb/sw/sb`
- `sltu`
- `beq/j/jal/jalr`

### 4. RISC-V 编码
- `opcode/funct3/funct7`
- branch offset
- pseudo-instructions

### 5. Calling convention
- `a0-a7`
- `ra`
- `s*`
- stack frame
- recursion

### 6. CALL 全流程
- compiler / assembler / linker / loader
- symbol table / relocation
- static vs dynamic linking

### 7. Logic / SDS
- Boolean algebra
- truth table
- minterm
- FSM
- setup time / critical path

### 8. Datapath / Pipeline
- ALU + MUX
- controller signals
- structural hazard

---

## 最后怎么用这份笔记复习

### 第一轮
- 按 `L01 -> L14` 顺序快速扫一遍
- 只看每讲的“这讲在两张卷子里考了什么”

### 第二轮
- 重点重刷这几讲：
  `L02`
  `L05`
  `L06`
  `L07`
  `L08`
  `L09`
  `L10`
  `L11/L12`

### 第三轮
- 回到两张卷子，按 lecture 去反查题：
  例如看到 calling convention 题，就立刻想到 `L06`
  看到 object file / linker 题，就立刻想到 `L08`
  看到 BF16 / two’s complement，就立刻想到 `L02`

你可以这样记：

- `L01` 讲“为什么体系结构重要”
- `L02` 讲“bit 怎么变成数”
- `L03-L04` 讲“C 和内存怎么联系起来”
- `L05-L07` 讲“RISC-V 怎么写、怎么算、怎么编码”
- `L08` 讲“程序怎么变成能运行的文件”
- `L09-L10` 讲“逻辑电路和时序怎么分析”
- `L11-L12` 讲“CPU datapath/controller 怎么搭”
- `L13-L14` 讲“为什么 pipeline 会冲突、怎么处理”
