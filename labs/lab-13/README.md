# Lab 13

- Topic: Data-Level Parallelism and SIMD
- Source page: <https://faculty.sist.shanghaitech.edu.cn/liust/courses/labs/lab13.html>

## Goals

- 在 `part1.c` 中实现 branchless SIMD clipping，也就是用 SIMD min/max 完成信号裁剪。
- 在 `part2_3.c` 中实现 fully unrolled 4x4 SIMD MIMO projection。
- 对比 `naive_mimo()` 在 `-O0` 和 `-O3` 下生成的 assembly output，观察 compiler auto-vectorization。

## Implementation Notes

`part1.c` 里的 `simd_clip_signal()` 每次用 `_mm_loadu_ps` 读入 4 个 `float`，再用 `_mm_min_ps` 和 `_mm_max_ps` 把数值限制在 `[-5.0, 5.0]` 范围内，最后用 `_mm_storeu_ps` 写回。主循环只处理完整的 4-float vector chunk；剩下的 `len % 4` 个 tail/fringe elements 用 scalar code 处理。

`part2_3.c` 里的 `loop_unroll_simd_mimo()` 先把 4x4 matrix 的四行加载成四个 SSE vector。对每个 timestamp，它把 4 个 input signal scalar 分别 broadcast 到 4 lanes，与对应 matrix row 相乘，再把四个 contribution vector 相加，得到一个 4-float output vector。

## Checkoff Questions

### Part 1

1. `simd_clip_signal()` 通过 `i + 4 <= len` 这个循环条件保证 vector load/store 不越界。只要进入 SIMD loop，`_mm_loadu_ps(&a[i])` 和 `_mm_storeu_ps(&c[i])` 都一定访问 4 个合法的 `float`。SIMD loop 结束后，代码再用 scalar loop 处理 `i` 到 `len - 1` 的剩余元素。如果对最后 1-3 个元素强行做 128-bit load/store，就会访问 array end 后面的内存；read 可能触发 segfault，write 可能覆盖相邻数据，造成 memory corruption。

2. 去掉 `if` branch 可以避免数据相关的 control-flow decision。随机信号值会让 branch predictor 很难稳定预测，misprediction 会导致 pipeline flush，已经进入流水线的 independent instructions 也会被丢弃。用 SIMD min/max 后，代码变成 straight-line data path，CPU 可以更连续地 issue vector instructions，从而保持更好的 ILP, Instruction-Level Parallelism。

### Part 2

1. 这个 projection 正好是 4x4，而 SSE vector 正好能容纳 4 个 single-precision floats。每一行 matrix 可以放进一个 4-lane vector，每个 signal scalar 可以 broadcast 到 4 lanes。一个 broadcast scalar 乘以一行 matrix，就一次性得到这个 input component 对 4 个 output columns 的贡献。四个 contribution vectors 相加后，就是当前 timestamp 的完整 4-element output vector。

2. 每个 timestamp 的核心计算用了 4 次 `_mm_mul_ps` 和 3 次 `_mm_add_ps`。4 次 multiply 分别计算四个 input component 的 row contribution；3 次 add 把四个 contribution vectors reduce 成一个 output vector。

### Part 3

1. 在 x86_64 `-O0` assembly 中，`naive_mimo` 仍然表现为普通 nested loops，并使用 scalar floating-point instructions，例如 `mulss` 和 `addss`。在 x86_64 `-O3` assembly 中，clang 会把 `naive_mimo` inline 到 `main`，但对应的 debug labels 和代码区域中能看到 packed SIMD instructions，例如 `mulps`、`addps` 和大量 `xmm` registers。这说明优化后的 loop structure 已经变成 vectorized code。

2. 是的。虽然源码里的 `naive_mimo()` 只是普通 C nested loops，没有手写 intrinsics，但 `-O3` assembly 显示 compiler 做了 auto-vectorization，生成了 packed SIMD instructions。本地机器是 ARM64，所以本地 `-O3` 可执行文件对应的优化证据是 NEON `fmla.4s`，不是 x86 的 `addps`/`mulps`。

## Verification

Commands run from `labs/lab-13/`:

```sh
make test1
make test2
make test_scalar
objdump -d part2_3 > part2_3_O0.s
objdump -d part2_3_opt > part2_3_O3.s
cc -target x86_64-apple-macos11 -g -Wall -Wextra -Wpedantic -Werror -std=gnu11 -O0 -S -masm=intel -o part1_x86_O0.s part1.c
cc -target x86_64-apple-macos11 -g -Wall -Wextra -Wpedantic -Werror -std=gnu11 -O0 -S -masm=intel -o part2_3_x86_O0.s part2_3.c
cc -target x86_64-apple-macos11 -g -Wall -Wextra -Wpedantic -Werror -std=gnu11 -O3 -S -masm=intel -o part2_3_x86_O3.s part2_3.c
```

Results:

- `make test1`: Part 1 所有 case 通过，包括 tail length 37 和 43。
- `make test2`: `-O0` 和 `-O3` build 的 correctness 都通过。
- `make test_scalar`: compatibility fallback 通过。
- x86_64 assembly generation for `part1.c` 显示 `simd_clip_signal()` 中有预期的 `minps` 和 `maxps` instructions。
- Local runtime 是 `arm64`，所以本地 executable tests 使用 scalar fallback。x86_64 assembly files 已生成并用于 inspection，但没有在本地执行 x86_64 binary。
