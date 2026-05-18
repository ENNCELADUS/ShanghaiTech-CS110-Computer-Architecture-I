# Lab 10 Answers

## Part 1: Cache Visualization Results

### Scenario 1: Execution Order

Cache parameters:

- Cache levels: 1
- Block size: 16 bytes
- Number of blocks: 16
- Associativity: 1
- Placement policy: direct mapping
- Block replacement policy: LRU

Program parameters and results:

| Run | Rows | Cols | Rep Count | Mode | Meaning | Hits | Misses | Hit Rate |
|---|---:|---:|---:|---:|---|---:|---:|---:|
| A | 16 | 16 | 1 | 0 | packed records, row-major traversal | 384 | 128 | 75.00% |
| B | 16 | 16 | 1 | 1 | packed records, column-major traversal | 256 | 256 | 50.00% |

Checkoff answers:

1. Run A has a higher hit rate than Run B. Both runs touch the same logical
   records, but row-major traversal follows the row-major memory layout, while
   column-major traversal jumps across rows.
2. In the column-major case, the stride between two consecutive inner-loop
   records is `16 cols * 8 bytes/record = 128 bytes`.
3. Row-major traversal is more suitable for the row-major data layout used in
   Part 2 because it accesses nearby addresses consecutively and uses spatial
   locality better.

### Scenario 2: Data Layout

Cache parameters:

- Cache levels: 1
- Block size: 16 bytes
- Number of blocks: 16
- Associativity: 1
- Placement policy: direct mapping
- Block replacement policy: LRU

Program parameters and results:

| Run | Rows | Cols | Rep Count | Mode | Meaning | Hits | Misses | Hit Rate |
|---|---:|---:|---:|---:|---|---:|---:|---:|
| A | 16 | 16 | 1 | 2 | padded records, row-major traversal | 0 | 768 | 0.00% |
| B | 16 | 16 | 1 | 3 | compact records, row-major traversal | 576 | 192 | 75.00% |

Checkoff answers:

1. Run B has a much higher hit rate. The padded layout performs worse because
   the hot fields are spread far apart inside each record, so each logical
   record wastes more cache blocks.
2. In the padded-record case, one logical record access can touch three
   different cache blocks: offsets `0`, `32`, and `64` are in separate
   16-byte blocks.
3. The compact layout is closer to what Part 2 wants because the hot fields are
   adjacent, so one cache block contains more useful data.

### Scenario 3: Associativity

Shared program parameters:

| Run | Rows | Cols | Rep Count | Mode |
|---|---:|---:|---:|---:|
| A | 16 | 16 | 1 | 1 |
| B | 16 | 16 | 1 | 1 |
| C | 16 | 16 | 1 | 1 |

Shared cache parameters:

- Cache levels: 1
- Block size: 16 bytes
- Number of blocks: 16
- Block replacement policy: LRU

Run-specific cache parameters and results:

| Run | Associativity | Placement Policy | Hits | Misses | Hit Rate |
|---|---:|---|---:|---:|---:|
| A | 1 | direct mapping | 256 | 256 | 50.00% |
| B | 2 | 2-way set associative | 256 | 256 | 50.00% |
| C | 16 | fully associative | 384 | 128 | 75.00% |

Checkoff answers:

1. Fully associative improves the hit rate from 50.00% to 75.00%. In this
   experiment, 2-way set associative gives the same hit rate as direct mapping.
2. Higher associativity reduces conflict misses caused by several memory blocks
   mapping to the same cache location. Fully associative removes this fixed
   location restriction completely.
3. Higher associativity helps less than changing the access order in Scenario 1
   because the column-major access pattern still has a large 128-byte stride.
   Associativity can reduce some conflicts, but row-major traversal fixes the
   spatial-locality problem directly.

## Part 2: QAM Optimization Checkoff

### What locality problems did you find in the baseline?

The baseline has two main locality problems.

First, `QAMRecord` is much larger than the hot data used during demodulation.
The useful fields are separated by large scratch arrays:

- `rx_i`
- `inv_gain`
- `rx_q`
- `row_bias`
- state bits stored through `channel_trace`, `eq_scratch`, and `pilot_history`

This wastes cache space because each record brings many cold bytes into cache.

Second, the baseline loads records in row-major order but demodulates them in
column-major order. Since the backing array is row-major, column-major traversal
jumps by one full row between consecutive inner-loop accesses. This creates a
large stride and poor spatial locality.

### What changes did you make in `apply_qam_fast.c`?

I changed `QAMRecord` to keep only the hot fields needed by demodulation:

- `rx_i`
- `rx_q`
- `inv_gain`
- `row_bias`
- `state`

I removed the large per-record scratch arrays from the fast version.

I also changed the demodulation pass from column-major traversal to row-major
traversal. The fast version now loads receiver records row-major and then
demodulates row-major, matching the row-major storage layout.

The public function signature of `run_qam_pipeline` was not changed.

### Why do your changes improve cache performance?

The compact record layout improves cache block utilization. More useful records
fit into each cache block, and the processor loads fewer cold bytes that are not
used by the demodulation calculation.

The row-major demodulation pass improves spatial locality. Consecutive loop
iterations access consecutive or nearby memory addresses, so data brought into
cache is reused before it is evicted.

Together, these changes reduce cache misses caused by:

- large padded records
- hot fields spread across cache blocks
- column-major traversal over row-major data

### Show that your output matches the baseline.

The fast version was checked against the baseline with the provided accuracy
test.

Result:

```text
./test_accuracy qam_base_out.bin qam_fast_out.bin
PASS
```

The tested input size was `1024 x 1024` with `rep_count = 12`, using the lab
Makefile's `check_test` target.
