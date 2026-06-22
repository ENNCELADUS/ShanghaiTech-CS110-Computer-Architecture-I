# Lab 14 Checkoff 答案

## 环境与验证

本地验证环境是 macOS，默认 `gcc` 实际是 Apple clang，所以 `Makefile`
加入了 Darwin 下链接 Homebrew `libomp` 的配置。验证时使用：

```bash
OMP_NUM_THREADS=4 ./hello
OMP_NUM_THREADS=4 ./matmul
OMP_NUM_THREADS=4 ./pi
OMP_NUM_THREADS=4 ./mergesort
```

所有程序均能通过 sanity check。

## Exercise 1 - OpenMP Hello World

`hello.c` 中使用 `#pragma omp parallel` 创建线程组，每个线程调用
`omp_get_thread_num()` 得到自己的 thread ID，并打印 `hello world`。

多次运行时，输出的 thread ID 顺序不一定是 `0, 1, 2, 3`。原因是多个线程并发执行，
由操作系统调度器和 OpenMP runtime 决定实际执行顺序；`printf` 之间没有同步约束，
所以打印顺序是不确定的。`thread_ID` 在 parallel block 内声明，因此是每个线程私有的
local variable，不会在线程之间共享。

## Exercise 2 - Matrix Multiplication

代码位置：`matmul.c`

我实现了两个手动划分方法，没有使用 `#pragma omp parallel for`：

- `matmul_omp_slices`：第 `tid` 个线程处理满足 `i = tid, tid + num_threads, ...`
  的行，也就是按照行号取模进行 slicing。
- `matmul_omp_chunks`：把所有行按线程数切成连续 chunk，每个线程处理一段连续的行。

两个版本都为每个线程准备了私有的 `row[MATRIX_SIZE]` 输出缓冲区，先在私有缓冲中累加
一整行，再复制到共享矩阵 `c`，避免多个线程在累加过程中频繁写共享输出。

两种 OpenMP 方法都明显快于 serial，并且 sanity check 的 max relative error 都是
`0.000000e+00`。在这台机器上 slicing 略快于 chunking，但差距不大；矩阵规模固定时，
主要瓶颈是内存访问和 cache 行为。chunking 的连续行划分通常更容易保持局部性，
但这里每行计算量很大，并且两个版本都对 `B` 做相同的跨行访问，所以实际差异较小。

OpenMP 在单个多核节点上不一定达到最优性能，原因包括：线程创建和同步有额外开销；
内存带宽、cache 容量和 cache coherence 可能成为瓶颈；线程数超过物理核心或超过内存系统承载能力后，
上下文切换和资源竞争会抵消并行收益；此外负载划分方式也会影响 cache locality 和 false sharing。

## Exercise 3 - Pi Calculation

代码位置：`pi.c`

`pi_omp_naive` 把每次循环的累加都放进 `critical section`，导致所有线程争用同一个锁，
并行循环几乎被串行化。

`pi_omp_opt` 的手动修复方式是：每个线程先累加到自己的 `local_sum`，循环结束后只进入一次
`critical section`，把局部结果加到全局 `sum`。这样 critical 次数从 `NUM_STEPS` 次减少到
线程数次。

`pi_omp_reduction` 使用 OpenMP 内置的 `reduction(+ : sum)`，由 OpenMP runtime 为每个线程维护
私有副本并在最后合并，代码更短，也避免了手写合并逻辑。

这次运行中 manual optimized 略快于 reduction，但二者非常接近；不同 runtime 和机器上结果可能互换。
随着线程数继续增加，收益会递减，原因是循环本身的总工作量固定，线程调度、合并 partial sum、
cache coherence 和内存带宽都会带来额外开销。当并行开销接近或超过新增线程带来的计算收益时，
性能就会 plateau，甚至变慢。

## Exercise 4 - Merge Sort Using OpenMP Tasks

代码位置：`mergesort.c`

`merge_sort_omp_tasks` 使用：

- `#pragma omp parallel` 创建线程组。
- `#pragma omp single nowait` 保证只有一个线程启动递归任务生成。

`merge_sort_omp_tasks_recursive` 使用：

- `CUT_OFF`：当子数组长度小于等于阈值时，直接调用 serial recursive merge sort。
- `#pragma omp task`：分别创建左半部分和右半部分的排序任务。
- `#pragma omp taskwait`：等待左右两半都排序完成，再执行 `merge`。

本地 4 线程运行结果：

| 方法 | 时间 | Sanity check |
| --- | ---: | --- |
| Serial | 1.77574s | PASS |
| Omp tasks | 0.61513s | PASS |

`taskwait` 很重要，因为 `merge` 的前提是左右两个子数组已经各自有序。如果省略 `taskwait`，
当前线程可能在子任务尚未完成时就开始 merge，导致输入区间还没排序好，最终数组可能不是升序，
甚至出现不稳定的随机错误。

`CUT_OFF` 的选择是在并行度和任务开销之间折中。阈值太小会创建大量很小的 task，调度开销大于实际排序收益；
阈值太大则并行任务太少，很多工作仍然串行执行。合适的阈值应让每个 task 有足够计算量，同时仍保留足够任务供多个线程并行执行。
