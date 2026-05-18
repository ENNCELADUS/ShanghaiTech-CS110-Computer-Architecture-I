# Cache preparation program for the QAM locality lab.
#
# This program models the two locality problems you will optimize in Part 2:
#   mode 0: packed QAM records, row-major traversal      (good execution order)
#   mode 1: packed QAM records, column-major traversal   (poor execution order)
#   mode 2: padded QAM records, row-major traversal      (poor data layout)
#   mode 3: compact QAM records, row-major traversal     (good data layout)
#
# The byte counts in this file are teaching models, not an exact copy of the C
# structs in Part 2. What matters is the access pattern:
#   - modes 0 and 1 keep layout fixed and change traversal order
#   - modes 2 and 3 keep traversal fixed and change hot-field placement
#
# Suggested Part 1 usage in Venus:
#   Scenario A: compare mode 0 and mode 1 with the same rows/cols.
#   Scenario B: compare mode 2 and mode 3 with the same rows/cols.
#
# C-style pseudocode:
#   if (mode == 0) {
#       // packed records, row-major traversal
#       for (rep = 0; rep < rep_count; rep++) {
#           for (idx = 0; idx < rows * cols; idx++) {
#               touch(base + idx * 8 + 0);
#               touch(base + idx * 8 + 4);
#           }
#       }
#   } else if (mode == 1) {
#       // packed records, column-major traversal over row-major storage
#       for (rep = 0; rep < rep_count; rep++) {
#           for (c = 0; c < cols; c++) {
#               for (r = 0; r < rows; r++) {
#                   idx = r * cols + c;
#                   touch(base + idx * 8 + 0);
#                   touch(base + idx * 8 + 4);
#               }
#           }
#       }
#   } else if (mode == 2) {
#       // padded records, row-major traversal
#       for (rep = 0; rep < rep_count; rep++) {
#           for (idx = 0; idx < rows * cols; idx++) {
#               touch(base + idx * 80 + 0);
#               touch(base + idx * 80 + 32);
#               touch(base + idx * 80 + 64);
#           }
#       }
#   } else {
#       // compact records, row-major traversal
#       for (rep = 0; rep < rep_count; rep++) {
#           for (idx = 0; idx < rows * cols; idx++) {
#               touch(base + idx * 12 + 0);
#               touch(base + idx * 12 + 4);
#               touch(base + idx * 12 + 8);
#           }
#       }
#   }
#
# Program parameters in main:
#   a0 = number of rows
#   a1 = number of columns
#   a2 = repetition count
#   a3 = mode selector (0..3)
#
# The allocated backing store is larger than any of the suggested scenarios.

.text
main:
    li a0, 9
    li a1, 65536
    ecall
    mv a4, a0

##################################################################################################
# You MAY change only these parameter-setting instructions for experiments.
    li a0, 16      # rows
    li a1, 16      # cols
    li a2, 1       # rep count
    li a3, 1       # mode: 0 row-packed, 1 col-packed, 2 row-padded, 3 row-compact
# Leave the access-pattern code below unchanged so the scenarios stay comparable.
##################################################################################################

    jal accessQamPatterns

    li a0, 10
    ecall

# Register summary:
#   a0 = rows
#   a1 = cols
#   a2 = repetition count
#   a3 = mode
#   a4 = base address of allocated memory region

accessQamPatterns:
    li t0, 0
    beq a3, t0, mode_row_packed
    li t0, 1
    beq a3, t0, mode_col_packed
    li t0, 2
    beq a3, t0, mode_row_padded
    j mode_row_compact

# -----------------------------------------------------------------------------
# mode 0: packed records, row-major traversal
# each logical QAM record is 8 bytes: [I word][Q word]
mode_row_packed:
    mul t0, a0, a1          # total element count
row_packed_rep:
    mv s0, a4               # pointer
    mv s1, t0               # remaining elements
row_packed_loop:
    beq s1, zero, row_packed_done_rep
    lw t1, 0(s0)
    lw t2, 4(s0)
    addi s0, s0, 8
    addi s1, s1, -1
    j row_packed_loop
row_packed_done_rep:
    addi a2, a2, -1
    bgtz a2, row_packed_rep
    jr ra

# -----------------------------------------------------------------------------
# mode 1: packed records, column-major traversal
# backing layout is still row-major; stride between rows is cols * 8 bytes
mode_col_packed:
    slli t5, a1, 3          # row stride in bytes = cols * 8
col_packed_rep:
    mv s2, zero             # c = 0
    mv s3, a4               # base pointer of current column
col_packed_col_loop:
    bge s2, a1, col_packed_done_rep
    mv s0, s3               # pointer for current column
    mv s1, zero             # r = 0
col_packed_row_loop:
    bge s1, a0, col_packed_next_col
    lw t1, 0(s0)
    lw t2, 4(s0)
    add s0, s0, t5
    addi s1, s1, 1
    j col_packed_row_loop
col_packed_next_col:
    addi s3, s3, 8
    addi s2, s2, 1
    j col_packed_col_loop
col_packed_done_rep:
    addi a2, a2, -1
    bgtz a2, col_packed_rep
    jr ra

# -----------------------------------------------------------------------------
# mode 2: padded records, row-major traversal
# each logical record is 80 bytes and the hot words are split across cache lines
#   offset 0  : hot field A
#   offset 32 : hot field B
#   offset 64 : hot field C
mode_row_padded:
    mul t0, a0, a1          # total element count
row_padded_rep:
    mv s0, a4
    mv s1, t0
row_padded_loop:
    beq s1, zero, row_padded_done_rep
    lw t1, 0(s0)
    lw t2, 32(s0)
    lw t3, 64(s0)
    addi s0, s0, 80
    addi s1, s1, -1
    j row_padded_loop
row_padded_done_rep:
    addi a2, a2, -1
    bgtz a2, row_padded_rep
    jr ra

# -----------------------------------------------------------------------------
# mode 3: compact records, row-major traversal
# each logical record is 12 bytes and the hot words are adjacent
mode_row_compact:
    mul t0, a0, a1          # total element count
row_compact_rep:
    mv s0, a4
    mv s1, t0
row_compact_loop:
    beq s1, zero, row_compact_done_rep
    lw t1, 0(s0)
    lw t2, 4(s0)
    lw t3, 8(s0)
    addi s0, s0, 12
    addi s1, s1, -1
    j row_compact_loop
row_compact_done_rep:
    addi a2, a2, -1
    bgtz a2, row_compact_rep
    jr ra
