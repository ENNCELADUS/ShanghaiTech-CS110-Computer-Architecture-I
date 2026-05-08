.data
poly: .word 0xEDB88320
table: .space 1024
hex_chars: .asciiz "0123456789ABCDEF"

.text
## You only need to implement this function. 
## You can add helper functions if you want, 
## but they are not necessary.
.globl crc32
crc32:
  # Build the 256-entry CRC lookup table using the reversed CRC-32 polynomial.
  la t0, table
  la t6, poly
  lw t6, 0(t6)
  li t1, 0
crc32_table_outer:
  li t2, 256
  bge t1, t2, crc32_table_done
  mv t3, t1
  li t4, 0
crc32_table_inner:
  li t5, 8
  bge t4, t5, crc32_table_store
  andi t5, t3, 1
  srli t3, t3, 1
  beq t5, x0, crc32_table_next_bit
  xor t3, t3, t6
crc32_table_next_bit:
  addi t4, t4, 1
  j crc32_table_inner
crc32_table_store:
  slli t4, t1, 2
  add t5, t0, t4
  sw t3, 0(t5)
  addi t1, t1, 1
  j crc32_table_outer

crc32_table_done:
  # Process message bytes using: crc = (crc >> 8) ^ table[(crc & 0xff) ^ byte].
  li t0, -1
  li t1, 0
crc32_byte_loop:
  bge t1, a1, crc32_done
  add t2, a0, t1
  lbu t3, 0(t2)
  andi t4, t0, 0xff
  xor t4, t4, t3
  andi t4, t4, 0xff
  srli t5, t0, 8
  la t6, table
  slli t4, t4, 2
  add t6, t6, t4
  lw t6, 0(t6)
  xor t0, t5, t6
  addi t1, t1, 1
  j crc32_byte_loop

crc32_done:
  li t2, -1
  xor t0, t0, t2
  sw t0, 0(a2)
  ret

## Don't modify this function!!!
.globl print_crc32
print_crc32:
  mv t0, a0
  addi t1, t0, 4
  la t2, hex_chars
print_loop:
  bge t0, t1, print_done
  lb t3, 0(t0)
  srli t4, t3, 4
  andi t4, t4, 0xf
  add t4, t2, t4
  lb a1, 0(t4)
  li a0, 11
  ecall
  andi t4, t3, 0xf
  add t4, t2, t4
  lb a1, 0(t4)
  li a0, 11
  ecall
  addi t0, t0, 1
  j print_loop
print_done:
  ret
