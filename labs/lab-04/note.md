# Lab 4 检查笔记

## Exercise 1

### 问答

1. `simple_fn`、`naive_mod` 和 `mul_arr` 中，被 Venus calling convention checker 报出的错误分别是什么原因？

- `simple_fn`：原来的代码里用了 `addi a0, t0, 2025`，但此时 `t0` 还没有被初始化，所以 Venus 会报 `unset register`。而且这条指令本身也是多余的，因为这个函数只需要返回 `2025`。
- `naive_mod`：这个函数修改了 `s0`，但是没有在进入函数时保存、退出函数时恢复。`s0` 属于 saved register，是 callee-saved，不能直接改了就返回。
- `mul_arr`：这个函数修改了 `s0` 和 `s1`，但一开始没有保存它们；另外它还调用了 `helper_fn`，所以凡是调用后还要继续使用的值，都必须按 calling convention 正确保存。

2. 在 RISC-V 中，函数调用是通过跳转并把返回地址写到 `ra` 里完成的。那么 calling convention 是否也适用于跳到 `naive_mod_loop` 或 `naive_mod_end` 这样的 label？

- 不适用。
- 因为 `naive_mod_loop` 和 `naive_mod_end` 都只是同一个函数内部的局部控制流标签，不是函数调用边界。
- Calling convention 约束的是函数和函数之间的调用关系，而不是一个函数内部普通的 `j`、`beq`、`blt` 之类跳转。

3. 为什么 `mul_arr` 的 prologue 里需要保存 `ra`，而其他函数不需要？

- 因为 `mul_arr` 不是 leaf function，它内部调用了 `helper_fn`。
- 一旦执行 `jal helper_fn`，`ra` 就会被新的返回地址覆盖。如果不提前保存，`mul_arr` 就丢掉了“该返回到谁”的信息。
- `simple_fn`、`naive_mod` 和 `helper_fn` 在这个文件里都是 leaf function，它们内部不再调用别的函数，所以不需要额外保存 `ra`。

4. 为什么 `helper_fn` 里的 calling convention 错误没有被 checker 报出来？

- 因为 Venus 的 calling convention checker 主要检查使用 `.globl` 导出的函数。
- `helper_fn` 没有写在 `.globl` 里，所以即使它真的违反了 calling convention，checker 也不会自动报出来。
- 但这不代表它可以不遵守 calling convention，代码还是应该修好。

### 修复内容

- `simple_fn`：删掉了对未初始化 `t0` 的错误使用。
- `naive_mod`：补上了 `s0` 的保存与恢复。
- `mul_arr`：补上了 `ra`、`s0`、`s1` 的保存与恢复，并且在调用 `helper_fn` 前后保存/恢复了 `t0`。
- `helper_fn`：补上了 `s0` 的保存与恢复。

### 给 TA 演示的命令

在仓库根目录运行：

```bash
java -jar venus-jvm-latest.jar -cc labs/lab-04/ex1.s
```

预期输出：

```text
Sanity checks passed! Make sure there are no calling convention violations.
Found 0 warnings!
```

## Exercise 2

### 检查时可以这样解释

- 这一题实现的是递归版 gcd，核心递推关系是：

```c
gcd(a, b) = (b == 0) ? a : gcd(b, a % b)
```

- 基本情况：如果 `b == 0`，就直接返回 `a`。
- 递归情况：先算出 `a % b`，然后递归调用 `greatest_common_divider(b, a % b)`。
- 因为这是递归调用，所以每次执行 `jal ra, greatest_common_divider` 时，`ra` 都会被覆盖，因此进入递归前必须先保存 `ra`，回来之后再恢复。
- 最终结果放在 `a0` 里返回，这符合 RISC-V 的返回值约定。

### 为什么它满足 calling convention

- 递归调用前保存了 `ra`，返回前恢复了 `ra`。
- `a0` 和 `a1` 作为参数寄存器被直接使用，这是合法的，因为参数寄存器本来就是 caller-saved。
- 返回值放在 `a0` 中，符合标准约定。

### 给 TA 演示的命令

在仓库根目录运行：

```bash
java -jar venus-jvm-latest.jar labs/lab-04/ex2.s
```

当前 `ex2.s` 里的输出是：

```text
greatest_common_divider(12, 3) = 3
```

说明：

- README 里的示例写的是 `greatest_common_divider(3, 12) = 3`。
- 但当前文件中的数据是 `n: .word 12 3`，所以现在打印出来的顺序是 `(12, 3)`。
- 两组输入的最大公约数都是 `3`，所以结果本身没有问题。
