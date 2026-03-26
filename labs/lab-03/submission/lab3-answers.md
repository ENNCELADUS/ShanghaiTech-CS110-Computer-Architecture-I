# Lab 3 Answers

## Exercise 1

### 1. What do `.data`, `.word`, and `.text` mean?

- `.data` 表示数据段的开始，用来存放全局和静态数据。
- `.word` 用来分配一个 32 位字，并且可以在分配时直接初始化。
- `.text` 表示代码段的开始，用来存放可执行指令。

从内存布局来看，`.text` 对应程序指令，`.data` 对应已经初始化的静态或全局数据。

### 2. What basic instructions are the pseudo instructions converted to?

- `mv rd, rs`：即 Move，意为将寄存器 `rs` 中的值复制到寄存器 `rd`。它在底层会被展开为 `addi rd, rs, 0`，相当于把 `rs` 的值加上 0 并存入 `rd`，从而实现值的拷贝。
- `j label`：即 Jump，意为无条件跳转到给定的 `label`（标签地址）。它在底层会被展开为 `jal x0, label`（Jump and Link），通过跳转并将返回地址保存到硬连线为 0 的寄存器 `x0` 中（即直接丢弃返回地址），实现纯粹的无条件跳转。
- `la rd, symbol`：即 Load Address，意为将某个符号（如数组或变量名称）在内存中的实际物理地址加载到寄存器 `rd` 中。它通常会被展开为 `auipc` 加 `addi` 的组合指令：因为一条指令无法装下完整的 32 位地址，所以先用 `auipc` 将相对于当前 PC (程序计数器) 的高 20 位地址存入 `rd`，再用 `addi` 加上低 12 位的偏移量，从而拼出完整的内存地址。

### 3. What number did the program output? What does it represent?

程序输出的是 `34`。

如果按从 0 开始编号，它表示第 9 个斐波那契数：

```text
F(0)=0, F(1)=1, ..., F(9)=34
```

程序先读入 `n = 9`，然后执行 9 次斐波那契更新循环。

### 4. At what address is `n` stored in memory?

在 Venus 的默认内存布局中，`n` 存放在地址 `0x10000000`。

它是这个程序 `.data` 段中的第一个字。

### 5. How do you make it compute the 13th Fibonacci number without editing the file?

在模拟器中，当 `lw t3, 0(t3)` 执行完之后，把循环计数寄存器的值从 `9` 改成 `13`。

- 需要修改的寄存器：`t3`
- 修改后的值：`13`
- 结果：程序会输出 `233`，也就是 `F(13)`

## Exercise 2.1

### The register representing `k`

- `t0` is the loop variable `k`

### The registers acting as pointers to `source` and `dest`

- `t1` holds the base address of `source`
- `t2` holds the base address of `dest`
- `t4` and `t6` are temporary element addresses for `source[k]` and `dest[k]`

### The assembly code for the loop

The loop is the block from `loop:` to `jal x0, loop`:

```text
loop:
    slli t3, t0, 2
    add t4, t1, t3
    lw t5, 0(t4)
    beq t5, x0, exit
    add t6, t2, t3
    ...
    addi t0, t0, 1
    jal x0, loop
```

### How the pointers are manipulated

The code does not increment the base pointers directly. Instead, it computes an offset from the index:

- `slli t3, t0, 2` computes `k * 4`
- `add t4, t1, t3` computes `&source[k]`
- `add t6, t2, t3` computes `&dest[k]`

Because each array element is one 32-bit word, the byte offset is `4 * k`.

## Exercise 2.2

For the modified version:

- even `i`: store `2 * source[i]`
- odd `i`: store `i`

Expected `dest` output:

```text
6 1 8 3 10 5
```

## Exercise 3

`seriesOp` computes:

```text
n - (n - 1) + (n - 2) - ... + 1
```

For the required inputs:

- `6 -> 3`
- `3 -> 2`
- `5 -> 3`
- `12 -> 6`
