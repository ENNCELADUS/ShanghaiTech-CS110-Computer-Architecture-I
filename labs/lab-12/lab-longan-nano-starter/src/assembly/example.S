.section .text
.globl draw
.type draw, @function
draw:
	li a0,100
	li a1,10
	li a2,150
	li a3,55
	li a4,65535
	addi sp,sp,-16
	sw ra,12(sp)
	jal LCD_DrawRectangle
	lw ra,12(sp)
	addi sp,sp,16
	ret
