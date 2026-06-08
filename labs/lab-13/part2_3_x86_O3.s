	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 11, 0	sdk_version 15, 5
	.intel_syntax noprefix
	.file	1 "/Users/richardwang/Documents/CS110-Computer-Architecture-I/labs/lab-13" "part2_3.c"
	.file	2 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_time.h"
	.file	3 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/i386" "_types.h"
	.file	4 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_types" "_size_t.h"
	.file	5 "/Library/Developer/CommandLineTools/usr/lib/clang/17/include" "xmmintrin.h"
	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0                          ## -- Begin function main
LCPI0_0:
	.long	0x41200000                      ## float 10
LCPI0_5:
	.long	0x38d1b717                      ## float 9.99999974E-5
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
LCPI0_1:
	.long	1374389535                      ## 0x51eb851f
	.long	1374389535                      ## 0x51eb851f
	.long	1374389535                      ## 0x51eb851f
	.long	1374389535                      ## 0x51eb851f
LCPI0_2:
	.long	100                             ## 0x64
	.long	100                             ## 0x64
	.long	100                             ## 0x64
	.long	100                             ## 0x64
LCPI0_3:
	.long	0x41200000                      ## float 10
	.long	0x41200000                      ## float 10
	.long	0x41200000                      ## float 10
	.long	0x41200000                      ## float 10
LCPI0_4:
	.long	0x7fffffff                      ## float NaN
	.long	0x7fffffff                      ## float NaN
	.long	0x7fffffff                      ## float NaN
	.long	0x7fffffff                      ## float NaN
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
LCPI0_6:
	.quad	0x41cdcd6500000000              ## double 1.0E+9
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main
	.p2align	4, 0x90
_main:                                  ## @main
Lfunc_begin0:
	.loc	1 68 0                          ## part2_3.c:68:0
	.cfi_startproc
## %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
Ltmp0:
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	sub	rsp, 344
	.cfi_offset rbx, -56
	.cfi_offset r12, -48
	.cfi_offset r13, -40
	.cfi_offset r14, -32
	.cfi_offset r15, -24
Ltmp1:
	##DEBUG_VALUE: main:n <- 1000000
	.loc	1 70 21 prologue_end            ## part2_3.c:70:21
	mov	edi, 16000000
	call	_malloc
Ltmp2:
	mov	rbx, rax
Ltmp3:
	##DEBUG_VALUE: main:sig_in <- $rbx
	.loc	1 71 21                         ## part2_3.c:71:21
	mov	edi, 64
	call	_malloc
Ltmp4:
	.loc	1 0 21 is_stmt 0                ## part2_3.c:0:21
	mov	qword ptr [rbp - 112], rax      ## 8-byte Spill
Ltmp5:
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	.loc	1 72 18 is_stmt 1               ## part2_3.c:72:18
	mov	edi, 16000000
	call	_malloc
Ltmp6:
	mov	r15, rax
Ltmp7:
	##DEBUG_VALUE: main:ref <- $r15
	.loc	1 73 18                         ## part2_3.c:73:18
	mov	edi, 16000000
	call	_malloc
Ltmp8:
	.loc	1 0 18 is_stmt 0                ## part2_3.c:0:18
	mov	qword ptr [rbp - 232], rax      ## 8-byte Spill
Ltmp9:
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	xor	r14d, r14d
	##DEBUG_VALUE: i <- 0
Ltmp10:
	.p2align	4, 0x90
LBB0_1:                                 ## =>This Inner Loop Header: Depth=1
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- $r14
	.loc	1 75 52 is_stmt 1               ## part2_3.c:75:52
	call	_rand
Ltmp11:
	.loc	1 75 59 is_stmt 0               ## part2_3.c:75:59
	cdqe
	imul	rcx, rax, 1374389535
	mov	rdx, rcx
	shr	rdx, 63
	sar	rcx, 37
	add	ecx, edx
	imul	ecx, ecx, 100
	sub	eax, ecx
	.loc	1 75 44                         ## part2_3.c:75:44
	xorps	xmm0, xmm0
	cvtsi2ss	xmm0, eax
	.loc	1 75 65                         ## part2_3.c:75:65
	divss	xmm0, dword ptr [rip + LCPI0_0]
	.loc	1 75 41                         ## part2_3.c:75:41
	movss	dword ptr [rbx + 4*r14], xmm0
	.loc	1 75 27                         ## part2_3.c:75:27
	inc	r14
Ltmp12:
	##DEBUG_VALUE: i <- $r14
	.loc	1 75 20                         ## part2_3.c:75:20
	cmp	r14, 4000000
Ltmp13:
	.loc	1 75 5                          ## part2_3.c:75:5
	jne	LBB0_1
Ltmp14:
## %bb.2:
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 0
	.loc	1 76 51 is_stmt 1               ## part2_3.c:76:51
	call	_rand
Ltmp15:
	mov	r13d, eax
Ltmp16:
	##DEBUG_VALUE: i <- 1
	call	_rand
Ltmp17:
	mov	r12d, eax
Ltmp18:
	##DEBUG_VALUE: i <- 2
	call	_rand
Ltmp19:
	mov	r14d, eax
Ltmp20:
	##DEBUG_VALUE: i <- 3
	call	_rand
Ltmp21:
	.loc	1 76 58 is_stmt 0               ## part2_3.c:76:58
	movd	xmm0, r13d
	pinsrd	xmm0, r12d, 1
	pinsrd	xmm0, r14d, 2
	movdqa	xmm1, xmm0
	pinsrd	xmm1, eax, 3
	pshufd	xmm2, xmm1, 245                 ## xmm2 = xmm1[1,1,3,3]
	movdqa	xmm3, xmmword ptr [rip + LCPI0_1] ## xmm3 = [1374389535,1374389535,1374389535,1374389535]
	pmuldq	xmm2, xmm3
	pmuldq	xmm0, xmm3
	pshufd	xmm0, xmm0, 245                 ## xmm0 = xmm0[1,1,3,3]
	pblendw	xmm0, xmm2, 204                 ## xmm0 = xmm0[0,1],xmm2[2,3],xmm0[4,5],xmm2[6,7]
	movdqa	xmm2, xmm0
	psrld	xmm2, 31
	psrad	xmm0, 5
	paddd	xmm0, xmm2
	pmulld	xmm0, xmmword ptr [rip + LCPI0_2]
	psubd	xmm1, xmm0
	.loc	1 76 43                         ## part2_3.c:76:43
	cvtdq2ps	xmm0, xmm1
	.loc	1 76 64                         ## part2_3.c:76:64
	divps	xmm0, xmmword ptr [rip + LCPI0_3]
	movaps	xmmword ptr [rbp - 128], xmm0   ## 16-byte Spill
	mov	rax, qword ptr [rbp - 112]      ## 8-byte Reload
	.loc	1 76 40                         ## part2_3.c:76:40
	movups	xmmword ptr [rax], xmm0
Ltmp22:
	##DEBUG_VALUE: i <- 4
	.loc	1 76 51                         ## part2_3.c:76:51
	call	_rand
Ltmp23:
	mov	r14d, eax
Ltmp24:
	##DEBUG_VALUE: i <- 5
	call	_rand
Ltmp25:
	mov	r12d, eax
Ltmp26:
	##DEBUG_VALUE: i <- 6
	call	_rand
Ltmp27:
	mov	r13d, eax
Ltmp28:
	##DEBUG_VALUE: i <- 7
	call	_rand
Ltmp29:
	.loc	1 76 58                         ## part2_3.c:76:58
	movd	xmm0, r14d
	pinsrd	xmm0, r12d, 1
	pinsrd	xmm0, r13d, 2
	movdqa	xmm1, xmm0
	pinsrd	xmm1, eax, 3
	pshufd	xmm2, xmm1, 245                 ## xmm2 = xmm1[1,1,3,3]
	movdqa	xmm3, xmmword ptr [rip + LCPI0_1] ## xmm3 = [1374389535,1374389535,1374389535,1374389535]
	pmuldq	xmm2, xmm3
	pmuldq	xmm0, xmm3
	pshufd	xmm0, xmm0, 245                 ## xmm0 = xmm0[1,1,3,3]
	pblendw	xmm0, xmm2, 204                 ## xmm0 = xmm0[0,1],xmm2[2,3],xmm0[4,5],xmm2[6,7]
	movdqa	xmm2, xmm0
	psrld	xmm2, 31
	psrad	xmm0, 5
	paddd	xmm0, xmm2
	pmulld	xmm0, xmmword ptr [rip + LCPI0_2]
	psubd	xmm1, xmm0
	.loc	1 76 43                         ## part2_3.c:76:43
	cvtdq2ps	xmm0, xmm1
	.loc	1 76 64                         ## part2_3.c:76:64
	divps	xmm0, xmmword ptr [rip + LCPI0_3]
	movaps	xmmword ptr [rbp - 80], xmm0    ## 16-byte Spill
	mov	r14, qword ptr [rbp - 112]      ## 8-byte Reload
	.loc	1 76 40                         ## part2_3.c:76:40
	movups	xmmword ptr [r14 + 16], xmm0
Ltmp30:
	##DEBUG_VALUE: i <- 8
	.loc	1 76 51                         ## part2_3.c:76:51
	call	_rand
Ltmp31:
	.loc	1 0 51                          ## part2_3.c:0:51
	mov	dword ptr [rbp - 144], eax      ## 4-byte Spill
Ltmp32:
	##DEBUG_VALUE: i <- 9
	.loc	1 76 51                         ## part2_3.c:76:51
	call	_rand
Ltmp33:
	mov	r12d, eax
Ltmp34:
	##DEBUG_VALUE: i <- 10
	call	_rand
Ltmp35:
	mov	r13d, eax
Ltmp36:
	##DEBUG_VALUE: i <- 11
	call	_rand
Ltmp37:
	.loc	1 76 58                         ## part2_3.c:76:58
	movd	xmm0, dword ptr [rbp - 144]     ## 4-byte Folded Reload
                                        ## xmm0 = mem[0],zero,zero,zero
	pinsrd	xmm0, r12d, 1
	pinsrd	xmm0, r13d, 2
	movdqa	xmm1, xmm0
	pinsrd	xmm1, eax, 3
	pshufd	xmm2, xmm1, 245                 ## xmm2 = xmm1[1,1,3,3]
	movdqa	xmm3, xmmword ptr [rip + LCPI0_1] ## xmm3 = [1374389535,1374389535,1374389535,1374389535]
	pmuldq	xmm2, xmm3
	pmuldq	xmm0, xmm3
	pshufd	xmm0, xmm0, 245                 ## xmm0 = xmm0[1,1,3,3]
	pblendw	xmm0, xmm2, 204                 ## xmm0 = xmm0[0,1],xmm2[2,3],xmm0[4,5],xmm2[6,7]
	movdqa	xmm2, xmm0
	psrld	xmm2, 31
	psrad	xmm0, 5
	paddd	xmm0, xmm2
	pmulld	xmm0, xmmword ptr [rip + LCPI0_2]
	psubd	xmm1, xmm0
	.loc	1 76 43                         ## part2_3.c:76:43
	cvtdq2ps	xmm0, xmm1
	.loc	1 76 64                         ## part2_3.c:76:64
	divps	xmm0, xmmword ptr [rip + LCPI0_3]
	movaps	xmmword ptr [rbp - 160], xmm0   ## 16-byte Spill
	.loc	1 76 40                         ## part2_3.c:76:40
	movups	xmmword ptr [r14 + 32], xmm0
Ltmp38:
	##DEBUG_VALUE: i <- 12
	.loc	1 76 51                         ## part2_3.c:76:51
	call	_rand
Ltmp39:
	mov	r14d, eax
Ltmp40:
	##DEBUG_VALUE: i <- 13
	call	_rand
Ltmp41:
	mov	r12d, eax
Ltmp42:
	##DEBUG_VALUE: i <- 14
	call	_rand
Ltmp43:
	mov	r13d, eax
Ltmp44:
	##DEBUG_VALUE: i <- 15
	call	_rand
Ltmp45:
	.loc	1 0 51                          ## part2_3.c:0:51
	movaps	xmm4, xmmword ptr [rbp - 80]    ## 16-byte Reload
	movaps	xmm5, xmmword ptr [rbp - 128]   ## 16-byte Reload
	.loc	1 76 58                         ## part2_3.c:76:58
	movd	xmm0, r14d
	pinsrd	xmm0, r12d, 1
	pinsrd	xmm0, r13d, 2
	movdqa	xmm1, xmm0
	pinsrd	xmm1, eax, 3
	pshufd	xmm2, xmm1, 245                 ## xmm2 = xmm1[1,1,3,3]
	movdqa	xmm3, xmmword ptr [rip + LCPI0_1] ## xmm3 = [1374389535,1374389535,1374389535,1374389535]
	pmuldq	xmm2, xmm3
	pmuldq	xmm0, xmm3
	pshufd	xmm0, xmm0, 245                 ## xmm0 = xmm0[1,1,3,3]
	pblendw	xmm0, xmm2, 204                 ## xmm0 = xmm0[0,1],xmm2[2,3],xmm0[4,5],xmm2[6,7]
	movdqa	xmm2, xmm0
	psrld	xmm2, 31
	psrad	xmm0, 5
	paddd	xmm0, xmm2
	pmulld	xmm0, xmmword ptr [rip + LCPI0_2]
	psubd	xmm1, xmm0
	.loc	1 76 43                         ## part2_3.c:76:43
	cvtdq2ps	xmm3, xmm1
	.loc	1 76 64                         ## part2_3.c:76:64
	divps	xmm3, xmmword ptr [rip + LCPI0_3]
	mov	rax, qword ptr [rbp - 112]      ## 8-byte Reload
	.loc	1 76 40                         ## part2_3.c:76:40
	movups	xmmword ptr [rax + 48], xmm3
Ltmp46:
	##DEBUG_VALUE: i <- 0
	##DEBUG_VALUE: naive_mimo:n <- 1000000
	##DEBUG_VALUE: naive_mimo:sig_out <- $r15
	##DEBUG_VALUE: naive_mimo:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: naive_mimo:sig_in <- $rbx
	##DEBUG_VALUE: i <- 16
	.loc	1 22 5 is_stmt 1                ## part2_3.c:22:5
	movaps	xmm0, xmm5
	shufps	xmm0, xmm5, 0                   ## xmm0 = xmm0[0,0],xmm5[0,0]
	movaps	xmmword ptr [rbp - 224], xmm0   ## 16-byte Spill
	movaps	xmm0, xmm4
	shufps	xmm0, xmm4, 0                   ## xmm0 = xmm0[0,0],xmm4[0,0]
	movaps	xmmword ptr [rbp - 208], xmm0   ## 16-byte Spill
	movaps	xmm2, xmmword ptr [rbp - 160]   ## 16-byte Reload
	movaps	xmm0, xmm2
	shufps	xmm0, xmm2, 0                   ## xmm0 = xmm0[0,0],xmm2[0,0]
	movaps	xmmword ptr [rbp - 192], xmm0   ## 16-byte Spill
	movaps	xmm0, xmm3
	shufps	xmm0, xmm3, 0                   ## xmm0 = xmm0[0,0],xmm3[0,0]
	movaps	xmmword ptr [rbp - 176], xmm0   ## 16-byte Spill
	movaps	xmm0, xmm5
	shufps	xmm0, xmm5, 85                  ## xmm0 = xmm0[1,1],xmm5[1,1]
	movaps	xmmword ptr [rbp - 144], xmm0   ## 16-byte Spill
	movaps	xmm0, xmm4
	shufps	xmm0, xmm4, 85                  ## xmm0 = xmm0[1,1],xmm4[1,1]
	movaps	xmmword ptr [rbp - 352], xmm0   ## 16-byte Spill
	movaps	xmm0, xmm2
	shufps	xmm0, xmm2, 85                  ## xmm0 = xmm0[1,1],xmm2[1,1]
	movaps	xmmword ptr [rbp - 336], xmm0   ## 16-byte Spill
	movaps	xmm0, xmm3
	shufps	xmm0, xmm3, 85                  ## xmm0 = xmm0[1,1],xmm3[1,1]
	movaps	xmmword ptr [rbp - 320], xmm0   ## 16-byte Spill
	movaps	xmm14, xmm5
	shufps	xmm14, xmm5, 170                ## xmm14 = xmm14[2,2],xmm5[2,2]
	movaps	xmm15, xmm4
	shufps	xmm15, xmm4, 170                ## xmm15 = xmm15[2,2],xmm4[2,2]
	movaps	xmm0, xmm2
	shufps	xmm0, xmm2, 170                 ## xmm0 = xmm0[2,2],xmm2[2,2]
	movaps	xmm1, xmm3
	shufps	xmm1, xmm3, 170                 ## xmm1 = xmm1[2,2],xmm3[2,2]
	shufps	xmm5, xmm5, 255                 ## xmm5 = xmm5[3,3,3,3]
	movaps	xmmword ptr [rbp - 128], xmm5   ## 16-byte Spill
	shufps	xmm4, xmm4, 255                 ## xmm4 = xmm4[3,3,3,3]
	movaps	xmmword ptr [rbp - 80], xmm4    ## 16-byte Spill
	shufps	xmm2, xmm2, 255                 ## xmm2 = xmm2[3,3,3,3]
	shufps	xmm3, xmm3, 255                 ## xmm3 = xmm3[3,3,3,3]
	xor	eax, eax
	xorps	xmm4, xmm4
Ltmp47:
	.p2align	4, 0x90
LBB0_3:                                 ## =>This Inner Loop Header: Depth=1
	##DEBUG_VALUE: naive_mimo:sig_in <- $rbx
	##DEBUG_VALUE: naive_mimo:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: naive_mimo:sig_out <- $r15
	##DEBUG_VALUE: naive_mimo:n <- 1000000
	##DEBUG_VALUE: i <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	.loc	1 26 24                         ## part2_3.c:26:24
	movups	xmm8, xmmword ptr [rbx + rax]
	movups	xmm5, xmmword ptr [rbx + rax + 16]
	movups	xmm10, xmmword ptr [rbx + rax + 32]
	movups	xmm11, xmmword ptr [rbx + rax + 48]
	movaps	xmm7, xmm11
	movlhps	xmm7, xmm10                     ## xmm7 = xmm7[0],xmm10[0]
	movaps	xmm6, xmm8
	unpcklps	xmm6, xmm5                      ## xmm6 = xmm6[0],xmm5[0],xmm6[1],xmm5[1]
	shufps	xmm6, xmm7, 36                  ## xmm6 = xmm6[0,1],xmm7[2,0]
	movaps	xmm9, xmm5
	insertps	xmm9, xmm8, 76                  ## xmm9 = xmm8[1],xmm9[1],zero,zero
	movaps	xmm7, xmm10
	unpcklps	xmm7, xmm11                     ## xmm7 = xmm7[0],xmm11[0],xmm7[1],xmm11[1]
	blendps	xmm7, xmm9, 3                   ## xmm7 = xmm9[0,1],xmm7[2,3]
	movaps	xmm12, xmm8
	unpckhps	xmm12, xmm5                     ## xmm12 = xmm12[2],xmm5[2],xmm12[3],xmm5[3]
	movaps	xmm9, xmm10
	insertps	xmm9, xmm11, 179                ## xmm9 = zero,zero,xmm9[2],xmm11[2]
	blendps	xmm9, xmm12, 3                  ## xmm9 = xmm12[0,1],xmm9[2,3]
	unpckhps	xmm10, xmm11                    ## xmm10 = xmm10[2],xmm11[2],xmm10[3],xmm11[3]
	shufps	xmm5, xmm8, 51                  ## xmm5 = xmm5[3,0],xmm8[3,0]
	shufps	xmm5, xmm10, 226                ## xmm5 = xmm5[2,0],xmm10[2,3]
	.loc	1 26 21 is_stmt 0               ## part2_3.c:26:21
	movaps	xmm8, xmm6
	mulps	xmm8, xmmword ptr [rbp - 224]   ## 16-byte Folded Reload
	addps	xmm8, xmm4
	movaps	xmm10, xmm7
	mulps	xmm10, xmmword ptr [rbp - 208]  ## 16-byte Folded Reload
	addps	xmm10, xmm8
	movaps	xmm11, xmm9
	mulps	xmm11, xmmword ptr [rbp - 192]  ## 16-byte Folded Reload
	addps	xmm11, xmm10
	movaps	xmm8, xmm5
	mulps	xmm8, xmmword ptr [rbp - 176]   ## 16-byte Folded Reload
	addps	xmm8, xmm11
	movaps	xmm10, xmm6
	mulps	xmm10, xmmword ptr [rbp - 144]  ## 16-byte Folded Reload
	addps	xmm10, xmm4
	movaps	xmm11, xmm7
	mulps	xmm11, xmmword ptr [rbp - 352]  ## 16-byte Folded Reload
	addps	xmm11, xmm10
	movaps	xmm12, xmm9
	mulps	xmm12, xmmword ptr [rbp - 336]  ## 16-byte Folded Reload
	addps	xmm12, xmm11
	movaps	xmm10, xmm5
	mulps	xmm10, xmmword ptr [rbp - 320]  ## 16-byte Folded Reload
	addps	xmm10, xmm12
	movaps	xmm11, xmm6
	mulps	xmm11, xmm14
	addps	xmm11, xmm4
	movaps	xmm12, xmm7
	mulps	xmm12, xmm15
	addps	xmm12, xmm11
	movaps	xmm13, xmm9
	mulps	xmm13, xmm0
	addps	xmm13, xmm12
	movaps	xmm11, xmm5
	mulps	xmm11, xmm1
	addps	xmm11, xmm13
	mulps	xmm6, xmmword ptr [rbp - 128]   ## 16-byte Folded Reload
	addps	xmm6, xmm4
	mulps	xmm7, xmmword ptr [rbp - 80]    ## 16-byte Folded Reload
	addps	xmm7, xmm6
	mulps	xmm9, xmm2
	addps	xmm9, xmm7
	mulps	xmm5, xmm3
	addps	xmm5, xmm9
Ltmp48:
	.loc	1 28 32 is_stmt 1               ## part2_3.c:28:32
	movaps	xmm6, xmm10
	insertps	xmm6, xmm8, 76                  ## xmm6 = xmm8[1],xmm6[1],zero,zero
	movaps	xmm7, xmm11
	unpcklps	xmm7, xmm5                      ## xmm7 = xmm7[0],xmm5[0],xmm7[1],xmm5[1]
	blendps	xmm7, xmm6, 3                   ## xmm7 = xmm6[0,1],xmm7[2,3]
	movaps	xmm6, xmm5
	movlhps	xmm6, xmm11                     ## xmm6 = xmm6[0],xmm11[0]
	movaps	xmm9, xmm8
	unpcklps	xmm9, xmm10                     ## xmm9 = xmm9[0],xmm10[0],xmm9[1],xmm10[1]
	shufps	xmm9, xmm6, 36                  ## xmm9 = xmm9[0,1],xmm6[2,0]
	movaps	xmm6, xmm11
	unpckhps	xmm6, xmm5                      ## xmm6 = xmm6[2],xmm5[2],xmm6[3],xmm5[3]
	movaps	xmm12, xmm10
	shufps	xmm12, xmm8, 51                 ## xmm12 = xmm12[3,0],xmm8[3,0]
	shufps	xmm12, xmm6, 226                ## xmm12 = xmm12[2,0],xmm6[2,3]
	unpckhps	xmm8, xmm10                     ## xmm8 = xmm8[2],xmm10[2],xmm8[3],xmm10[3]
	insertps	xmm11, xmm5, 179                ## xmm11 = zero,zero,xmm11[2],xmm5[2]
	blendps	xmm11, xmm8, 3                  ## xmm11 = xmm8[0,1],xmm11[2,3]
	movups	xmmword ptr [r15 + rax + 32], xmm11
	movups	xmmword ptr [r15 + rax + 48], xmm12
	movups	xmmword ptr [r15 + rax], xmm9
	movups	xmmword ptr [r15 + rax + 16], xmm7
Ltmp49:
	.loc	1 22 28                         ## part2_3.c:22:28
	add	rax, 64
	cmp	rax, 16000000
	jne	LBB0_3
Ltmp50:
## %bb.4:
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 0
	.loc	1 0 28 is_stmt 0                ## part2_3.c:0:28
	movaps	xmmword ptr [rbp - 384], xmm1   ## 16-byte Spill
	movaps	xmmword ptr [rbp - 176], xmm0   ## 16-byte Spill
	movaps	xmmword ptr [rbp - 192], xmm15  ## 16-byte Spill
	movaps	xmmword ptr [rbp - 208], xmm14  ## 16-byte Spill
	movaps	xmmword ptr [rbp - 224], xmm3   ## 16-byte Spill
	movaps	xmmword ptr [rbp - 160], xmm2   ## 16-byte Spill
Ltmp51:
	.loc	1 79 37 is_stmt 1               ## part2_3.c:79:37
	mov	esi, 16000000
	mov	r12, qword ptr [rbp - 232]      ## 8-byte Reload
	mov	rdi, r12
	call	___bzero
Ltmp52:
	##DEBUG_VALUE: i <- undef
	.loc	1 0 37 is_stmt 0                ## part2_3.c:0:37
	mov	rax, qword ptr [rbp - 112]      ## 8-byte Reload
Ltmp53:
	##DEBUG_VALUE: loop_unroll_simd_mimo:n <- 1000000
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_out <- $r12
	##DEBUG_VALUE: loop_unroll_simd_mimo:matrix <- $rax
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_in <- $rbx
	.loc	1 35 19 is_stmt 1               ## part2_3.c:35:19
	movups	xmm4, xmmword ptr [rax]
Ltmp54:
	##DEBUG_VALUE: loop_unroll_simd_mimo:row0 <- $xmm4
	.loc	1 36 19                         ## part2_3.c:36:19
	movups	xmm5, xmmword ptr [rax + 16]
Ltmp55:
	##DEBUG_VALUE: loop_unroll_simd_mimo:row1 <- $xmm5
	.loc	1 37 19                         ## part2_3.c:37:19
	movups	xmm6, xmmword ptr [rax + 32]
Ltmp56:
	##DEBUG_VALUE: loop_unroll_simd_mimo:row2 <- $xmm6
	.loc	1 38 19                         ## part2_3.c:38:19
	movups	xmm7, xmmword ptr [rax + 48]
Ltmp57:
	##DEBUG_VALUE: loop_unroll_simd_mimo:row3 <- $xmm7
	.loc	1 0 19 is_stmt 0                ## part2_3.c:0:19
	xor	eax, eax
Ltmp58:
	##DEBUG_VALUE: i <- 0
	.p2align	4, 0x90
LBB0_5:                                 ## =>This Inner Loop Header: Depth=1
	##DEBUG_VALUE: loop_unroll_simd_mimo:row3 <- $xmm7
	##DEBUG_VALUE: loop_unroll_simd_mimo:row2 <- $xmm6
	##DEBUG_VALUE: loop_unroll_simd_mimo:row1 <- $xmm5
	##DEBUG_VALUE: loop_unroll_simd_mimo:row0 <- $xmm4
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_in <- $rbx
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_out <- $r12
	##DEBUG_VALUE: loop_unroll_simd_mimo:n <- 1000000
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- [DW_OP_consts 16, DW_OP_div, DW_OP_stack_value] $rax
	##DEBUG_VALUE: in <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_div, DW_OP_consts 16, DW_OP_mul, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_stack_value] $rax, $rbx
	.loc	1 42 34 is_stmt 1               ## part2_3.c:42:34
	movss	xmm0, dword ptr [rbx + rax]     ## xmm0 = mem[0],zero,zero,zero
	.loc	1 43 34                         ## part2_3.c:43:34
	movss	xmm1, dword ptr [rbx + rax + 4] ## xmm1 = mem[0],zero,zero,zero
	.loc	1 44 34                         ## part2_3.c:44:34
	movss	xmm2, dword ptr [rbx + rax + 8] ## xmm2 = mem[0],zero,zero,zero
	.loc	1 45 34                         ## part2_3.c:45:34
	movss	xmm3, dword ptr [rbx + rax + 12] ## xmm3 = mem[0],zero,zero,zero
	.loc	1 42 34                         ## part2_3.c:42:34
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	.loc	1 42 23 is_stmt 0               ## part2_3.c:42:23
	mulps	xmm0, xmm4
Ltmp59:
	##DEBUG_VALUE: acc0 <- $xmm0
	.loc	1 43 34 is_stmt 1               ## part2_3.c:43:34
	shufps	xmm1, xmm1, 0                   ## xmm1 = xmm1[0,0,0,0]
	.loc	1 43 23 is_stmt 0               ## part2_3.c:43:23
	mulps	xmm1, xmm5
Ltmp60:
	##DEBUG_VALUE: acc1 <- $xmm1
	.loc	1 47 24 is_stmt 1               ## part2_3.c:47:24
	addps	xmm1, xmm0
Ltmp61:
	##DEBUG_VALUE: sum01 <- $xmm1
	.loc	1 44 34                         ## part2_3.c:44:34
	shufps	xmm2, xmm2, 0                   ## xmm2 = xmm2[0,0,0,0]
	.loc	1 44 23 is_stmt 0               ## part2_3.c:44:23
	mulps	xmm2, xmm6
Ltmp62:
	##DEBUG_VALUE: acc2 <- $xmm2
	.loc	1 45 34 is_stmt 1               ## part2_3.c:45:34
	shufps	xmm3, xmm3, 0                   ## xmm3 = xmm3[0,0,0,0]
	.loc	1 45 23 is_stmt 0               ## part2_3.c:45:23
	mulps	xmm3, xmm7
Ltmp63:
	##DEBUG_VALUE: acc3 <- $xmm3
	.loc	1 48 24 is_stmt 1               ## part2_3.c:48:24
	addps	xmm3, xmm2
Ltmp64:
	##DEBUG_VALUE: sum23 <- $xmm3
	.loc	1 49 22                         ## part2_3.c:49:22
	addps	xmm3, xmm1
Ltmp65:
	##DEBUG_VALUE: out <- $xmm3
	.loc	1 50 9                          ## part2_3.c:50:9
	movups	xmmword ptr [r12 + rax], xmm3
Ltmp66:
	##DEBUG_VALUE: i <- [DW_OP_consts 16, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $rax
	.loc	1 40 23                         ## part2_3.c:40:23
	add	rax, 16
Ltmp67:
	cmp	rax, 16000000
Ltmp68:
	.loc	1 40 5 is_stmt 0                ## part2_3.c:40:5
	jne	LBB0_5
Ltmp69:
## %bb.6:
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: i <- 0
	.loc	1 59 19 is_stmt 1               ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15]           ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28 is_stmt 0               ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12]           ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	xor	ecx, ecx
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp70:
	##DEBUG_VALUE: check_close:name <- undef
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp71:
## %bb.7:
	##DEBUG_VALUE: i <- 0
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 1
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 4]       ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 4]       ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 1
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp72:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp73:
## %bb.8:
	##DEBUG_VALUE: i <- 1
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 2
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 8]       ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 8]       ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 2
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp74:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp75:
## %bb.9:
	##DEBUG_VALUE: i <- 2
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 3
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 12]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 12]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 3
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp76:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp77:
## %bb.10:
	##DEBUG_VALUE: i <- 3
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 4
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 16]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 16]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 4
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp78:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp79:
## %bb.11:
	##DEBUG_VALUE: i <- 4
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 5
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 20]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 20]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 5
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp80:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp81:
## %bb.12:
	##DEBUG_VALUE: i <- 5
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 6
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 24]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 24]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 6
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp82:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp83:
## %bb.13:
	##DEBUG_VALUE: i <- 6
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 7
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 28]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 28]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 7
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp84:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp85:
## %bb.14:
	##DEBUG_VALUE: i <- 7
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 8
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 32]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 32]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 8
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp86:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp87:
## %bb.15:
	##DEBUG_VALUE: i <- 8
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 9
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 36]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 36]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 9
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp88:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp89:
## %bb.16:
	##DEBUG_VALUE: i <- 9
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 10
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 40]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 40]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 10
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp90:
	.loc	1 59 13                         ## part2_3.c:59:13
	ja	LBB0_18
Ltmp91:
## %bb.17:
	##DEBUG_VALUE: i <- 10
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 11
	.loc	1 59 19                         ## part2_3.c:59:19
	movss	xmm0, dword ptr [r15 + 44]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28                         ## part2_3.c:59:28
	movss	xmm1, dword ptr [r12 + 44]      ## xmm1 = mem[0],zero,zero,zero
	.loc	1 59 26                         ## part2_3.c:59:26
	movaps	xmm2, xmm0
	subss	xmm2, xmm1
	.loc	1 59 13                         ## part2_3.c:59:13
	andps	xmm2, xmmword ptr [rip + LCPI0_4]
	mov	ecx, 11
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm2, dword ptr [rip + LCPI0_5]
Ltmp92:
	.loc	1 59 13                         ## part2_3.c:59:13
	jbe	LBB0_19
Ltmp93:
LBB0_18:
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	.loc	1 60 21 is_stmt 1               ## part2_3.c:60:21
	mov	rax, qword ptr [rip + ___stderrp@GOTPCREL]
	mov	rdi, qword ptr [rax]
	.loc	1 60 78 is_stmt 0               ## part2_3.c:60:78
	cvtss2sd	xmm0, xmm0
	.loc	1 60 86                         ## part2_3.c:60:86
	cvtss2sd	xmm1, xmm1
	.loc	1 60 13                         ## part2_3.c:60:13
	lea	rsi, [rip + L_.str.4]
	lea	rdx, [rip + L_.str]
	mov	al, 2
	call	_fprintf
Ltmp94:
	.loc	1 0 13                          ## part2_3.c:0:13
	mov	eax, 1
Ltmp95:
	##DEBUG_VALUE: main:failed <- 1
LBB0_24:
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	.loc	1 99 1 epilogue_begin is_stmt 1 ## part2_3.c:99:1
	add	rsp, 344
	pop	rbx
Ltmp96:
	pop	r12
	pop	r13
	pop	r14
	pop	r15
Ltmp97:
	pop	rbp
	ret
Ltmp98:
LBB0_19:
	##DEBUG_VALUE: check_close:n <- 3
	##DEBUG_VALUE: check_close:out <- $r12
	##DEBUG_VALUE: check_close:ref <- $r15
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- 12
	.loc	1 64 5                          ## part2_3.c:64:5
	lea	rdi, [rip + L_.str.5]
	lea	rsi, [rip + L_.str]
	xor	r14d, r14d
	xor	eax, eax
	movaps	xmmword ptr [rbp - 304], xmm4   ## 16-byte Spill
	movaps	xmmword ptr [rbp - 288], xmm5   ## 16-byte Spill
	movaps	xmmword ptr [rbp - 272], xmm6   ## 16-byte Spill
	movaps	xmmword ptr [rbp - 256], xmm7   ## 16-byte Spill
	call	_printf
Ltmp99:
	##DEBUG_VALUE: main:failed <- 0
	.loc	1 0 5 is_stmt 0                 ## part2_3.c:0:5
	lea	rsi, [rbp - 56]
Ltmp100:
	.loc	1 17 5 is_stmt 1                ## part2_3.c:17:5
	mov	edi, 6
	call	_clock_gettime
Ltmp101:
	.loc	1 18 32                         ## part2_3.c:18:32
	xorps	xmm0, xmm0
	cvtsi2sd	xmm0, qword ptr [rbp - 48]
	.loc	1 18 23 is_stmt 0               ## part2_3.c:18:23
	mov	rax, qword ptr [rbp - 56]
	.loc	1 18 51                         ## part2_3.c:18:51
	divsd	xmm0, qword ptr [rip + LCPI0_6]
Ltmp102:
	##DEBUG_VALUE: naive_mimo:matrix <- undef
	.loc	1 0 51                          ## part2_3.c:0:51
	movsd	qword ptr [rbp - 88], xmm0      ## 8-byte Spill
Ltmp103:
	##DEBUG_VALUE: i <- 0
	##DEBUG_VALUE: naive_mimo:n <- 1000000
	##DEBUG_VALUE: naive_mimo:sig_out <- $r15
	##DEBUG_VALUE: naive_mimo:sig_in <- $rbx
	movaps	xmm0, xmmword ptr [rbp - 304]   ## 16-byte Reload
Ltmp104:
	.loc	1 22 5 is_stmt 1                ## part2_3.c:22:5
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	movaps	xmmword ptr [rbp - 112], xmm0   ## 16-byte Spill
	movaps	xmm0, xmmword ptr [rbp - 288]   ## 16-byte Reload
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	movaps	xmmword ptr [rbp - 368], xmm0   ## 16-byte Spill
	movaps	xmm2, xmmword ptr [rbp - 272]   ## 16-byte Reload
	shufps	xmm2, xmm2, 0                   ## xmm2 = xmm2[0,0,0,0]
	movaps	xmm3, xmmword ptr [rbp - 256]   ## 16-byte Reload
	shufps	xmm3, xmm3, 0                   ## xmm3 = xmm3[0,0,0,0]
	xorps	xmm4, xmm4
	movaps	xmm15, xmmword ptr [rbp - 208]  ## 16-byte Reload
	movaps	xmm0, xmmword ptr [rbp - 192]   ## 16-byte Reload
	movaps	xmm1, xmmword ptr [rbp - 176]   ## 16-byte Reload
	movaps	xmm14, xmmword ptr [rbp - 384]  ## 16-byte Reload
Ltmp105:
LBB0_20:                                ## =>This Inner Loop Header: Depth=1
	##DEBUG_VALUE: naive_mimo:sig_in <- $rbx
	##DEBUG_VALUE: naive_mimo:sig_out <- $r15
	##DEBUG_VALUE: naive_mimo:n <- 1000000
	##DEBUG_VALUE: i <- 0
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	.loc	1 26 24                         ## part2_3.c:26:24
	movups	xmm8, xmmword ptr [rbx + r14]
	movups	xmm5, xmmword ptr [rbx + r14 + 16]
	movups	xmm10, xmmword ptr [rbx + r14 + 32]
	movups	xmm11, xmmword ptr [rbx + r14 + 48]
	movaps	xmm7, xmm11
	movlhps	xmm7, xmm10                     ## xmm7 = xmm7[0],xmm10[0]
	movaps	xmm6, xmm8
	unpcklps	xmm6, xmm5                      ## xmm6 = xmm6[0],xmm5[0],xmm6[1],xmm5[1]
	shufps	xmm6, xmm7, 36                  ## xmm6 = xmm6[0,1],xmm7[2,0]
	movaps	xmm9, xmm5
	insertps	xmm9, xmm8, 76                  ## xmm9 = xmm8[1],xmm9[1],zero,zero
	movaps	xmm7, xmm10
	unpcklps	xmm7, xmm11                     ## xmm7 = xmm7[0],xmm11[0],xmm7[1],xmm11[1]
	blendps	xmm7, xmm9, 3                   ## xmm7 = xmm9[0,1],xmm7[2,3]
	movaps	xmm12, xmm8
	unpckhps	xmm12, xmm5                     ## xmm12 = xmm12[2],xmm5[2],xmm12[3],xmm5[3]
	movaps	xmm9, xmm10
	insertps	xmm9, xmm11, 179                ## xmm9 = zero,zero,xmm9[2],xmm11[2]
	blendps	xmm9, xmm12, 3                  ## xmm9 = xmm12[0,1],xmm9[2,3]
	unpckhps	xmm10, xmm11                    ## xmm10 = xmm10[2],xmm11[2],xmm10[3],xmm11[3]
	shufps	xmm5, xmm8, 51                  ## xmm5 = xmm5[3,0],xmm8[3,0]
	shufps	xmm5, xmm10, 226                ## xmm5 = xmm5[2,0],xmm10[2,3]
	.loc	1 26 21 is_stmt 0               ## part2_3.c:26:21
	movaps	xmm8, xmm6
	mulps	xmm8, xmmword ptr [rbp - 112]   ## 16-byte Folded Reload
	addps	xmm8, xmm4
	movaps	xmm10, xmm7
	mulps	xmm10, xmmword ptr [rbp - 368]  ## 16-byte Folded Reload
	addps	xmm10, xmm8
	movaps	xmm11, xmm9
	mulps	xmm11, xmm2
	addps	xmm11, xmm10
	movaps	xmm8, xmm5
	mulps	xmm8, xmm3
	addps	xmm8, xmm11
	movaps	xmm10, xmm6
	mulps	xmm10, xmmword ptr [rbp - 144]  ## 16-byte Folded Reload
	addps	xmm10, xmm4
	movaps	xmm11, xmm7
	mulps	xmm11, xmmword ptr [rbp - 352]  ## 16-byte Folded Reload
	addps	xmm11, xmm10
	movaps	xmm12, xmm9
	mulps	xmm12, xmmword ptr [rbp - 336]  ## 16-byte Folded Reload
	addps	xmm12, xmm11
	movaps	xmm10, xmm5
	mulps	xmm10, xmmword ptr [rbp - 320]  ## 16-byte Folded Reload
	addps	xmm10, xmm12
	movaps	xmm11, xmm6
	mulps	xmm11, xmm15
	addps	xmm11, xmm4
	movaps	xmm12, xmm7
	mulps	xmm12, xmm0
	addps	xmm12, xmm11
	movaps	xmm13, xmm9
	mulps	xmm13, xmm1
	addps	xmm13, xmm12
	movaps	xmm11, xmm5
	mulps	xmm11, xmm14
	addps	xmm11, xmm13
	mulps	xmm6, xmmword ptr [rbp - 128]   ## 16-byte Folded Reload
	addps	xmm6, xmm4
	mulps	xmm7, xmmword ptr [rbp - 80]    ## 16-byte Folded Reload
	addps	xmm7, xmm6
	mulps	xmm9, xmmword ptr [rbp - 160]   ## 16-byte Folded Reload
	addps	xmm9, xmm7
	mulps	xmm5, xmmword ptr [rbp - 224]   ## 16-byte Folded Reload
	addps	xmm5, xmm9
Ltmp106:
	.loc	1 28 32 is_stmt 1               ## part2_3.c:28:32
	movaps	xmm6, xmm10
	insertps	xmm6, xmm8, 76                  ## xmm6 = xmm8[1],xmm6[1],zero,zero
	movaps	xmm7, xmm11
	unpcklps	xmm7, xmm5                      ## xmm7 = xmm7[0],xmm5[0],xmm7[1],xmm5[1]
	blendps	xmm7, xmm6, 3                   ## xmm7 = xmm6[0,1],xmm7[2,3]
	movaps	xmm6, xmm5
	movlhps	xmm6, xmm11                     ## xmm6 = xmm6[0],xmm11[0]
	movaps	xmm9, xmm8
	unpcklps	xmm9, xmm10                     ## xmm9 = xmm9[0],xmm10[0],xmm9[1],xmm10[1]
	shufps	xmm9, xmm6, 36                  ## xmm9 = xmm9[0,1],xmm6[2,0]
	movaps	xmm6, xmm11
	unpckhps	xmm6, xmm5                      ## xmm6 = xmm6[2],xmm5[2],xmm6[3],xmm5[3]
	movaps	xmm12, xmm10
	shufps	xmm12, xmm8, 51                 ## xmm12 = xmm12[3,0],xmm8[3,0]
	shufps	xmm12, xmm6, 226                ## xmm12 = xmm12[2,0],xmm6[2,3]
	unpckhps	xmm8, xmm10                     ## xmm8 = xmm8[2],xmm10[2],xmm8[3],xmm10[3]
	insertps	xmm11, xmm5, 179                ## xmm11 = zero,zero,xmm11[2],xmm5[2]
	blendps	xmm11, xmm8, 3                  ## xmm11 = xmm8[0,1],xmm11[2,3]
	movups	xmmword ptr [r15 + r14 + 32], xmm11
	movups	xmmword ptr [r15 + r14 + 48], xmm12
	movups	xmmword ptr [r15 + r14], xmm9
	movups	xmmword ptr [r15 + r14 + 16], xmm7
Ltmp107:
	.loc	1 22 28                         ## part2_3.c:22:28
	add	r14, 64
	cmp	r14, 16000000
	jne	LBB0_20
Ltmp108:
## %bb.21:
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	.loc	1 18 12                         ## part2_3.c:18:12
	cvtsi2sd	xmm0, rax
	movsd	xmm1, qword ptr [rbp - 88]      ## 8-byte Reload
                                        ## xmm1 = mem[0],zero
	.loc	1 18 30 is_stmt 0               ## part2_3.c:18:30
	addsd	xmm1, xmm0
Ltmp109:
	##DEBUG_VALUE: main:t0 <- undef
	.loc	1 0 30                          ## part2_3.c:0:30
	movsd	qword ptr [rbp - 88], xmm1      ## 8-byte Spill
Ltmp110:
	##DEBUG_VALUE: main:t0 <- [DW_OP_constu 88, DW_OP_minus] [$rbp+0]
	lea	rsi, [rbp - 56]
Ltmp111:
	.loc	1 17 5 is_stmt 1                ## part2_3.c:17:5
	mov	edi, 6
	call	_clock_gettime
Ltmp112:
	.loc	1 18 12                         ## part2_3.c:18:12
	xorps	xmm1, xmm1
	cvtsi2sd	xmm1, qword ptr [rbp - 56]
	.loc	1 18 32 is_stmt 0               ## part2_3.c:18:32
	xorps	xmm0, xmm0
	cvtsi2sd	xmm0, qword ptr [rbp - 48]
	.loc	1 18 51                         ## part2_3.c:18:51
	divsd	xmm0, qword ptr [rip + LCPI0_6]
	.loc	1 18 30                         ## part2_3.c:18:30
	addsd	xmm0, xmm1
Ltmp113:
	##DEBUG_VALUE: main:t1 <- $xmm0
	.loc	1 89 28 is_stmt 1               ## part2_3.c:89:28
	subsd	xmm0, qword ptr [rbp - 88]      ## 8-byte Folded Reload
Ltmp114:
	##DEBUG_VALUE: main:time_naive <- $xmm0
	.loc	1 90 5                          ## part2_3.c:90:5
	lea	rdi, [rip + L_.str.1]
	movsd	qword ptr [rbp - 128], xmm0     ## 8-byte Spill
Ltmp115:
	##DEBUG_VALUE: main:time_naive <- [DW_OP_constu 128, DW_OP_minus] [$rbp+0]
	mov	al, 1
	call	_printf
Ltmp116:
	.loc	1 0 5 is_stmt 0                 ## part2_3.c:0:5
	lea	rsi, [rbp - 56]
Ltmp117:
	.loc	1 17 5 is_stmt 1                ## part2_3.c:17:5
	mov	edi, 6
	call	_clock_gettime
Ltmp118:
	.loc	1 18 23                         ## part2_3.c:18:23
	mov	rax, qword ptr [rbp - 56]
	.loc	1 18 32 is_stmt 0               ## part2_3.c:18:32
	xorps	xmm8, xmm8
	cvtsi2sd	xmm8, qword ptr [rbp - 48]
	.loc	1 18 51                         ## part2_3.c:18:51
	divsd	xmm8, qword ptr [rip + LCPI0_6]
	xor	ecx, ecx
	##DEBUG_VALUE: i <- 0
	##DEBUG_VALUE: loop_unroll_simd_mimo:row3 <- [DW_OP_constu 256, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: loop_unroll_simd_mimo:row2 <- [DW_OP_constu 272, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: loop_unroll_simd_mimo:row1 <- [DW_OP_constu 288, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: loop_unroll_simd_mimo:row0 <- [DW_OP_constu 304, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: loop_unroll_simd_mimo:n <- 1000000
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_out <- $r12
	##DEBUG_VALUE: loop_unroll_simd_mimo:matrix <- undef
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_in <- $rbx
	movaps	xmm4, xmmword ptr [rbp - 304]   ## 16-byte Reload
	##DEBUG_VALUE: loop_unroll_simd_mimo:row0 <- $xmm4
	movaps	xmm5, xmmword ptr [rbp - 288]   ## 16-byte Reload
	##DEBUG_VALUE: loop_unroll_simd_mimo:row1 <- $xmm5
	movaps	xmm6, xmmword ptr [rbp - 272]   ## 16-byte Reload
	##DEBUG_VALUE: loop_unroll_simd_mimo:row2 <- $xmm6
	movaps	xmm7, xmmword ptr [rbp - 256]   ## 16-byte Reload
Ltmp119:
	##DEBUG_VALUE: loop_unroll_simd_mimo:row3 <- $xmm7
LBB0_22:                                ## =>This Inner Loop Header: Depth=1
	##DEBUG_VALUE: loop_unroll_simd_mimo:row3 <- $xmm7
	##DEBUG_VALUE: loop_unroll_simd_mimo:row2 <- $xmm6
	##DEBUG_VALUE: loop_unroll_simd_mimo:row1 <- $xmm5
	##DEBUG_VALUE: loop_unroll_simd_mimo:row0 <- $xmm4
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_in <- $rbx
	##DEBUG_VALUE: loop_unroll_simd_mimo:sig_out <- $r12
	##DEBUG_VALUE: loop_unroll_simd_mimo:n <- 1000000
	##DEBUG_VALUE: main:time_naive <- [DW_OP_constu 128, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:t0 <- [DW_OP_constu 88, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	##DEBUG_VALUE: i <- [DW_OP_consts 16, DW_OP_div, DW_OP_stack_value] $rcx
	##DEBUG_VALUE: in <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_div, DW_OP_consts 16, DW_OP_mul, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_stack_value] $rcx, $rbx
	.loc	1 42 34 is_stmt 1               ## part2_3.c:42:34
	movss	xmm0, dword ptr [rbx + rcx]     ## xmm0 = mem[0],zero,zero,zero
	.loc	1 43 34                         ## part2_3.c:43:34
	movss	xmm1, dword ptr [rbx + rcx + 4] ## xmm1 = mem[0],zero,zero,zero
	.loc	1 44 34                         ## part2_3.c:44:34
	movss	xmm2, dword ptr [rbx + rcx + 8] ## xmm2 = mem[0],zero,zero,zero
	.loc	1 45 34                         ## part2_3.c:45:34
	movss	xmm3, dword ptr [rbx + rcx + 12] ## xmm3 = mem[0],zero,zero,zero
	.loc	1 42 34                         ## part2_3.c:42:34
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	.loc	1 42 23 is_stmt 0               ## part2_3.c:42:23
	mulps	xmm0, xmm4
Ltmp120:
	##DEBUG_VALUE: acc0 <- $xmm0
	.loc	1 43 34 is_stmt 1               ## part2_3.c:43:34
	shufps	xmm1, xmm1, 0                   ## xmm1 = xmm1[0,0,0,0]
	.loc	1 43 23 is_stmt 0               ## part2_3.c:43:23
	mulps	xmm1, xmm5
Ltmp121:
	##DEBUG_VALUE: acc1 <- $xmm1
	.loc	1 47 24 is_stmt 1               ## part2_3.c:47:24
	addps	xmm1, xmm0
Ltmp122:
	##DEBUG_VALUE: sum01 <- $xmm1
	.loc	1 44 34                         ## part2_3.c:44:34
	shufps	xmm2, xmm2, 0                   ## xmm2 = xmm2[0,0,0,0]
	.loc	1 44 23 is_stmt 0               ## part2_3.c:44:23
	mulps	xmm2, xmm6
Ltmp123:
	##DEBUG_VALUE: acc2 <- $xmm2
	.loc	1 45 34 is_stmt 1               ## part2_3.c:45:34
	shufps	xmm3, xmm3, 0                   ## xmm3 = xmm3[0,0,0,0]
	.loc	1 45 23 is_stmt 0               ## part2_3.c:45:23
	mulps	xmm3, xmm7
Ltmp124:
	##DEBUG_VALUE: acc3 <- $xmm3
	.loc	1 48 24 is_stmt 1               ## part2_3.c:48:24
	addps	xmm3, xmm2
Ltmp125:
	##DEBUG_VALUE: sum23 <- $xmm3
	.loc	1 49 22                         ## part2_3.c:49:22
	addps	xmm3, xmm1
Ltmp126:
	##DEBUG_VALUE: out <- $xmm3
	.loc	1 50 9                          ## part2_3.c:50:9
	movups	xmmword ptr [r12 + rcx], xmm3
Ltmp127:
	##DEBUG_VALUE: i <- [DW_OP_consts 16, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $rcx
	.loc	1 40 23                         ## part2_3.c:40:23
	add	rcx, 16
Ltmp128:
	cmp	rcx, 16000000
Ltmp129:
	.loc	1 40 5 is_stmt 0                ## part2_3.c:40:5
	jne	LBB0_22
Ltmp130:
## %bb.23:
	##DEBUG_VALUE: main:time_naive <- [DW_OP_constu 128, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:t0 <- [DW_OP_constu 88, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:failed <- 0
	##DEBUG_VALUE: main:out <- [DW_OP_constu 232, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:ref <- $r15
	##DEBUG_VALUE: main:matrix <- [DW_OP_constu 112, DW_OP_minus] [$rbp+0]
	##DEBUG_VALUE: main:sig_in <- $rbx
	##DEBUG_VALUE: main:n <- 1000000
	.loc	1 18 12 is_stmt 1               ## part2_3.c:18:12
	xorps	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	.loc	1 18 30 is_stmt 0               ## part2_3.c:18:30
	addsd	xmm8, xmm0
Ltmp131:
	##DEBUG_VALUE: main:t0 <- $xmm8
	.loc	1 0 30                          ## part2_3.c:0:30
	movsd	qword ptr [rbp - 80], xmm8      ## 8-byte Spill
Ltmp132:
	##DEBUG_VALUE: main:t0 <- [DW_OP_constu 80, DW_OP_minus] [$rbp+0]
	lea	rsi, [rbp - 56]
Ltmp133:
	.loc	1 17 5 is_stmt 1                ## part2_3.c:17:5
	mov	edi, 6
	##DEBUG_VALUE: main:t0 <- [DW_OP_constu 80, DW_OP_minus] [$rbp+0]
	call	_clock_gettime
Ltmp134:
	.loc	1 18 12                         ## part2_3.c:18:12
	xorps	xmm1, xmm1
	cvtsi2sd	xmm1, qword ptr [rbp - 56]
	.loc	1 18 32 is_stmt 0               ## part2_3.c:18:32
	xorps	xmm0, xmm0
	cvtsi2sd	xmm0, qword ptr [rbp - 48]
	.loc	1 18 51                         ## part2_3.c:18:51
	divsd	xmm0, qword ptr [rip + LCPI0_6]
	.loc	1 18 30                         ## part2_3.c:18:30
	addsd	xmm0, xmm1
Ltmp135:
	##DEBUG_VALUE: main:t1 <- $xmm0
	.loc	1 95 27 is_stmt 1               ## part2_3.c:95:27
	subsd	xmm0, qword ptr [rbp - 80]      ## 8-byte Folded Reload
Ltmp136:
	##DEBUG_VALUE: main:time_simd <- $xmm0
	.loc	1 0 27 is_stmt 0                ## part2_3.c:0:27
	movsd	qword ptr [rbp - 80], xmm0      ## 8-byte Spill
	.loc	1 96 5 is_stmt 1                ## part2_3.c:96:5
	lea	rdi, [rip + L_.str.2]
Ltmp137:
	##DEBUG_VALUE: main:time_simd <- [DW_OP_constu 80, DW_OP_minus] [$rbp+0]
	mov	al, 1
	call	_printf
Ltmp138:
	.loc	1 0 5 is_stmt 0                 ## part2_3.c:0:5
	movsd	xmm0, qword ptr [rbp - 128]     ## 8-byte Reload
                                        ## xmm0 = mem[0],zero
	.loc	1 97 43 is_stmt 1               ## part2_3.c:97:43
	divsd	xmm0, qword ptr [rbp - 80]      ## 8-byte Folded Reload
	.loc	1 97 5 is_stmt 0                ## part2_3.c:97:5
	lea	rdi, [rip + L_.str.3]
	mov	al, 1
	call	_printf
Ltmp139:
	.loc	1 0 5                           ## part2_3.c:0:5
	xor	eax, eax
	jmp	LBB0_24
Ltmp140:
Lfunc_end0:
	.cfi_endproc
	.file	6 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_types" "_timespec.h"
	.file	7 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/malloc" "_malloc.h"
	.file	8 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_stdlib.h"
	.file	9 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_stdio.h"
	.file	10 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys" "_types.h"
	.file	11 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include" "_printf.h"
                                        ## -- End function
	.section	__TEXT,__cstring,cstring_literals
L_.str:                                 ## @.str
	.asciz	"loop_unroll_simd_mimo correctness"

L_.str.1:                               ## @.str.1
	.asciz	"naive_mimo: %f s\n"

L_.str.2:                               ## @.str.2
	.asciz	"loop_unroll_simd_mimo: %f s\n"

L_.str.3:                               ## @.str.3
	.asciz	"Speedup: %.2fx\n"

L_.str.4:                               ## @.str.4
	.asciz	"%s FAILED at idx %d: ref=%f out=%f\n"

L_.str.5:                               ## @.str.5
	.asciz	"%s: PASS\n"

	.section	__DWARF,__debug_loc,regular,debug
Lsection_debug_loc:
Ldebug_loc0:
.set Lset0, Ltmp3-Lfunc_begin0
	.quad	Lset0
.set Lset1, Ltmp96-Lfunc_begin0
	.quad	Lset1
	.short	1                               ## Loc expr size
	.byte	83                              ## DW_OP_reg3
.set Lset2, Ltmp98-Lfunc_begin0
	.quad	Lset2
.set Lset3, Lfunc_end0-Lfunc_begin0
	.quad	Lset3
	.short	1                               ## Loc expr size
	.byte	83                              ## DW_OP_reg3
	.quad	0
	.quad	0
Ldebug_loc1:
.set Lset4, Ltmp5-Lfunc_begin0
	.quad	Lset4
.set Lset5, Lfunc_end0-Lfunc_begin0
	.quad	Lset5
	.short	3                               ## Loc expr size
	.byte	118                             ## DW_OP_breg6
	.byte	144                             ## -112
	.byte	127                             ## 
	.quad	0
	.quad	0
Ldebug_loc2:
.set Lset6, Ltmp7-Lfunc_begin0
	.quad	Lset6
.set Lset7, Ltmp97-Lfunc_begin0
	.quad	Lset7
	.short	1                               ## Loc expr size
	.byte	95                              ## DW_OP_reg15
.set Lset8, Ltmp98-Lfunc_begin0
	.quad	Lset8
.set Lset9, Lfunc_end0-Lfunc_begin0
	.quad	Lset9
	.short	1                               ## Loc expr size
	.byte	95                              ## DW_OP_reg15
	.quad	0
	.quad	0
Ldebug_loc3:
.set Lset10, Ltmp9-Lfunc_begin0
	.quad	Lset10
.set Lset11, Lfunc_end0-Lfunc_begin0
	.quad	Lset11
	.short	3                               ## Loc expr size
	.byte	118                             ## DW_OP_breg6
	.byte	152                             ## -232
	.byte	126                             ## 
	.quad	0
	.quad	0
Ldebug_loc4:
.set Lset12, Ltmp14-Lfunc_begin0
	.quad	Lset12
.set Lset13, Ltmp16-Lfunc_begin0
	.quad	Lset13
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	0                               ## 0
	.byte	159                             ## DW_OP_stack_value
.set Lset14, Ltmp16-Lfunc_begin0
	.quad	Lset14
.set Lset15, Ltmp18-Lfunc_begin0
	.quad	Lset15
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	1                               ## 1
	.byte	159                             ## DW_OP_stack_value
.set Lset16, Ltmp18-Lfunc_begin0
	.quad	Lset16
.set Lset17, Ltmp20-Lfunc_begin0
	.quad	Lset17
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	2                               ## 2
	.byte	159                             ## DW_OP_stack_value
.set Lset18, Ltmp20-Lfunc_begin0
	.quad	Lset18
.set Lset19, Ltmp22-Lfunc_begin0
	.quad	Lset19
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	3                               ## 3
	.byte	159                             ## DW_OP_stack_value
.set Lset20, Ltmp22-Lfunc_begin0
	.quad	Lset20
.set Lset21, Ltmp24-Lfunc_begin0
	.quad	Lset21
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	4                               ## 4
	.byte	159                             ## DW_OP_stack_value
.set Lset22, Ltmp24-Lfunc_begin0
	.quad	Lset22
.set Lset23, Ltmp26-Lfunc_begin0
	.quad	Lset23
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	5                               ## 5
	.byte	159                             ## DW_OP_stack_value
.set Lset24, Ltmp26-Lfunc_begin0
	.quad	Lset24
.set Lset25, Ltmp28-Lfunc_begin0
	.quad	Lset25
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	6                               ## 6
	.byte	159                             ## DW_OP_stack_value
.set Lset26, Ltmp28-Lfunc_begin0
	.quad	Lset26
.set Lset27, Ltmp30-Lfunc_begin0
	.quad	Lset27
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	7                               ## 7
	.byte	159                             ## DW_OP_stack_value
.set Lset28, Ltmp30-Lfunc_begin0
	.quad	Lset28
.set Lset29, Ltmp32-Lfunc_begin0
	.quad	Lset29
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	8                               ## 8
	.byte	159                             ## DW_OP_stack_value
.set Lset30, Ltmp32-Lfunc_begin0
	.quad	Lset30
.set Lset31, Ltmp34-Lfunc_begin0
	.quad	Lset31
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	9                               ## 9
	.byte	159                             ## DW_OP_stack_value
.set Lset32, Ltmp34-Lfunc_begin0
	.quad	Lset32
.set Lset33, Ltmp36-Lfunc_begin0
	.quad	Lset33
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	10                              ## 10
	.byte	159                             ## DW_OP_stack_value
.set Lset34, Ltmp36-Lfunc_begin0
	.quad	Lset34
.set Lset35, Ltmp38-Lfunc_begin0
	.quad	Lset35
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	11                              ## 11
	.byte	159                             ## DW_OP_stack_value
.set Lset36, Ltmp38-Lfunc_begin0
	.quad	Lset36
.set Lset37, Ltmp40-Lfunc_begin0
	.quad	Lset37
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	12                              ## 12
	.byte	159                             ## DW_OP_stack_value
.set Lset38, Ltmp40-Lfunc_begin0
	.quad	Lset38
.set Lset39, Ltmp42-Lfunc_begin0
	.quad	Lset39
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	13                              ## 13
	.byte	159                             ## DW_OP_stack_value
.set Lset40, Ltmp42-Lfunc_begin0
	.quad	Lset40
.set Lset41, Ltmp44-Lfunc_begin0
	.quad	Lset41
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	14                              ## 14
	.byte	159                             ## DW_OP_stack_value
.set Lset42, Ltmp44-Lfunc_begin0
	.quad	Lset42
.set Lset43, Ltmp46-Lfunc_begin0
	.quad	Lset43
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	15                              ## 15
	.byte	159                             ## DW_OP_stack_value
.set Lset44, Ltmp46-Lfunc_begin0
	.quad	Lset44
.set Lset45, Ltmp47-Lfunc_begin0
	.quad	Lset45
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	16                              ## 16
	.byte	159                             ## DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc5:
.set Lset46, Ltmp50-Lfunc_begin0
	.quad	Lset46
.set Lset47, Ltmp52-Lfunc_begin0
	.quad	Lset47
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	0                               ## 0
	.byte	159                             ## DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc6:
.set Lset48, Ltmp53-Lfunc_begin0
	.quad	Lset48
.set Lset49, Ltmp58-Lfunc_begin0
	.quad	Lset49
	.short	1                               ## Loc expr size
	.byte	80                              ## DW_OP_reg0
	.quad	0
	.quad	0
Ldebug_loc7:
.set Lset50, Ltmp54-Lfunc_begin0
	.quad	Lset50
.set Lset51, Ltmp69-Lfunc_begin0
	.quad	Lset51
	.short	1                               ## Loc expr size
	.byte	101                             ## DW_OP_reg21
	.quad	0
	.quad	0
Ldebug_loc8:
.set Lset52, Ltmp55-Lfunc_begin0
	.quad	Lset52
.set Lset53, Ltmp69-Lfunc_begin0
	.quad	Lset53
	.short	1                               ## Loc expr size
	.byte	102                             ## DW_OP_reg22
	.quad	0
	.quad	0
Ldebug_loc9:
.set Lset54, Ltmp56-Lfunc_begin0
	.quad	Lset54
.set Lset55, Ltmp69-Lfunc_begin0
	.quad	Lset55
	.short	1                               ## Loc expr size
	.byte	103                             ## DW_OP_reg23
	.quad	0
	.quad	0
Ldebug_loc10:
.set Lset56, Ltmp57-Lfunc_begin0
	.quad	Lset56
.set Lset57, Ltmp69-Lfunc_begin0
	.quad	Lset57
	.short	1                               ## Loc expr size
	.byte	104                             ## DW_OP_reg24
	.quad	0
	.quad	0
Ldebug_loc11:
.set Lset58, Ltmp58-Lfunc_begin0
	.quad	Lset58
.set Lset59, Ltmp66-Lfunc_begin0
	.quad	Lset59
	.short	6                               ## Loc expr size
	.byte	112                             ## DW_OP_breg0
	.byte	0                               ## 0
	.byte	17                              ## DW_OP_consts
	.byte	16                              ## 16
	.byte	27                              ## DW_OP_div
	.byte	159                             ## DW_OP_stack_value
.set Lset60, Ltmp66-Lfunc_begin0
	.quad	Lset60
.set Lset61, Ltmp67-Lfunc_begin0
	.quad	Lset61
	.short	9                               ## Loc expr size
	.byte	112                             ## DW_OP_breg0
	.byte	0                               ## 0
	.byte	17                              ## DW_OP_consts
	.byte	16                              ## 16
	.byte	27                              ## DW_OP_div
	.byte	17                              ## DW_OP_consts
	.byte	1                               ## 1
	.byte	34                              ## DW_OP_plus
	.byte	159                             ## DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc12:
.set Lset62, Ltmp59-Lfunc_begin0
	.quad	Lset62
.set Lset63, Ltmp69-Lfunc_begin0
	.quad	Lset63
	.short	1                               ## Loc expr size
	.byte	97                              ## DW_OP_reg17
	.quad	0
	.quad	0
Ldebug_loc13:
.set Lset64, Ltmp60-Lfunc_begin0
	.quad	Lset64
.set Lset65, Ltmp61-Lfunc_begin0
	.quad	Lset65
	.short	1                               ## Loc expr size
	.byte	98                              ## DW_OP_reg18
	.quad	0
	.quad	0
Ldebug_loc14:
.set Lset66, Ltmp61-Lfunc_begin0
	.quad	Lset66
.set Lset67, Ltmp69-Lfunc_begin0
	.quad	Lset67
	.short	1                               ## Loc expr size
	.byte	98                              ## DW_OP_reg18
	.quad	0
	.quad	0
Ldebug_loc15:
.set Lset68, Ltmp62-Lfunc_begin0
	.quad	Lset68
.set Lset69, Ltmp69-Lfunc_begin0
	.quad	Lset69
	.short	1                               ## Loc expr size
	.byte	99                              ## DW_OP_reg19
	.quad	0
	.quad	0
Ldebug_loc16:
.set Lset70, Ltmp63-Lfunc_begin0
	.quad	Lset70
.set Lset71, Ltmp64-Lfunc_begin0
	.quad	Lset71
	.short	1                               ## Loc expr size
	.byte	100                             ## DW_OP_reg20
	.quad	0
	.quad	0
Ldebug_loc17:
.set Lset72, Ltmp64-Lfunc_begin0
	.quad	Lset72
.set Lset73, Ltmp65-Lfunc_begin0
	.quad	Lset73
	.short	1                               ## Loc expr size
	.byte	100                             ## DW_OP_reg20
	.quad	0
	.quad	0
Ldebug_loc18:
.set Lset74, Ltmp65-Lfunc_begin0
	.quad	Lset74
.set Lset75, Ltmp69-Lfunc_begin0
	.quad	Lset75
	.short	1                               ## Loc expr size
	.byte	100                             ## DW_OP_reg20
	.quad	0
	.quad	0
Ldebug_loc19:
.set Lset76, Ltmp69-Lfunc_begin0
	.quad	Lset76
.set Lset77, Ltmp95-Lfunc_begin0
	.quad	Lset77
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	0                               ## 0
	.byte	159                             ## DW_OP_stack_value
.set Lset78, Ltmp98-Lfunc_begin0
	.quad	Lset78
.set Lset79, Lfunc_end0-Lfunc_begin0
	.quad	Lset79
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	0                               ## 0
	.byte	159                             ## DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc20:
.set Lset80, Ltmp69-Lfunc_begin0
	.quad	Lset80
.set Lset81, Ltmp95-Lfunc_begin0
	.quad	Lset81
	.short	1                               ## Loc expr size
	.byte	95                              ## DW_OP_reg15
.set Lset82, Ltmp98-Lfunc_begin0
	.quad	Lset82
.set Lset83, Ltmp105-Lfunc_begin0
	.quad	Lset83
	.short	1                               ## Loc expr size
	.byte	95                              ## DW_OP_reg15
	.quad	0
	.quad	0
Ldebug_loc21:
.set Lset84, Ltmp69-Lfunc_begin0
	.quad	Lset84
.set Lset85, Ltmp95-Lfunc_begin0
	.quad	Lset85
	.short	1                               ## Loc expr size
	.byte	92                              ## DW_OP_reg12
.set Lset86, Ltmp98-Lfunc_begin0
	.quad	Lset86
.set Lset87, Ltmp105-Lfunc_begin0
	.quad	Lset87
	.short	1                               ## Loc expr size
	.byte	92                              ## DW_OP_reg12
	.quad	0
	.quad	0
Ldebug_loc22:
.set Lset88, Ltmp69-Lfunc_begin0
	.quad	Lset88
.set Lset89, Ltmp95-Lfunc_begin0
	.quad	Lset89
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	3                               ## 3
	.byte	159                             ## DW_OP_stack_value
.set Lset90, Ltmp98-Lfunc_begin0
	.quad	Lset90
.set Lset91, Ltmp105-Lfunc_begin0
	.quad	Lset91
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	3                               ## 3
	.byte	159                             ## DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc23:
.set Lset92, Ltmp69-Lfunc_begin0
	.quad	Lset92
.set Lset93, Ltmp71-Lfunc_begin0
	.quad	Lset93
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	0                               ## 0
	.byte	159                             ## DW_OP_stack_value
.set Lset94, Ltmp71-Lfunc_begin0
	.quad	Lset94
.set Lset95, Ltmp73-Lfunc_begin0
	.quad	Lset95
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	1                               ## 1
	.byte	159                             ## DW_OP_stack_value
.set Lset96, Ltmp73-Lfunc_begin0
	.quad	Lset96
.set Lset97, Ltmp75-Lfunc_begin0
	.quad	Lset97
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	2                               ## 2
	.byte	159                             ## DW_OP_stack_value
.set Lset98, Ltmp75-Lfunc_begin0
	.quad	Lset98
.set Lset99, Ltmp77-Lfunc_begin0
	.quad	Lset99
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	3                               ## 3
	.byte	159                             ## DW_OP_stack_value
.set Lset100, Ltmp77-Lfunc_begin0
	.quad	Lset100
.set Lset101, Ltmp79-Lfunc_begin0
	.quad	Lset101
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	4                               ## 4
	.byte	159                             ## DW_OP_stack_value
.set Lset102, Ltmp79-Lfunc_begin0
	.quad	Lset102
.set Lset103, Ltmp81-Lfunc_begin0
	.quad	Lset103
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	5                               ## 5
	.byte	159                             ## DW_OP_stack_value
.set Lset104, Ltmp81-Lfunc_begin0
	.quad	Lset104
.set Lset105, Ltmp83-Lfunc_begin0
	.quad	Lset105
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	6                               ## 6
	.byte	159                             ## DW_OP_stack_value
.set Lset106, Ltmp83-Lfunc_begin0
	.quad	Lset106
.set Lset107, Ltmp85-Lfunc_begin0
	.quad	Lset107
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	7                               ## 7
	.byte	159                             ## DW_OP_stack_value
.set Lset108, Ltmp85-Lfunc_begin0
	.quad	Lset108
.set Lset109, Ltmp87-Lfunc_begin0
	.quad	Lset109
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	8                               ## 8
	.byte	159                             ## DW_OP_stack_value
.set Lset110, Ltmp87-Lfunc_begin0
	.quad	Lset110
.set Lset111, Ltmp89-Lfunc_begin0
	.quad	Lset111
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	9                               ## 9
	.byte	159                             ## DW_OP_stack_value
.set Lset112, Ltmp89-Lfunc_begin0
	.quad	Lset112
.set Lset113, Ltmp91-Lfunc_begin0
	.quad	Lset113
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	10                              ## 10
	.byte	159                             ## DW_OP_stack_value
.set Lset114, Ltmp91-Lfunc_begin0
	.quad	Lset114
.set Lset115, Ltmp93-Lfunc_begin0
	.quad	Lset115
	.short	3                               ## Loc expr size
	.byte	17                              ## DW_OP_consts
	.byte	11                              ## 11
	.byte	159                             ## DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc24:
.set Lset116, Ltmp110-Lfunc_begin0
	.quad	Lset116
.set Lset117, Ltmp131-Lfunc_begin0
	.quad	Lset117
	.short	3                               ## Loc expr size
	.byte	118                             ## DW_OP_breg6
	.byte	168                             ## -88
	.byte	127                             ## 
.set Lset118, Ltmp131-Lfunc_begin0
	.quad	Lset118
.set Lset119, Ltmp132-Lfunc_begin0
	.quad	Lset119
	.short	1                               ## Loc expr size
	.byte	105                             ## DW_OP_reg25
.set Lset120, Ltmp132-Lfunc_begin0
	.quad	Lset120
.set Lset121, Lfunc_end0-Lfunc_begin0
	.quad	Lset121
	.short	3                               ## Loc expr size
	.byte	118                             ## DW_OP_breg6
	.byte	176                             ## -80
	.byte	127                             ## 
	.quad	0
	.quad	0
Ldebug_loc25:
.set Lset122, Ltmp113-Lfunc_begin0
	.quad	Lset122
.set Lset123, Ltmp114-Lfunc_begin0
	.quad	Lset123
	.short	1                               ## Loc expr size
	.byte	97                              ## DW_OP_reg17
.set Lset124, Ltmp135-Lfunc_begin0
	.quad	Lset124
.set Lset125, Ltmp136-Lfunc_begin0
	.quad	Lset125
	.short	1                               ## Loc expr size
	.byte	97                              ## DW_OP_reg17
	.quad	0
	.quad	0
Ldebug_loc26:
.set Lset126, Ltmp114-Lfunc_begin0
	.quad	Lset126
.set Lset127, Ltmp115-Lfunc_begin0
	.quad	Lset127
	.short	1                               ## Loc expr size
	.byte	97                              ## DW_OP_reg17
.set Lset128, Ltmp115-Lfunc_begin0
	.quad	Lset128
.set Lset129, Lfunc_end0-Lfunc_begin0
	.quad	Lset129
	.short	3                               ## Loc expr size
	.byte	118                             ## DW_OP_breg6
	.byte	128                             ## -128
	.byte	127                             ## 
	.quad	0
	.quad	0
Ldebug_loc27:
.set Lset130, Ltmp119-Lfunc_begin0
	.quad	Lset130
.set Lset131, Ltmp127-Lfunc_begin0
	.quad	Lset131
	.short	6                               ## Loc expr size
	.byte	114                             ## DW_OP_breg2
	.byte	0                               ## 0
	.byte	17                              ## DW_OP_consts
	.byte	16                              ## 16
	.byte	27                              ## DW_OP_div
	.byte	159                             ## DW_OP_stack_value
.set Lset132, Ltmp127-Lfunc_begin0
	.quad	Lset132
.set Lset133, Ltmp128-Lfunc_begin0
	.quad	Lset133
	.short	9                               ## Loc expr size
	.byte	114                             ## DW_OP_breg2
	.byte	0                               ## 0
	.byte	17                              ## DW_OP_consts
	.byte	16                              ## 16
	.byte	27                              ## DW_OP_div
	.byte	17                              ## DW_OP_consts
	.byte	1                               ## 1
	.byte	34                              ## DW_OP_plus
	.byte	159                             ## DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc28:
.set Lset134, Ltmp120-Lfunc_begin0
	.quad	Lset134
.set Lset135, Ltmp130-Lfunc_begin0
	.quad	Lset135
	.short	1                               ## Loc expr size
	.byte	97                              ## DW_OP_reg17
	.quad	0
	.quad	0
Ldebug_loc29:
.set Lset136, Ltmp121-Lfunc_begin0
	.quad	Lset136
.set Lset137, Ltmp122-Lfunc_begin0
	.quad	Lset137
	.short	1                               ## Loc expr size
	.byte	98                              ## DW_OP_reg18
	.quad	0
	.quad	0
Ldebug_loc30:
.set Lset138, Ltmp122-Lfunc_begin0
	.quad	Lset138
.set Lset139, Ltmp130-Lfunc_begin0
	.quad	Lset139
	.short	1                               ## Loc expr size
	.byte	98                              ## DW_OP_reg18
	.quad	0
	.quad	0
Ldebug_loc31:
.set Lset140, Ltmp123-Lfunc_begin0
	.quad	Lset140
.set Lset141, Ltmp130-Lfunc_begin0
	.quad	Lset141
	.short	1                               ## Loc expr size
	.byte	99                              ## DW_OP_reg19
	.quad	0
	.quad	0
Ldebug_loc32:
.set Lset142, Ltmp124-Lfunc_begin0
	.quad	Lset142
.set Lset143, Ltmp125-Lfunc_begin0
	.quad	Lset143
	.short	1                               ## Loc expr size
	.byte	100                             ## DW_OP_reg20
	.quad	0
	.quad	0
Ldebug_loc33:
.set Lset144, Ltmp125-Lfunc_begin0
	.quad	Lset144
.set Lset145, Ltmp126-Lfunc_begin0
	.quad	Lset145
	.short	1                               ## Loc expr size
	.byte	100                             ## DW_OP_reg20
	.quad	0
	.quad	0
Ldebug_loc34:
.set Lset146, Ltmp126-Lfunc_begin0
	.quad	Lset146
.set Lset147, Ltmp130-Lfunc_begin0
	.quad	Lset147
	.short	1                               ## Loc expr size
	.byte	100                             ## DW_OP_reg20
	.quad	0
	.quad	0
Ldebug_loc35:
.set Lset148, Ltmp136-Lfunc_begin0
	.quad	Lset148
.set Lset149, Ltmp137-Lfunc_begin0
	.quad	Lset149
	.short	1                               ## Loc expr size
	.byte	97                              ## DW_OP_reg17
.set Lset150, Ltmp137-Lfunc_begin0
	.quad	Lset150
.set Lset151, Lfunc_end0-Lfunc_begin0
	.quad	Lset151
	.short	3                               ## Loc expr size
	.byte	118                             ## DW_OP_breg6
	.byte	176                             ## -80
	.byte	127                             ## 
	.quad	0
	.quad	0
	.section	__DWARF,__debug_abbrev,regular,debug
Lsection_abbrev:
	.byte	1                               ## Abbreviation Code
	.byte	17                              ## DW_TAG_compile_unit
	.byte	1                               ## DW_CHILDREN_yes
	.byte	37                              ## DW_AT_producer
	.byte	14                              ## DW_FORM_strp
	.byte	19                              ## DW_AT_language
	.byte	5                               ## DW_FORM_data2
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.ascii	"\202|"                         ## DW_AT_LLVM_sysroot
	.byte	14                              ## DW_FORM_strp
	.ascii	"\357\177"                      ## DW_AT_APPLE_sdk
	.byte	14                              ## DW_FORM_strp
	.byte	16                              ## DW_AT_stmt_list
	.byte	23                              ## DW_FORM_sec_offset
	.byte	27                              ## DW_AT_comp_dir
	.byte	14                              ## DW_FORM_strp
	.ascii	"\341\177"                      ## DW_AT_APPLE_optimized
	.byte	25                              ## DW_FORM_flag_present
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	2                               ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	2                               ## DW_AT_location
	.byte	24                              ## DW_FORM_exprloc
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	3                               ## Abbreviation Code
	.byte	1                               ## DW_TAG_array_type
	.byte	1                               ## DW_CHILDREN_yes
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	4                               ## Abbreviation Code
	.byte	33                              ## DW_TAG_subrange_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	55                              ## DW_AT_count
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	5                               ## Abbreviation Code
	.byte	36                              ## DW_TAG_base_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	62                              ## DW_AT_encoding
	.byte	11                              ## DW_FORM_data1
	.byte	11                              ## DW_AT_byte_size
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	6                               ## Abbreviation Code
	.byte	36                              ## DW_TAG_base_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	11                              ## DW_AT_byte_size
	.byte	11                              ## DW_FORM_data1
	.byte	62                              ## DW_AT_encoding
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	7                               ## Abbreviation Code
	.byte	4                               ## DW_TAG_enumeration_type
	.byte	1                               ## DW_CHILDREN_yes
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	11                              ## DW_AT_byte_size
	.byte	11                              ## DW_FORM_data1
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	8                               ## Abbreviation Code
	.byte	40                              ## DW_TAG_enumerator
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	28                              ## DW_AT_const_value
	.byte	15                              ## DW_FORM_udata
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	9                               ## Abbreviation Code
	.byte	22                              ## DW_TAG_typedef
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	10                              ## Abbreviation Code
	.byte	15                              ## DW_TAG_pointer_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	11                              ## Abbreviation Code
	.byte	38                              ## DW_TAG_const_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	12                              ## Abbreviation Code
	.byte	19                              ## DW_TAG_structure_type
	.byte	1                               ## DW_CHILDREN_yes
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	11                              ## DW_AT_byte_size
	.byte	11                              ## DW_FORM_data1
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	5                               ## DW_FORM_data2
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	13                              ## Abbreviation Code
	.byte	13                              ## DW_TAG_member
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	5                               ## DW_FORM_data2
	.ascii	"\210\001"                      ## DW_AT_alignment
	.byte	15                              ## DW_FORM_udata
	.byte	56                              ## DW_AT_data_member_location
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	14                              ## Abbreviation Code
	.byte	1                               ## DW_TAG_array_type
	.byte	1                               ## DW_CHILDREN_yes
	.ascii	"\207B"                         ## DW_AT_GNU_vector
	.byte	25                              ## DW_FORM_flag_present
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	15                              ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	1                               ## DW_CHILDREN_yes
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.ascii	"\341\177"                      ## DW_AT_APPLE_optimized
	.byte	25                              ## DW_FORM_flag_present
	.byte	32                              ## DW_AT_inline
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	16                              ## Abbreviation Code
	.byte	5                               ## DW_TAG_formal_parameter
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	17                              ## Abbreviation Code
	.byte	11                              ## DW_TAG_lexical_block
	.byte	1                               ## DW_CHILDREN_yes
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	18                              ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	19                              ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	1                               ## DW_CHILDREN_yes
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.ascii	"\341\177"                      ## DW_AT_APPLE_optimized
	.byte	25                              ## DW_FORM_flag_present
	.byte	32                              ## DW_AT_inline
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	20                              ## Abbreviation Code
	.byte	19                              ## DW_TAG_structure_type
	.byte	1                               ## DW_CHILDREN_yes
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	11                              ## DW_AT_byte_size
	.byte	11                              ## DW_FORM_data1
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	21                              ## Abbreviation Code
	.byte	13                              ## DW_TAG_member
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	56                              ## DW_AT_data_member_location
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	22                              ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	1                               ## DW_CHILDREN_yes
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	64                              ## DW_AT_frame_base
	.byte	24                              ## DW_FORM_exprloc
	.byte	122                             ## DW_AT_call_all_calls
	.byte	25                              ## DW_FORM_flag_present
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	63                              ## DW_AT_external
	.byte	25                              ## DW_FORM_flag_present
	.ascii	"\341\177"                      ## DW_AT_APPLE_optimized
	.byte	25                              ## DW_FORM_flag_present
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	23                              ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	28                              ## DW_AT_const_value
	.byte	13                              ## DW_FORM_sdata
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	24                              ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	23                              ## DW_FORM_sec_offset
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	25                              ## Abbreviation Code
	.byte	11                              ## DW_TAG_lexical_block
	.byte	1                               ## DW_CHILDREN_yes
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	26                              ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	24                              ## DW_FORM_exprloc
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	27                              ## Abbreviation Code
	.byte	29                              ## DW_TAG_inlined_subroutine
	.byte	1                               ## DW_CHILDREN_yes
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	88                              ## DW_AT_call_file
	.byte	11                              ## DW_FORM_data1
	.byte	89                              ## DW_AT_call_line
	.byte	11                              ## DW_FORM_data1
	.byte	87                              ## DW_AT_call_column
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	28                              ## Abbreviation Code
	.byte	5                               ## DW_TAG_formal_parameter
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	24                              ## DW_FORM_exprloc
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	29                              ## Abbreviation Code
	.byte	5                               ## DW_TAG_formal_parameter
	.byte	0                               ## DW_CHILDREN_no
	.byte	28                              ## DW_AT_const_value
	.byte	13                              ## DW_FORM_sdata
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	30                              ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	28                              ## DW_AT_const_value
	.byte	13                              ## DW_FORM_sdata
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	31                              ## Abbreviation Code
	.byte	5                               ## DW_TAG_formal_parameter
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	23                              ## DW_FORM_sec_offset
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	32                              ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	23                              ## DW_FORM_sec_offset
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	33                              ## Abbreviation Code
	.byte	52                              ## DW_TAG_variable
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	24                              ## DW_FORM_exprloc
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	34                              ## Abbreviation Code
	.byte	29                              ## DW_TAG_inlined_subroutine
	.byte	1                               ## DW_CHILDREN_yes
	.byte	49                              ## DW_AT_abstract_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	85                              ## DW_AT_ranges
	.byte	23                              ## DW_FORM_sec_offset
	.byte	88                              ## DW_AT_call_file
	.byte	11                              ## DW_FORM_data1
	.byte	89                              ## DW_AT_call_line
	.byte	11                              ## DW_FORM_data1
	.byte	87                              ## DW_AT_call_column
	.byte	11                              ## DW_FORM_data1
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	35                              ## Abbreviation Code
	.byte	72                              ## DW_TAG_call_site
	.byte	1                               ## DW_CHILDREN_yes
	.byte	127                             ## DW_AT_call_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	125                             ## DW_AT_call_return_pc
	.byte	1                               ## DW_FORM_addr
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	36                              ## Abbreviation Code
	.byte	73                              ## DW_TAG_call_site_parameter
	.byte	0                               ## DW_CHILDREN_no
	.byte	2                               ## DW_AT_location
	.byte	24                              ## DW_FORM_exprloc
	.byte	126                             ## DW_AT_call_value
	.byte	24                              ## DW_FORM_exprloc
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	37                              ## Abbreviation Code
	.byte	72                              ## DW_TAG_call_site
	.byte	0                               ## DW_CHILDREN_no
	.byte	127                             ## DW_AT_call_origin
	.byte	19                              ## DW_FORM_ref4
	.byte	125                             ## DW_AT_call_return_pc
	.byte	1                               ## DW_FORM_addr
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	38                              ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	1                               ## DW_CHILDREN_yes
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	60                              ## DW_AT_declaration
	.byte	25                              ## DW_FORM_flag_present
	.byte	63                              ## DW_AT_external
	.byte	25                              ## DW_FORM_flag_present
	.ascii	"\341\177"                      ## DW_AT_APPLE_optimized
	.byte	25                              ## DW_FORM_flag_present
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	39                              ## Abbreviation Code
	.byte	5                               ## DW_TAG_formal_parameter
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	40                              ## Abbreviation Code
	.byte	15                              ## DW_TAG_pointer_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	41                              ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	60                              ## DW_AT_declaration
	.byte	25                              ## DW_FORM_flag_present
	.byte	63                              ## DW_AT_external
	.byte	25                              ## DW_FORM_flag_present
	.ascii	"\341\177"                      ## DW_AT_APPLE_optimized
	.byte	25                              ## DW_FORM_flag_present
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	42                              ## Abbreviation Code
	.byte	24                              ## DW_TAG_unspecified_parameters
	.byte	0                               ## DW_CHILDREN_no
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	43                              ## Abbreviation Code
	.byte	55                              ## DW_TAG_restrict_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	44                              ## Abbreviation Code
	.byte	21                              ## DW_TAG_subroutine_type
	.byte	1                               ## DW_CHILDREN_yes
	.byte	73                              ## DW_AT_type
	.byte	19                              ## DW_FORM_ref4
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	45                              ## Abbreviation Code
	.byte	19                              ## DW_TAG_structure_type
	.byte	0                               ## DW_CHILDREN_no
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	60                              ## DW_AT_declaration
	.byte	25                              ## DW_FORM_flag_present
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	0                               ## EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
.set Lset152, Ldebug_info_end0-Ldebug_info_start0 ## Length of Unit
	.long	Lset152
Ldebug_info_start0:
	.short	4                               ## DWARF version number
.set Lset153, Lsection_abbrev-Lsection_abbrev ## Offset Into Abbrev. Section
	.long	Lset153
	.byte	8                               ## Address Size (in bytes)
	.byte	1                               ## Abbrev [1] 0xb:0xb97 DW_TAG_compile_unit
	.long	0                               ## DW_AT_producer
	.short	29                              ## DW_AT_language
	.long	47                              ## DW_AT_name
	.long	57                              ## DW_AT_LLVM_sysroot
	.long	109                             ## DW_AT_APPLE_sdk
.set Lset154, Lline_table_start0-Lsection_line ## DW_AT_stmt_list
	.long	Lset154
	.long	120                             ## DW_AT_comp_dir
                                        ## DW_AT_APPLE_optimized
	.quad	Lfunc_begin0                    ## DW_AT_low_pc
.set Lset155, Lfunc_end0-Lfunc_begin0   ## DW_AT_high_pc
	.long	Lset155
	.byte	2                               ## Abbrev [2] 0x32:0x11 DW_TAG_variable
	.long	67                              ## DW_AT_type
	.byte	1                               ## DW_AT_decl_file
	.byte	83                              ## DW_AT_decl_line
	.byte	9                               ## DW_AT_location
	.byte	3
	.quad	L_.str
	.byte	3                               ## Abbrev [3] 0x43:0xc DW_TAG_array_type
	.long	79                              ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0x48:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	34                              ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	5                               ## Abbrev [5] 0x4f:0x7 DW_TAG_base_type
	.long	191                             ## DW_AT_name
	.byte	6                               ## DW_AT_encoding
	.byte	1                               ## DW_AT_byte_size
	.byte	6                               ## Abbrev [6] 0x56:0x7 DW_TAG_base_type
	.long	196                             ## DW_AT_name
	.byte	8                               ## DW_AT_byte_size
	.byte	7                               ## DW_AT_encoding
	.byte	2                               ## Abbrev [2] 0x5d:0x11 DW_TAG_variable
	.long	110                             ## DW_AT_type
	.byte	1                               ## DW_AT_decl_file
	.byte	90                              ## DW_AT_decl_line
	.byte	9                               ## DW_AT_location
	.byte	3
	.quad	L_.str.1
	.byte	3                               ## Abbrev [3] 0x6e:0xc DW_TAG_array_type
	.long	79                              ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0x73:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	18                              ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	2                               ## Abbrev [2] 0x7a:0x11 DW_TAG_variable
	.long	139                             ## DW_AT_type
	.byte	1                               ## DW_AT_decl_file
	.byte	96                              ## DW_AT_decl_line
	.byte	9                               ## DW_AT_location
	.byte	3
	.quad	L_.str.2
	.byte	3                               ## Abbrev [3] 0x8b:0xc DW_TAG_array_type
	.long	79                              ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0x90:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	29                              ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	2                               ## Abbrev [2] 0x97:0x11 DW_TAG_variable
	.long	168                             ## DW_AT_type
	.byte	1                               ## DW_AT_decl_file
	.byte	97                              ## DW_AT_decl_line
	.byte	9                               ## DW_AT_location
	.byte	3
	.quad	L_.str.3
	.byte	3                               ## Abbrev [3] 0xa8:0xc DW_TAG_array_type
	.long	79                              ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0xad:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	16                              ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	2                               ## Abbrev [2] 0xb4:0x11 DW_TAG_variable
	.long	197                             ## DW_AT_type
	.byte	1                               ## DW_AT_decl_file
	.byte	60                              ## DW_AT_decl_line
	.byte	9                               ## DW_AT_location
	.byte	3
	.quad	L_.str.4
	.byte	3                               ## Abbrev [3] 0xc5:0xc DW_TAG_array_type
	.long	79                              ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0xca:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	36                              ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	2                               ## Abbrev [2] 0xd1:0x11 DW_TAG_variable
	.long	226                             ## DW_AT_type
	.byte	1                               ## DW_AT_decl_file
	.byte	64                              ## DW_AT_decl_line
	.byte	9                               ## DW_AT_location
	.byte	3
	.quad	L_.str.5
	.byte	3                               ## Abbrev [3] 0xe2:0xc DW_TAG_array_type
	.long	79                              ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0xe7:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	10                              ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	7                               ## Abbrev [7] 0xee:0x21 DW_TAG_enumeration_type
	.long	271                             ## DW_AT_type
	.byte	4                               ## DW_AT_byte_size
	.byte	2                               ## DW_AT_decl_file
	.byte	156                             ## DW_AT_decl_line
	.byte	8                               ## Abbrev [8] 0xf6:0x6 DW_TAG_enumerator
	.long	229                             ## DW_AT_name
	.byte	0                               ## DW_AT_const_value
	.byte	8                               ## Abbrev [8] 0xfc:0x6 DW_TAG_enumerator
	.long	245                             ## DW_AT_name
	.byte	6                               ## DW_AT_const_value
	.byte	8                               ## Abbrev [8] 0x102:0x6 DW_TAG_enumerator
	.long	262                             ## DW_AT_name
	.byte	12                              ## DW_AT_const_value
	.byte	8                               ## Abbrev [8] 0x108:0x6 DW_TAG_enumerator
	.long	288                             ## DW_AT_name
	.byte	16                              ## DW_AT_const_value
	.byte	0                               ## End Of Children Mark
	.byte	5                               ## Abbrev [5] 0x10f:0x7 DW_TAG_base_type
	.long	216                             ## DW_AT_name
	.byte	7                               ## DW_AT_encoding
	.byte	4                               ## DW_AT_byte_size
	.byte	9                               ## Abbrev [9] 0x116:0xb DW_TAG_typedef
	.long	289                             ## DW_AT_type
	.long	313                             ## DW_AT_name
	.byte	4                               ## DW_AT_decl_file
	.byte	50                              ## DW_AT_decl_line
	.byte	9                               ## Abbrev [9] 0x121:0xb DW_TAG_typedef
	.long	300                             ## DW_AT_type
	.long	320                             ## DW_AT_name
	.byte	3                               ## DW_AT_decl_file
	.byte	111                             ## DW_AT_decl_line
	.byte	5                               ## Abbrev [5] 0x12c:0x7 DW_TAG_base_type
	.long	336                             ## DW_AT_name
	.byte	7                               ## DW_AT_encoding
	.byte	8                               ## DW_AT_byte_size
	.byte	5                               ## Abbrev [5] 0x133:0x7 DW_TAG_base_type
	.long	350                             ## DW_AT_name
	.byte	4                               ## DW_AT_encoding
	.byte	4                               ## DW_AT_byte_size
	.byte	10                              ## Abbrev [10] 0x13a:0x5 DW_TAG_pointer_type
	.long	319                             ## DW_AT_type
	.byte	11                              ## Abbrev [11] 0x13f:0x5 DW_TAG_const_type
	.long	324                             ## DW_AT_type
	.byte	12                              ## Abbrev [12] 0x144:0x18 DW_TAG_structure_type
	.long	356                             ## DW_AT_name
	.byte	16                              ## DW_AT_byte_size
	.byte	5                               ## DW_AT_decl_file
	.short	1857                            ## DW_AT_decl_line
	.byte	13                              ## Abbrev [13] 0x14d:0xe DW_TAG_member
	.long	367                             ## DW_AT_name
	.long	348                             ## DW_AT_type
	.byte	5                               ## DW_AT_decl_file
	.short	1858                            ## DW_AT_decl_line
	.byte	1                               ## DW_AT_alignment
	.byte	0                               ## DW_AT_data_member_location
	.byte	0                               ## End Of Children Mark
	.byte	9                               ## Abbrev [9] 0x15c:0xb DW_TAG_typedef
	.long	359                             ## DW_AT_type
	.long	371                             ## DW_AT_name
	.byte	5                               ## DW_AT_decl_file
	.byte	23                              ## DW_AT_decl_line
	.byte	14                              ## Abbrev [14] 0x167:0xc DW_TAG_array_type
                                        ## DW_AT_GNU_vector
	.long	307                             ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0x16c:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	4                               ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	9                               ## Abbrev [9] 0x173:0xb DW_TAG_typedef
	.long	359                             ## DW_AT_type
	.long	380                             ## DW_AT_name
	.byte	5                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.byte	9                               ## Abbrev [9] 0x17e:0xb DW_TAG_typedef
	.long	359                             ## DW_AT_type
	.long	387                             ## DW_AT_name
	.byte	5                               ## DW_AT_decl_file
	.byte	20                              ## DW_AT_decl_line
	.byte	10                              ## Abbrev [10] 0x189:0x5 DW_TAG_pointer_type
	.long	398                             ## DW_AT_type
	.byte	12                              ## Abbrev [12] 0x18e:0x18 DW_TAG_structure_type
	.long	394                             ## DW_AT_name
	.byte	16                              ## DW_AT_byte_size
	.byte	5                               ## DW_AT_decl_file
	.short	2100                            ## DW_AT_decl_line
	.byte	13                              ## Abbrev [13] 0x197:0xe DW_TAG_member
	.long	367                             ## DW_AT_name
	.long	348                             ## DW_AT_type
	.byte	5                               ## DW_AT_decl_file
	.short	2101                            ## DW_AT_decl_line
	.byte	1                               ## DW_AT_alignment
	.byte	0                               ## DW_AT_data_member_location
	.byte	0                               ## End Of Children Mark
	.byte	5                               ## Abbrev [5] 0x1a6:0x7 DW_TAG_base_type
	.long	406                             ## DW_AT_name
	.byte	4                               ## DW_AT_encoding
	.byte	8                               ## DW_AT_byte_size
	.byte	15                              ## Abbrev [15] 0x1ad:0x69 DW_TAG_subprogram
	.long	413                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
                                        ## DW_AT_APPLE_optimized
	.byte	1                               ## DW_AT_inline
	.byte	16                              ## Abbrev [16] 0x1b5:0xb DW_TAG_formal_parameter
	.long	424                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	534                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x1c0:0xb DW_TAG_formal_parameter
	.long	431                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	534                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x1cb:0xb DW_TAG_formal_parameter
	.long	438                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	544                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x1d6:0xb DW_TAG_formal_parameter
	.long	446                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x1e1:0x34 DW_TAG_lexical_block
	.byte	18                              ## Abbrev [18] 0x1e2:0xb DW_TAG_variable
	.long	452                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	22                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x1ed:0x27 DW_TAG_lexical_block
	.byte	18                              ## Abbrev [18] 0x1ee:0xb DW_TAG_variable
	.long	454                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	23                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x1f9:0x1a DW_TAG_lexical_block
	.byte	18                              ## Abbrev [18] 0x1fa:0xb DW_TAG_variable
	.long	456                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	24                              ## DW_AT_decl_line
	.long	307                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x205:0xd DW_TAG_lexical_block
	.byte	18                              ## Abbrev [18] 0x206:0xb DW_TAG_variable
	.long	460                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	25                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	10                              ## Abbrev [10] 0x216:0x5 DW_TAG_pointer_type
	.long	539                             ## DW_AT_type
	.byte	11                              ## Abbrev [11] 0x21b:0x5 DW_TAG_const_type
	.long	307                             ## DW_AT_type
	.byte	10                              ## Abbrev [10] 0x220:0x5 DW_TAG_pointer_type
	.long	307                             ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0x225:0x7 DW_TAG_base_type
	.long	448                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	4                               ## DW_AT_byte_size
	.byte	15                              ## Abbrev [15] 0x22c:0xc8 DW_TAG_subprogram
	.long	462                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
                                        ## DW_AT_APPLE_optimized
	.byte	1                               ## DW_AT_inline
	.byte	16                              ## Abbrev [16] 0x234:0xb DW_TAG_formal_parameter
	.long	424                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	534                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x23f:0xb DW_TAG_formal_parameter
	.long	431                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	534                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x24a:0xb DW_TAG_formal_parameter
	.long	438                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	544                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x255:0xb DW_TAG_formal_parameter
	.long	446                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x260:0xb DW_TAG_variable
	.long	484                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	35                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x26b:0xb DW_TAG_variable
	.long	489                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	36                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x276:0xb DW_TAG_variable
	.long	494                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	37                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x281:0xb DW_TAG_variable
	.long	499                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	38                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x28c:0x67 DW_TAG_lexical_block
	.byte	18                              ## Abbrev [18] 0x28d:0xb DW_TAG_variable
	.long	452                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	40                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x298:0x5a DW_TAG_lexical_block
	.byte	18                              ## Abbrev [18] 0x299:0xb DW_TAG_variable
	.long	504                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	41                              ## DW_AT_decl_line
	.long	534                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x2a4:0xb DW_TAG_variable
	.long	507                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	42                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x2af:0xb DW_TAG_variable
	.long	512                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	43                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x2ba:0xb DW_TAG_variable
	.long	517                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	47                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x2c5:0xb DW_TAG_variable
	.long	523                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	44                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x2d0:0xb DW_TAG_variable
	.long	528                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	45                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x2db:0xb DW_TAG_variable
	.long	533                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	48                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	18                              ## Abbrev [18] 0x2e6:0xb DW_TAG_variable
	.long	539                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	49                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	19                              ## Abbrev [19] 0x2f4:0x46 DW_TAG_subprogram
	.long	543                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	549                             ## DW_AT_type
                                        ## DW_AT_APPLE_optimized
	.byte	1                               ## DW_AT_inline
	.byte	16                              ## Abbrev [16] 0x300:0xb DW_TAG_formal_parameter
	.long	555                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	826                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x30b:0xb DW_TAG_formal_parameter
	.long	560                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	534                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x316:0xb DW_TAG_formal_parameter
	.long	539                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	534                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x321:0xb DW_TAG_formal_parameter
	.long	446                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x32c:0xd DW_TAG_lexical_block
	.byte	18                              ## Abbrev [18] 0x32d:0xb DW_TAG_variable
	.long	452                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	58                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	10                              ## Abbrev [10] 0x33a:0x5 DW_TAG_pointer_type
	.long	831                             ## DW_AT_type
	.byte	11                              ## Abbrev [11] 0x33f:0x5 DW_TAG_const_type
	.long	79                              ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x344:0x18 DW_TAG_subprogram
	.long	564                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	15                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	422                             ## DW_AT_type
                                        ## DW_AT_APPLE_optimized
	.byte	1                               ## DW_AT_inline
	.byte	18                              ## Abbrev [18] 0x350:0xb DW_TAG_variable
	.long	572                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	16                              ## DW_AT_decl_line
	.long	860                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	20                              ## Abbrev [20] 0x35c:0x21 DW_TAG_structure_type
	.long	575                             ## DW_AT_name
	.byte	16                              ## DW_AT_byte_size
	.byte	6                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.byte	21                              ## Abbrev [21] 0x364:0xc DW_TAG_member
	.long	584                             ## DW_AT_name
	.long	893                             ## DW_AT_type
	.byte	6                               ## DW_AT_decl_file
	.byte	35                              ## DW_AT_decl_line
	.byte	0                               ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x370:0xc DW_TAG_member
	.long	612                             ## DW_AT_name
	.long	904                             ## DW_AT_type
	.byte	6                               ## DW_AT_decl_file
	.byte	36                              ## DW_AT_decl_line
	.byte	8                               ## DW_AT_data_member_location
	.byte	0                               ## End Of Children Mark
	.byte	9                               ## Abbrev [9] 0x37d:0xb DW_TAG_typedef
	.long	904                             ## DW_AT_type
	.long	591                             ## DW_AT_name
	.byte	3                               ## DW_AT_decl_file
	.byte	143                             ## DW_AT_decl_line
	.byte	5                               ## Abbrev [5] 0x388:0x7 DW_TAG_base_type
	.long	607                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	8                               ## DW_AT_byte_size
	.byte	22                              ## Abbrev [22] 0x38f:0x5b2 DW_TAG_subprogram
	.quad	Lfunc_begin0                    ## DW_AT_low_pc
.set Lset156, Lfunc_end0-Lfunc_begin0   ## DW_AT_high_pc
	.long	Lset156
	.byte	1                               ## DW_AT_frame_base
	.byte	86
                                        ## DW_AT_call_all_calls
	.long	620                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	68                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	549                             ## DW_AT_type
                                        ## DW_AT_external
                                        ## DW_AT_APPLE_optimized
	.byte	23                              ## Abbrev [23] 0x3a8:0xe DW_TAG_variable
	.ascii	"\300\204="                     ## DW_AT_const_value
	.long	446                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	69                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x3b6:0xf DW_TAG_variable
.set Lset157, Ldebug_loc0-Lsection_debug_loc ## DW_AT_location
	.long	Lset157
	.long	424                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	70                              ## DW_AT_decl_line
	.long	544                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x3c5:0xf DW_TAG_variable
.set Lset158, Ldebug_loc1-Lsection_debug_loc ## DW_AT_location
	.long	Lset158
	.long	431                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	71                              ## DW_AT_decl_line
	.long	544                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x3d4:0xf DW_TAG_variable
.set Lset159, Ldebug_loc2-Lsection_debug_loc ## DW_AT_location
	.long	Lset159
	.long	560                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	72                              ## DW_AT_decl_line
	.long	544                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x3e3:0xf DW_TAG_variable
.set Lset160, Ldebug_loc3-Lsection_debug_loc ## DW_AT_location
	.long	Lset160
	.long	539                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	73                              ## DW_AT_decl_line
	.long	544                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x3f2:0xf DW_TAG_variable
.set Lset161, Ldebug_loc19-Lsection_debug_loc ## DW_AT_location
	.long	Lset161
	.long	896                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	82                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x401:0xf DW_TAG_variable
.set Lset162, Ldebug_loc24-Lsection_debug_loc ## DW_AT_location
	.long	Lset162
	.long	903                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	86                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x410:0xf DW_TAG_variable
.set Lset163, Ldebug_loc25-Lsection_debug_loc ## DW_AT_location
	.long	Lset163
	.long	906                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	88                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x41f:0xf DW_TAG_variable
.set Lset164, Ldebug_loc26-Lsection_debug_loc ## DW_AT_location
	.long	Lset164
	.long	909                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	89                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	24                              ## Abbrev [24] 0x42e:0xf DW_TAG_variable
.set Lset165, Ldebug_loc35-Lsection_debug_loc ## DW_AT_location
	.long	Lset165
	.long	920                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	95                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	25                              ## Abbrev [25] 0x43d:0x1b DW_TAG_lexical_block
	.quad	Ltmp10                          ## DW_AT_low_pc
.set Lset166, Ltmp14-Ltmp10             ## DW_AT_high_pc
	.long	Lset166
	.byte	26                              ## Abbrev [26] 0x44a:0xd DW_TAG_variable
	.byte	1                               ## DW_AT_location
	.byte	94
	.long	452                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	75                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	25                              ## Abbrev [25] 0x458:0x1d DW_TAG_lexical_block
	.quad	Ltmp14                          ## DW_AT_low_pc
.set Lset167, Ltmp46-Ltmp14             ## DW_AT_high_pc
	.long	Lset167
	.byte	24                              ## Abbrev [24] 0x465:0xf DW_TAG_variable
.set Lset168, Ldebug_loc4-Lsection_debug_loc ## DW_AT_location
	.long	Lset168
	.long	452                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	76                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	27                              ## Abbrev [27] 0x475:0x48 DW_TAG_inlined_subroutine
	.long	429                             ## DW_AT_abstract_origin
	.quad	Ltmp46                          ## DW_AT_low_pc
.set Lset169, Ltmp50-Ltmp46             ## DW_AT_high_pc
	.long	Lset169
	.byte	1                               ## DW_AT_call_file
	.byte	78                              ## DW_AT_call_line
	.byte	5                               ## DW_AT_call_column
	.byte	28                              ## Abbrev [28] 0x489:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	83
	.long	437                             ## DW_AT_abstract_origin
	.byte	28                              ## Abbrev [28] 0x490:0x9 DW_TAG_formal_parameter
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\220\177"
	.long	448                             ## DW_AT_abstract_origin
	.byte	28                              ## Abbrev [28] 0x499:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	95
	.long	459                             ## DW_AT_abstract_origin
	.byte	29                              ## Abbrev [29] 0x4a0:0x8 DW_TAG_formal_parameter
	.ascii	"\300\204="                     ## DW_AT_const_value
	.long	470                             ## DW_AT_abstract_origin
	.byte	25                              ## Abbrev [25] 0x4a8:0x14 DW_TAG_lexical_block
	.quad	Ltmp46                          ## DW_AT_low_pc
.set Lset170, Ltmp50-Ltmp46             ## DW_AT_high_pc
	.long	Lset170
	.byte	30                              ## Abbrev [30] 0x4b5:0x6 DW_TAG_variable
	.byte	0                               ## DW_AT_const_value
	.long	482                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	25                              ## Abbrev [25] 0x4bd:0x1d DW_TAG_lexical_block
	.quad	Ltmp51                          ## DW_AT_low_pc
.set Lset171, Ltmp53-Ltmp51             ## DW_AT_high_pc
	.long	Lset171
	.byte	24                              ## Abbrev [24] 0x4ca:0xf DW_TAG_variable
.set Lset172, Ldebug_loc5-Lsection_debug_loc ## DW_AT_location
	.long	Lset172
	.long	452                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	79                              ## DW_AT_decl_line
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	27                              ## Abbrev [27] 0x4da:0xce DW_TAG_inlined_subroutine
	.long	556                             ## DW_AT_abstract_origin
	.quad	Ltmp53                          ## DW_AT_low_pc
.set Lset173, Ltmp69-Ltmp53             ## DW_AT_high_pc
	.long	Lset173
	.byte	1                               ## DW_AT_call_file
	.byte	80                              ## DW_AT_call_line
	.byte	5                               ## DW_AT_call_column
	.byte	28                              ## Abbrev [28] 0x4ee:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	83
	.long	564                             ## DW_AT_abstract_origin
	.byte	31                              ## Abbrev [31] 0x4f5:0x9 DW_TAG_formal_parameter
.set Lset174, Ldebug_loc6-Lsection_debug_loc ## DW_AT_location
	.long	Lset174
	.long	575                             ## DW_AT_abstract_origin
	.byte	28                              ## Abbrev [28] 0x4fe:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	92
	.long	586                             ## DW_AT_abstract_origin
	.byte	29                              ## Abbrev [29] 0x505:0x8 DW_TAG_formal_parameter
	.ascii	"\300\204="                     ## DW_AT_const_value
	.long	597                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x50d:0x9 DW_TAG_variable
.set Lset175, Ldebug_loc7-Lsection_debug_loc ## DW_AT_location
	.long	Lset175
	.long	608                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x516:0x9 DW_TAG_variable
.set Lset176, Ldebug_loc8-Lsection_debug_loc ## DW_AT_location
	.long	Lset176
	.long	619                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x51f:0x9 DW_TAG_variable
.set Lset177, Ldebug_loc9-Lsection_debug_loc ## DW_AT_location
	.long	Lset177
	.long	630                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x528:0x9 DW_TAG_variable
.set Lset178, Ldebug_loc10-Lsection_debug_loc ## DW_AT_location
	.long	Lset178
	.long	641                             ## DW_AT_abstract_origin
	.byte	25                              ## Abbrev [25] 0x531:0x76 DW_TAG_lexical_block
	.quad	Ltmp58                          ## DW_AT_low_pc
.set Lset179, Ltmp69-Ltmp58             ## DW_AT_high_pc
	.long	Lset179
	.byte	32                              ## Abbrev [32] 0x53e:0x9 DW_TAG_variable
.set Lset180, Ldebug_loc11-Lsection_debug_loc ## DW_AT_location
	.long	Lset180
	.long	653                             ## DW_AT_abstract_origin
	.byte	25                              ## Abbrev [25] 0x547:0x5f DW_TAG_lexical_block
	.quad	Ltmp58                          ## DW_AT_low_pc
.set Lset181, Ltmp66-Ltmp58             ## DW_AT_high_pc
	.long	Lset181
	.byte	33                              ## Abbrev [33] 0x554:0x12 DW_TAG_variable
	.byte	12                              ## DW_AT_location
	.byte	112
	.byte	0
	.byte	17
	.byte	16
	.byte	27
	.byte	17
	.byte	16
	.byte	30
	.byte	115
	.byte	0
	.byte	34
	.byte	159
	.long	665                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x566:0x9 DW_TAG_variable
.set Lset182, Ldebug_loc12-Lsection_debug_loc ## DW_AT_location
	.long	Lset182
	.long	676                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x56f:0x9 DW_TAG_variable
.set Lset183, Ldebug_loc13-Lsection_debug_loc ## DW_AT_location
	.long	Lset183
	.long	687                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x578:0x9 DW_TAG_variable
.set Lset184, Ldebug_loc14-Lsection_debug_loc ## DW_AT_location
	.long	Lset184
	.long	698                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x581:0x9 DW_TAG_variable
.set Lset185, Ldebug_loc15-Lsection_debug_loc ## DW_AT_location
	.long	Lset185
	.long	709                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x58a:0x9 DW_TAG_variable
.set Lset186, Ldebug_loc16-Lsection_debug_loc ## DW_AT_location
	.long	Lset186
	.long	720                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x593:0x9 DW_TAG_variable
.set Lset187, Ldebug_loc17-Lsection_debug_loc ## DW_AT_location
	.long	Lset187
	.long	731                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x59c:0x9 DW_TAG_variable
.set Lset188, Ldebug_loc18-Lsection_debug_loc ## DW_AT_location
	.long	Lset188
	.long	742                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	34                              ## Abbrev [34] 0x5a8:0x3f DW_TAG_inlined_subroutine
	.long	756                             ## DW_AT_abstract_origin
.set Lset189, Ldebug_ranges0-Ldebug_range ## DW_AT_ranges
	.long	Lset189
	.byte	1                               ## DW_AT_call_file
	.byte	83                              ## DW_AT_call_line
	.byte	15                              ## DW_AT_call_column
	.byte	31                              ## Abbrev [31] 0x5b4:0x9 DW_TAG_formal_parameter
.set Lset190, Ldebug_loc20-Lsection_debug_loc ## DW_AT_location
	.long	Lset190
	.long	779                             ## DW_AT_abstract_origin
	.byte	31                              ## Abbrev [31] 0x5bd:0x9 DW_TAG_formal_parameter
.set Lset191, Ldebug_loc21-Lsection_debug_loc ## DW_AT_location
	.long	Lset191
	.long	790                             ## DW_AT_abstract_origin
	.byte	31                              ## Abbrev [31] 0x5c6:0x9 DW_TAG_formal_parameter
.set Lset192, Ldebug_loc22-Lsection_debug_loc ## DW_AT_location
	.long	Lset192
	.long	801                             ## DW_AT_abstract_origin
	.byte	25                              ## Abbrev [25] 0x5cf:0x17 DW_TAG_lexical_block
	.quad	Ltmp69                          ## DW_AT_low_pc
.set Lset193, Ltmp95-Ltmp69             ## DW_AT_high_pc
	.long	Lset193
	.byte	32                              ## Abbrev [32] 0x5dc:0x9 DW_TAG_variable
.set Lset194, Ldebug_loc23-Lsection_debug_loc ## DW_AT_location
	.long	Lset194
	.long	813                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	34                              ## Abbrev [34] 0x5e7:0x15 DW_TAG_inlined_subroutine
	.long	836                             ## DW_AT_abstract_origin
.set Lset195, Ldebug_ranges1-Ldebug_range ## DW_AT_ranges
	.long	Lset195
	.byte	1                               ## DW_AT_call_file
	.byte	86                              ## DW_AT_call_line
	.byte	17                              ## DW_AT_call_column
	.byte	33                              ## Abbrev [33] 0x5f3:0x8 DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	72
	.long	848                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	27                              ## Abbrev [27] 0x5fc:0x3f DW_TAG_inlined_subroutine
	.long	429                             ## DW_AT_abstract_origin
	.quad	Ltmp104                         ## DW_AT_low_pc
.set Lset196, Ltmp108-Ltmp104           ## DW_AT_high_pc
	.long	Lset196
	.byte	1                               ## DW_AT_call_file
	.byte	87                              ## DW_AT_call_line
	.byte	5                               ## DW_AT_call_column
	.byte	28                              ## Abbrev [28] 0x610:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	83
	.long	437                             ## DW_AT_abstract_origin
	.byte	28                              ## Abbrev [28] 0x617:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	95
	.long	459                             ## DW_AT_abstract_origin
	.byte	29                              ## Abbrev [29] 0x61e:0x8 DW_TAG_formal_parameter
	.ascii	"\300\204="                     ## DW_AT_const_value
	.long	470                             ## DW_AT_abstract_origin
	.byte	25                              ## Abbrev [25] 0x626:0x14 DW_TAG_lexical_block
	.quad	Ltmp104                         ## DW_AT_low_pc
.set Lset197, Ltmp108-Ltmp104           ## DW_AT_high_pc
	.long	Lset197
	.byte	30                              ## Abbrev [30] 0x633:0x6 DW_TAG_variable
	.byte	0                               ## DW_AT_const_value
	.long	482                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	27                              ## Abbrev [27] 0x63b:0x1d DW_TAG_inlined_subroutine
	.long	836                             ## DW_AT_abstract_origin
	.quad	Ltmp111                         ## DW_AT_low_pc
.set Lset198, Ltmp113-Ltmp111           ## DW_AT_high_pc
	.long	Lset198
	.byte	1                               ## DW_AT_call_file
	.byte	88                              ## DW_AT_call_line
	.byte	17                              ## DW_AT_call_column
	.byte	33                              ## Abbrev [33] 0x64f:0x8 DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	72
	.long	848                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	34                              ## Abbrev [34] 0x658:0x15 DW_TAG_inlined_subroutine
	.long	836                             ## DW_AT_abstract_origin
.set Lset199, Ldebug_ranges2-Ldebug_range ## DW_AT_ranges
	.long	Lset199
	.byte	1                               ## DW_AT_call_file
	.byte	92                              ## DW_AT_call_line
	.byte	10                              ## DW_AT_call_column
	.byte	33                              ## Abbrev [33] 0x664:0x8 DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	72
	.long	848                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	27                              ## Abbrev [27] 0x66d:0xbd DW_TAG_inlined_subroutine
	.long	556                             ## DW_AT_abstract_origin
	.quad	Ltmp119                         ## DW_AT_low_pc
.set Lset200, Ltmp130-Ltmp119           ## DW_AT_high_pc
	.long	Lset200
	.byte	1                               ## DW_AT_call_file
	.byte	93                              ## DW_AT_call_line
	.byte	5                               ## DW_AT_call_column
	.byte	28                              ## Abbrev [28] 0x681:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	83
	.long	564                             ## DW_AT_abstract_origin
	.byte	28                              ## Abbrev [28] 0x688:0x7 DW_TAG_formal_parameter
	.byte	1                               ## DW_AT_location
	.byte	92
	.long	586                             ## DW_AT_abstract_origin
	.byte	29                              ## Abbrev [29] 0x68f:0x8 DW_TAG_formal_parameter
	.ascii	"\300\204="                     ## DW_AT_const_value
	.long	597                             ## DW_AT_abstract_origin
	.byte	33                              ## Abbrev [33] 0x697:0x7 DW_TAG_variable
	.byte	1                               ## DW_AT_location
	.byte	104
	.long	641                             ## DW_AT_abstract_origin
	.byte	33                              ## Abbrev [33] 0x69e:0x7 DW_TAG_variable
	.byte	1                               ## DW_AT_location
	.byte	103
	.long	630                             ## DW_AT_abstract_origin
	.byte	33                              ## Abbrev [33] 0x6a5:0x7 DW_TAG_variable
	.byte	1                               ## DW_AT_location
	.byte	102
	.long	619                             ## DW_AT_abstract_origin
	.byte	33                              ## Abbrev [33] 0x6ac:0x7 DW_TAG_variable
	.byte	1                               ## DW_AT_location
	.byte	101
	.long	608                             ## DW_AT_abstract_origin
	.byte	25                              ## Abbrev [25] 0x6b3:0x76 DW_TAG_lexical_block
	.quad	Ltmp119                         ## DW_AT_low_pc
.set Lset201, Ltmp130-Ltmp119           ## DW_AT_high_pc
	.long	Lset201
	.byte	32                              ## Abbrev [32] 0x6c0:0x9 DW_TAG_variable
.set Lset202, Ldebug_loc27-Lsection_debug_loc ## DW_AT_location
	.long	Lset202
	.long	653                             ## DW_AT_abstract_origin
	.byte	25                              ## Abbrev [25] 0x6c9:0x5f DW_TAG_lexical_block
	.quad	Ltmp119                         ## DW_AT_low_pc
.set Lset203, Ltmp127-Ltmp119           ## DW_AT_high_pc
	.long	Lset203
	.byte	33                              ## Abbrev [33] 0x6d6:0x12 DW_TAG_variable
	.byte	12                              ## DW_AT_location
	.byte	114
	.byte	0
	.byte	17
	.byte	16
	.byte	27
	.byte	17
	.byte	16
	.byte	30
	.byte	115
	.byte	0
	.byte	34
	.byte	159
	.long	665                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x6e8:0x9 DW_TAG_variable
.set Lset204, Ldebug_loc28-Lsection_debug_loc ## DW_AT_location
	.long	Lset204
	.long	676                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x6f1:0x9 DW_TAG_variable
.set Lset205, Ldebug_loc29-Lsection_debug_loc ## DW_AT_location
	.long	Lset205
	.long	687                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x6fa:0x9 DW_TAG_variable
.set Lset206, Ldebug_loc30-Lsection_debug_loc ## DW_AT_location
	.long	Lset206
	.long	698                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x703:0x9 DW_TAG_variable
.set Lset207, Ldebug_loc31-Lsection_debug_loc ## DW_AT_location
	.long	Lset207
	.long	709                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x70c:0x9 DW_TAG_variable
.set Lset208, Ldebug_loc32-Lsection_debug_loc ## DW_AT_location
	.long	Lset208
	.long	720                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x715:0x9 DW_TAG_variable
.set Lset209, Ldebug_loc33-Lsection_debug_loc ## DW_AT_location
	.long	Lset209
	.long	731                             ## DW_AT_abstract_origin
	.byte	32                              ## Abbrev [32] 0x71e:0x9 DW_TAG_variable
.set Lset210, Ldebug_loc34-Lsection_debug_loc ## DW_AT_location
	.long	Lset210
	.long	742                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	27                              ## Abbrev [27] 0x72a:0x1d DW_TAG_inlined_subroutine
	.long	836                             ## DW_AT_abstract_origin
	.quad	Ltmp133                         ## DW_AT_low_pc
.set Lset211, Ltmp135-Ltmp133           ## DW_AT_high_pc
	.long	Lset211
	.byte	1                               ## DW_AT_call_file
	.byte	94                              ## DW_AT_call_line
	.byte	10                              ## DW_AT_call_column
	.byte	33                              ## Abbrev [33] 0x73e:0x8 DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	72
	.long	848                             ## DW_AT_abstract_origin
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x747:0x17 DW_TAG_call_site
	.long	2369                            ## DW_AT_call_origin
	.quad	Ltmp2                           ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x754:0x9 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	5                               ## DW_AT_call_value
	.byte	16
	.ascii	"\200\310\320\007"
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x75e:0x14 DW_TAG_call_site
	.long	2369                            ## DW_AT_call_origin
	.quad	Ltmp4                           ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x76b:0x6 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	2                               ## DW_AT_call_value
	.byte	16
	.byte	64
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x772:0x17 DW_TAG_call_site
	.long	2369                            ## DW_AT_call_origin
	.quad	Ltmp6                           ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x77f:0x9 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	5                               ## DW_AT_call_value
	.byte	16
	.ascii	"\200\310\320\007"
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x789:0x17 DW_TAG_call_site
	.long	2369                            ## DW_AT_call_origin
	.quad	Ltmp8                           ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x796:0x9 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	5                               ## DW_AT_call_value
	.byte	16
	.ascii	"\200\310\320\007"
	.byte	0                               ## End Of Children Mark
	.byte	37                              ## Abbrev [37] 0x7a0:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp11                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x7ad:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp15                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x7ba:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp17                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x7c7:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp19                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x7d4:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp21                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x7e1:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp23                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x7ee:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp25                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x7fb:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp27                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x808:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp29                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x815:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp31                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x822:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp33                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x82f:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp35                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x83c:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp37                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x849:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp39                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x856:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp41                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x863:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp43                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x870:0xd DW_TAG_call_site
	.long	2387                            ## DW_AT_call_origin
	.quad	Ltmp45                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x87d:0xd DW_TAG_call_site
	.long	2398                            ## DW_AT_call_origin
	.quad	Ltmp94                          ## DW_AT_call_return_pc
	.byte	37                              ## Abbrev [37] 0x88a:0xd DW_TAG_call_site
	.long	2921                            ## DW_AT_call_origin
	.quad	Ltmp99                          ## DW_AT_call_return_pc
	.byte	35                              ## Abbrev [35] 0x897:0x19 DW_TAG_call_site
	.long	2939                            ## DW_AT_call_origin
	.quad	Ltmp101                         ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x8a4:0x5 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	1                               ## DW_AT_call_value
	.byte	54
	.byte	36                              ## Abbrev [36] 0x8a9:0x6 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	84
	.byte	2                               ## DW_AT_call_value
	.byte	145
	.byte	72
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x8b0:0x19 DW_TAG_call_site
	.long	2939                            ## DW_AT_call_origin
	.quad	Ltmp112                         ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x8bd:0x5 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	1                               ## DW_AT_call_value
	.byte	54
	.byte	36                              ## Abbrev [36] 0x8c2:0x6 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	84
	.byte	2                               ## DW_AT_call_value
	.byte	145
	.byte	72
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x8c9:0x17 DW_TAG_call_site
	.long	2921                            ## DW_AT_call_origin
	.quad	Ltmp116                         ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x8d6:0x9 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	97
	.byte	5                               ## DW_AT_call_value
	.byte	145
	.ascii	"\250\177"
	.byte	148
	.byte	8
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x8e0:0x19 DW_TAG_call_site
	.long	2939                            ## DW_AT_call_origin
	.quad	Ltmp118                         ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x8ed:0x5 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	1                               ## DW_AT_call_value
	.byte	54
	.byte	36                              ## Abbrev [36] 0x8f2:0x6 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	84
	.byte	2                               ## DW_AT_call_value
	.byte	145
	.byte	72
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x8f9:0x19 DW_TAG_call_site
	.long	2939                            ## DW_AT_call_origin
	.quad	Ltmp134                         ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x906:0x5 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	85
	.byte	1                               ## DW_AT_call_value
	.byte	54
	.byte	36                              ## Abbrev [36] 0x90b:0x6 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	84
	.byte	2                               ## DW_AT_call_value
	.byte	145
	.byte	72
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x912:0x17 DW_TAG_call_site
	.long	2921                            ## DW_AT_call_origin
	.quad	Ltmp138                         ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x91f:0x9 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	97
	.byte	5                               ## DW_AT_call_value
	.byte	145
	.ascii	"\260\177"
	.byte	148
	.byte	8
	.byte	0                               ## End Of Children Mark
	.byte	35                              ## Abbrev [35] 0x929:0x17 DW_TAG_call_site
	.long	2921                            ## DW_AT_call_origin
	.quad	Ltmp139                         ## DW_AT_call_return_pc
	.byte	36                              ## Abbrev [36] 0x936:0x9 DW_TAG_call_site_parameter
	.byte	1                               ## DW_AT_location
	.byte	97
	.byte	5                               ## DW_AT_call_value
	.byte	145
	.ascii	"\260\177"
	.byte	148
	.byte	8
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	38                              ## Abbrev [38] 0x941:0x11 DW_TAG_subprogram
	.long	625                             ## DW_AT_name
	.byte	7                               ## DW_AT_decl_file
	.byte	54                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	2386                            ## DW_AT_type
                                        ## DW_AT_declaration
                                        ## DW_AT_external
                                        ## DW_AT_APPLE_optimized
	.byte	39                              ## Abbrev [39] 0x94c:0x5 DW_TAG_formal_parameter
	.long	278                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	40                              ## Abbrev [40] 0x952:0x1 DW_TAG_pointer_type
	.byte	41                              ## Abbrev [41] 0x953:0xb DW_TAG_subprogram
	.long	632                             ## DW_AT_name
	.byte	8                               ## DW_AT_decl_file
	.byte	181                             ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	549                             ## DW_AT_type
                                        ## DW_AT_declaration
                                        ## DW_AT_external
                                        ## DW_AT_APPLE_optimized
	.byte	38                              ## Abbrev [38] 0x95e:0x17 DW_TAG_subprogram
	.long	637                             ## DW_AT_name
	.byte	9                               ## DW_AT_decl_file
	.byte	245                             ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	549                             ## DW_AT_type
                                        ## DW_AT_declaration
                                        ## DW_AT_external
                                        ## DW_AT_APPLE_optimized
	.byte	39                              ## Abbrev [39] 0x969:0x5 DW_TAG_formal_parameter
	.long	2421                            ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0x96e:0x5 DW_TAG_formal_parameter
	.long	2916                            ## DW_AT_type
	.byte	42                              ## Abbrev [42] 0x973:0x1 DW_TAG_unspecified_parameters
	.byte	0                               ## End Of Children Mark
	.byte	43                              ## Abbrev [43] 0x975:0x5 DW_TAG_restrict_type
	.long	2426                            ## DW_AT_type
	.byte	10                              ## Abbrev [10] 0x97a:0x5 DW_TAG_pointer_type
	.long	2431                            ## DW_AT_type
	.byte	9                               ## Abbrev [9] 0x97f:0xb DW_TAG_typedef
	.long	2442                            ## DW_AT_type
	.long	645                             ## DW_AT_name
	.byte	9                               ## DW_AT_decl_file
	.byte	162                             ## DW_AT_decl_line
	.byte	20                              ## Abbrev [20] 0x98a:0xf9 DW_TAG_structure_type
	.long	650                             ## DW_AT_name
	.byte	152                             ## DW_AT_byte_size
	.byte	9                               ## DW_AT_decl_file
	.byte	131                             ## DW_AT_decl_line
	.byte	21                              ## Abbrev [21] 0x992:0xc DW_TAG_member
	.long	658                             ## DW_AT_name
	.long	2691                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	132                             ## DW_AT_decl_line
	.byte	0                               ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x99e:0xc DW_TAG_member
	.long	675                             ## DW_AT_name
	.long	549                             ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	133                             ## DW_AT_decl_line
	.byte	8                               ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9aa:0xc DW_TAG_member
	.long	678                             ## DW_AT_name
	.long	549                             ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	134                             ## DW_AT_decl_line
	.byte	12                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9b6:0xc DW_TAG_member
	.long	681                             ## DW_AT_name
	.long	2703                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	135                             ## DW_AT_decl_line
	.byte	16                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9c2:0xc DW_TAG_member
	.long	694                             ## DW_AT_name
	.long	2703                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	136                             ## DW_AT_decl_line
	.byte	18                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9ce:0xc DW_TAG_member
	.long	700                             ## DW_AT_name
	.long	2710                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	137                             ## DW_AT_decl_line
	.byte	24                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9da:0xc DW_TAG_member
	.long	723                             ## DW_AT_name
	.long	549                             ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	138                             ## DW_AT_decl_line
	.byte	40                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9e6:0xc DW_TAG_member
	.long	732                             ## DW_AT_name
	.long	2386                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	141                             ## DW_AT_decl_line
	.byte	48                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9f2:0xc DW_TAG_member
	.long	740                             ## DW_AT_name
	.long	2743                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	142                             ## DW_AT_decl_line
	.byte	56                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0x9fe:0xc DW_TAG_member
	.long	747                             ## DW_AT_name
	.long	2759                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	143                             ## DW_AT_decl_line
	.byte	64                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa0a:0xc DW_TAG_member
	.long	753                             ## DW_AT_name
	.long	2790                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	144                             ## DW_AT_decl_line
	.byte	72                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa16:0xc DW_TAG_member
	.long	801                             ## DW_AT_name
	.long	2856                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	145                             ## DW_AT_decl_line
	.byte	80                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa22:0xc DW_TAG_member
	.long	808                             ## DW_AT_name
	.long	2710                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	148                             ## DW_AT_decl_line
	.byte	88                              ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa2e:0xc DW_TAG_member
	.long	812                             ## DW_AT_name
	.long	2882                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	149                             ## DW_AT_decl_line
	.byte	104                             ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa3a:0xc DW_TAG_member
	.long	828                             ## DW_AT_name
	.long	549                             ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	150                             ## DW_AT_decl_line
	.byte	112                             ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa46:0xc DW_TAG_member
	.long	832                             ## DW_AT_name
	.long	2892                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	153                             ## DW_AT_decl_line
	.byte	116                             ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa52:0xc DW_TAG_member
	.long	838                             ## DW_AT_name
	.long	2904                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	154                             ## DW_AT_decl_line
	.byte	119                             ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa5e:0xc DW_TAG_member
	.long	844                             ## DW_AT_name
	.long	2710                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	157                             ## DW_AT_decl_line
	.byte	120                             ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa6a:0xc DW_TAG_member
	.long	848                             ## DW_AT_name
	.long	549                             ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	160                             ## DW_AT_decl_line
	.byte	136                             ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xa76:0xc DW_TAG_member
	.long	857                             ## DW_AT_name
	.long	2816                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	161                             ## DW_AT_decl_line
	.byte	144                             ## DW_AT_data_member_location
	.byte	0                               ## End Of Children Mark
	.byte	10                              ## Abbrev [10] 0xa83:0x5 DW_TAG_pointer_type
	.long	2696                            ## DW_AT_type
	.byte	5                               ## Abbrev [5] 0xa88:0x7 DW_TAG_base_type
	.long	661                             ## DW_AT_name
	.byte	8                               ## DW_AT_encoding
	.byte	1                               ## DW_AT_byte_size
	.byte	5                               ## Abbrev [5] 0xa8f:0x7 DW_TAG_base_type
	.long	688                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	2                               ## DW_AT_byte_size
	.byte	20                              ## Abbrev [20] 0xa96:0x21 DW_TAG_structure_type
	.long	704                             ## DW_AT_name
	.byte	16                              ## DW_AT_byte_size
	.byte	9                               ## DW_AT_decl_file
	.byte	97                              ## DW_AT_decl_line
	.byte	21                              ## Abbrev [21] 0xa9e:0xc DW_TAG_member
	.long	711                             ## DW_AT_name
	.long	2691                            ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	98                              ## DW_AT_decl_line
	.byte	0                               ## DW_AT_data_member_location
	.byte	21                              ## Abbrev [21] 0xaaa:0xc DW_TAG_member
	.long	717                             ## DW_AT_name
	.long	549                             ## DW_AT_type
	.byte	9                               ## DW_AT_decl_file
	.byte	99                              ## DW_AT_decl_line
	.byte	8                               ## DW_AT_data_member_location
	.byte	0                               ## End Of Children Mark
	.byte	10                              ## Abbrev [10] 0xab7:0x5 DW_TAG_pointer_type
	.long	2748                            ## DW_AT_type
	.byte	44                              ## Abbrev [44] 0xabc:0xb DW_TAG_subroutine_type
	.long	549                             ## DW_AT_type
                                        ## DW_AT_prototyped
	.byte	39                              ## Abbrev [39] 0xac1:0x5 DW_TAG_formal_parameter
	.long	2386                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	10                              ## Abbrev [10] 0xac7:0x5 DW_TAG_pointer_type
	.long	2764                            ## DW_AT_type
	.byte	44                              ## Abbrev [44] 0xacc:0x15 DW_TAG_subroutine_type
	.long	549                             ## DW_AT_type
                                        ## DW_AT_prototyped
	.byte	39                              ## Abbrev [39] 0xad1:0x5 DW_TAG_formal_parameter
	.long	2386                            ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0xad6:0x5 DW_TAG_formal_parameter
	.long	2785                            ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0xadb:0x5 DW_TAG_formal_parameter
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	10                              ## Abbrev [10] 0xae1:0x5 DW_TAG_pointer_type
	.long	79                              ## DW_AT_type
	.byte	10                              ## Abbrev [10] 0xae6:0x5 DW_TAG_pointer_type
	.long	2795                            ## DW_AT_type
	.byte	44                              ## Abbrev [44] 0xaeb:0x15 DW_TAG_subroutine_type
	.long	2816                            ## DW_AT_type
                                        ## DW_AT_prototyped
	.byte	39                              ## Abbrev [39] 0xaf0:0x5 DW_TAG_formal_parameter
	.long	2386                            ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0xaf5:0x5 DW_TAG_formal_parameter
	.long	2816                            ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0xafa:0x5 DW_TAG_formal_parameter
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	9                               ## Abbrev [9] 0xb00:0xb DW_TAG_typedef
	.long	2827                            ## DW_AT_type
	.long	759                             ## DW_AT_name
	.byte	9                               ## DW_AT_decl_file
	.byte	86                              ## DW_AT_decl_line
	.byte	9                               ## Abbrev [9] 0xb0b:0xb DW_TAG_typedef
	.long	2838                            ## DW_AT_type
	.long	766                             ## DW_AT_name
	.byte	10                              ## DW_AT_decl_file
	.byte	83                              ## DW_AT_decl_line
	.byte	9                               ## Abbrev [9] 0xb16:0xb DW_TAG_typedef
	.long	2849                            ## DW_AT_type
	.long	781                             ## DW_AT_name
	.byte	3                               ## DW_AT_decl_file
	.byte	61                              ## DW_AT_decl_line
	.byte	5                               ## Abbrev [5] 0xb21:0x7 DW_TAG_base_type
	.long	791                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	8                               ## DW_AT_byte_size
	.byte	10                              ## Abbrev [10] 0xb28:0x5 DW_TAG_pointer_type
	.long	2861                            ## DW_AT_type
	.byte	44                              ## Abbrev [44] 0xb2d:0x15 DW_TAG_subroutine_type
	.long	549                             ## DW_AT_type
                                        ## DW_AT_prototyped
	.byte	39                              ## Abbrev [39] 0xb32:0x5 DW_TAG_formal_parameter
	.long	2386                            ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0xb37:0x5 DW_TAG_formal_parameter
	.long	826                             ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0xb3c:0x5 DW_TAG_formal_parameter
	.long	549                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	10                              ## Abbrev [10] 0xb42:0x5 DW_TAG_pointer_type
	.long	2887                            ## DW_AT_type
	.byte	45                              ## Abbrev [45] 0xb47:0x5 DW_TAG_structure_type
	.long	819                             ## DW_AT_name
                                        ## DW_AT_declaration
	.byte	3                               ## Abbrev [3] 0xb4c:0xc DW_TAG_array_type
	.long	2696                            ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0xb51:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	3                               ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	3                               ## Abbrev [3] 0xb58:0xc DW_TAG_array_type
	.long	2696                            ## DW_AT_type
	.byte	4                               ## Abbrev [4] 0xb5d:0x6 DW_TAG_subrange_type
	.long	86                              ## DW_AT_type
	.byte	1                               ## DW_AT_count
	.byte	0                               ## End Of Children Mark
	.byte	43                              ## Abbrev [43] 0xb64:0x5 DW_TAG_restrict_type
	.long	826                             ## DW_AT_type
	.byte	38                              ## Abbrev [38] 0xb69:0x12 DW_TAG_subprogram
	.long	865                             ## DW_AT_name
	.byte	11                              ## DW_AT_decl_file
	.byte	34                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	549                             ## DW_AT_type
                                        ## DW_AT_declaration
                                        ## DW_AT_external
                                        ## DW_AT_APPLE_optimized
	.byte	39                              ## Abbrev [39] 0xb74:0x5 DW_TAG_formal_parameter
	.long	2916                            ## DW_AT_type
	.byte	42                              ## Abbrev [42] 0xb79:0x1 DW_TAG_unspecified_parameters
	.byte	0                               ## End Of Children Mark
	.byte	38                              ## Abbrev [38] 0xb7b:0x16 DW_TAG_subprogram
	.long	872                             ## DW_AT_name
	.byte	2                               ## DW_AT_decl_file
	.byte	181                             ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	549                             ## DW_AT_type
                                        ## DW_AT_declaration
                                        ## DW_AT_external
                                        ## DW_AT_APPLE_optimized
	.byte	39                              ## Abbrev [39] 0xb86:0x5 DW_TAG_formal_parameter
	.long	2961                            ## DW_AT_type
	.byte	39                              ## Abbrev [39] 0xb8b:0x5 DW_TAG_formal_parameter
	.long	2972                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	9                               ## Abbrev [9] 0xb91:0xb DW_TAG_typedef
	.long	238                             ## DW_AT_type
	.long	886                             ## DW_AT_name
	.byte	2                               ## DW_AT_decl_file
	.byte	175                             ## DW_AT_decl_line
	.byte	10                              ## Abbrev [10] 0xb9c:0x5 DW_TAG_pointer_type
	.long	860                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
Ldebug_info_end0:
	.section	__DWARF,__debug_ranges,regular,debug
Ldebug_range:
Ldebug_ranges0:
.set Lset212, Ltmp69-Lfunc_begin0
	.quad	Lset212
.set Lset213, Ltmp95-Lfunc_begin0
	.quad	Lset213
.set Lset214, Ltmp98-Lfunc_begin0
	.quad	Lset214
.set Lset215, Ltmp100-Lfunc_begin0
	.quad	Lset215
	.quad	0
	.quad	0
Ldebug_ranges1:
.set Lset216, Ltmp100-Lfunc_begin0
	.quad	Lset216
.set Lset217, Ltmp104-Lfunc_begin0
	.quad	Lset217
.set Lset218, Ltmp108-Lfunc_begin0
	.quad	Lset218
.set Lset219, Ltmp111-Lfunc_begin0
	.quad	Lset219
	.quad	0
	.quad	0
Ldebug_ranges2:
.set Lset220, Ltmp117-Lfunc_begin0
	.quad	Lset220
.set Lset221, Ltmp119-Lfunc_begin0
	.quad	Lset221
.set Lset222, Ltmp130-Lfunc_begin0
	.quad	Lset222
.set Lset223, Ltmp133-Lfunc_begin0
	.quad	Lset223
	.quad	0
	.quad	0
	.section	__DWARF,__debug_str,regular,debug
Linfo_string:
	.asciz	"Apple clang version 17.0.0 (clang-1700.0.13.5)" ## string offset=0
	.asciz	"part2_3.c"                     ## string offset=47
	.asciz	"/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" ## string offset=57
	.asciz	"MacOSX.sdk"                    ## string offset=109
	.asciz	"/Users/richardwang/Documents/CS110-Computer-Architecture-I/labs/lab-13" ## string offset=120
	.asciz	"char"                          ## string offset=191
	.asciz	"__ARRAY_SIZE_TYPE__"           ## string offset=196
	.asciz	"unsigned int"                  ## string offset=216
	.asciz	"_CLOCK_REALTIME"               ## string offset=229
	.asciz	"_CLOCK_MONOTONIC"              ## string offset=245
	.asciz	"_CLOCK_PROCESS_CPUTIME_ID"     ## string offset=262
	.asciz	"_CLOCK_THREAD_CPUTIME_ID"      ## string offset=288
	.asciz	"size_t"                        ## string offset=313
	.asciz	"__darwin_size_t"               ## string offset=320
	.asciz	"unsigned long"                 ## string offset=336
	.asciz	"float"                         ## string offset=350
	.asciz	"__loadu_ps"                    ## string offset=356
	.asciz	"__v"                           ## string offset=367
	.asciz	"__m128_u"                      ## string offset=371
	.asciz	"__m128"                        ## string offset=380
	.asciz	"__v4sf"                        ## string offset=387
	.asciz	"__storeu_ps"                   ## string offset=394
	.asciz	"double"                        ## string offset=406
	.asciz	"naive_mimo"                    ## string offset=413
	.asciz	"sig_in"                        ## string offset=424
	.asciz	"matrix"                        ## string offset=431
	.asciz	"sig_out"                       ## string offset=438
	.asciz	"n"                             ## string offset=446
	.asciz	"int"                           ## string offset=448
	.asciz	"i"                             ## string offset=452
	.asciz	"j"                             ## string offset=454
	.asciz	"sum"                           ## string offset=456
	.asciz	"k"                             ## string offset=460
	.asciz	"loop_unroll_simd_mimo"         ## string offset=462
	.asciz	"row0"                          ## string offset=484
	.asciz	"row1"                          ## string offset=489
	.asciz	"row2"                          ## string offset=494
	.asciz	"row3"                          ## string offset=499
	.asciz	"in"                            ## string offset=504
	.asciz	"acc0"                          ## string offset=507
	.asciz	"acc1"                          ## string offset=512
	.asciz	"sum01"                         ## string offset=517
	.asciz	"acc2"                          ## string offset=523
	.asciz	"acc3"                          ## string offset=528
	.asciz	"sum23"                         ## string offset=533
	.asciz	"out"                           ## string offset=539
	.asciz	"check_close"                   ## string offset=543
	.asciz	"name"                          ## string offset=555
	.asciz	"ref"                           ## string offset=560
	.asciz	"now_sec"                       ## string offset=564
	.asciz	"ts"                            ## string offset=572
	.asciz	"timespec"                      ## string offset=575
	.asciz	"tv_sec"                        ## string offset=584
	.asciz	"__darwin_time_t"               ## string offset=591
	.asciz	"long"                          ## string offset=607
	.asciz	"tv_nsec"                       ## string offset=612
	.asciz	"main"                          ## string offset=620
	.asciz	"malloc"                        ## string offset=625
	.asciz	"rand"                          ## string offset=632
	.asciz	"fprintf"                       ## string offset=637
	.asciz	"FILE"                          ## string offset=645
	.asciz	"__sFILE"                       ## string offset=650
	.asciz	"_p"                            ## string offset=658
	.asciz	"unsigned char"                 ## string offset=661
	.asciz	"_r"                            ## string offset=675
	.asciz	"_w"                            ## string offset=678
	.asciz	"_flags"                        ## string offset=681
	.asciz	"short"                         ## string offset=688
	.asciz	"_file"                         ## string offset=694
	.asciz	"_bf"                           ## string offset=700
	.asciz	"__sbuf"                        ## string offset=704
	.asciz	"_base"                         ## string offset=711
	.asciz	"_size"                         ## string offset=717
	.asciz	"_lbfsize"                      ## string offset=723
	.asciz	"_cookie"                       ## string offset=732
	.asciz	"_close"                        ## string offset=740
	.asciz	"_read"                         ## string offset=747
	.asciz	"_seek"                         ## string offset=753
	.asciz	"fpos_t"                        ## string offset=759
	.asciz	"__darwin_off_t"                ## string offset=766
	.asciz	"__int64_t"                     ## string offset=781
	.asciz	"long long"                     ## string offset=791
	.asciz	"_write"                        ## string offset=801
	.asciz	"_ub"                           ## string offset=808
	.asciz	"_extra"                        ## string offset=812
	.asciz	"__sFILEX"                      ## string offset=819
	.asciz	"_ur"                           ## string offset=828
	.asciz	"_ubuf"                         ## string offset=832
	.asciz	"_nbuf"                         ## string offset=838
	.asciz	"_lb"                           ## string offset=844
	.asciz	"_blksize"                      ## string offset=848
	.asciz	"_offset"                       ## string offset=857
	.asciz	"printf"                        ## string offset=865
	.asciz	"clock_gettime"                 ## string offset=872
	.asciz	"clockid_t"                     ## string offset=886
	.asciz	"failed"                        ## string offset=896
	.asciz	"t0"                            ## string offset=903
	.asciz	"t1"                            ## string offset=906
	.asciz	"time_naive"                    ## string offset=909
	.asciz	"time_simd"                     ## string offset=920
	.section	__DWARF,__apple_names,regular,debug
Lnames_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	5                               ## Header Bucket Count
	.long	5                               ## Header Hash Count
	.long	12                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	1                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.long	0                               ## Bucket 0
	.long	2                               ## Bucket 1
	.long	3                               ## Bucket 2
	.long	4                               ## Bucket 3
	.long	-1                              ## Bucket 4
	.long	1381567415                      ## Hash in Bucket 0
	.long	-2037723016                     ## Hash in Bucket 0
	.long	2090499946                      ## Hash in Bucket 1
	.long	584173747                       ## Hash in Bucket 2
	.long	1782910953                      ## Hash in Bucket 3
.set Lset224, LNames2-Lnames_begin      ## Offset in Bucket 0
	.long	Lset224
.set Lset225, LNames3-Lnames_begin      ## Offset in Bucket 0
	.long	Lset225
.set Lset226, LNames0-Lnames_begin      ## Offset in Bucket 1
	.long	Lset226
.set Lset227, LNames4-Lnames_begin      ## Offset in Bucket 2
	.long	Lset227
.set Lset228, LNames1-Lnames_begin      ## Offset in Bucket 3
	.long	Lset228
LNames2:
	.long	462                             ## loop_unroll_simd_mimo
	.long	2                               ## Num DIEs
	.long	1242
	.long	1645
	.long	0
LNames3:
	.long	543                             ## check_close
	.long	1                               ## Num DIEs
	.long	1448
	.long	0
LNames0:
	.long	620                             ## main
	.long	1                               ## Num DIEs
	.long	911
	.long	0
LNames4:
	.long	564                             ## now_sec
	.long	4                               ## Num DIEs
	.long	1511
	.long	1595
	.long	1624
	.long	1834
	.long	0
LNames1:
	.long	413                             ## naive_mimo
	.long	2                               ## Num DIEs
	.long	1141
	.long	1532
	.long	0
	.section	__DWARF,__apple_objc,regular,debug
Lobjc_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	1                               ## Header Bucket Count
	.long	0                               ## Header Hash Count
	.long	12                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	1                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.long	-1                              ## Bucket 0
	.section	__DWARF,__apple_namespac,regular,debug
Lnamespac_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	1                               ## Header Bucket Count
	.long	0                               ## Header Hash Count
	.long	12                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	1                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.long	-1                              ## Bucket 0
	.section	__DWARF,__apple_types,regular,debug
Ltypes_begin:
	.long	1212240712                      ## Header Magic
	.short	1                               ## Header Version
	.short	0                               ## Header Hash Function
	.long	13                              ## Header Bucket Count
	.long	27                              ## Header Hash Count
	.long	20                              ## Header Data Length
	.long	0                               ## HeaderData Die Offset Base
	.long	3                               ## HeaderData Atom Count
	.short	1                               ## DW_ATOM_die_offset
	.short	6                               ## DW_FORM_data4
	.short	3                               ## DW_ATOM_die_tag
	.short	5                               ## DW_FORM_data2
	.short	4                               ## DW_ATOM_type_flags
	.short	11                              ## DW_FORM_data1
	.long	0                               ## Bucket 0
	.long	2                               ## Bucket 1
	.long	3                               ## Bucket 2
	.long	4                               ## Bucket 3
	.long	-1                              ## Bucket 4
	.long	-1                              ## Bucket 5
	.long	6                               ## Bucket 6
	.long	9                               ## Bucket 7
	.long	12                              ## Bucket 8
	.long	13                              ## Bucket 9
	.long	18                              ## Bucket 10
	.long	19                              ## Bucket 11
	.long	20                              ## Bucket 12
	.long	-243996567                      ## Hash in Bucket 0
	.long	-34160304                       ## Hash in Bucket 0
	.long	-1304652851                     ## Hash in Bucket 1
	.long	-282664779                      ## Hash in Bucket 2
	.long	1950644907                      ## Hash in Bucket 3
	.long	-328085114                      ## Hash in Bucket 3
	.long	-1921963995                     ## Hash in Bucket 6
	.long	-1135999673                     ## Hash in Bucket 6
	.long	-143589579                      ## Hash in Bucket 6
	.long	193495088                       ## Hash in Bucket 7
	.long	274395349                       ## Hash in Bucket 7
	.long	-328142765                      ## Hash in Bucket 7
	.long	-1160562625                     ## Hash in Bucket 8
	.long	567385087                       ## Hash in Bucket 9
	.long	2055135702                      ## Hash in Bucket 9
	.long	2090147939                      ## Hash in Bucket 9
	.long	2090479413                      ## Hash in Bucket 9
	.long	-113419488                      ## Hash in Bucket 9
	.long	-113466703                      ## Hash in Bucket 10
	.long	-594775205                      ## Hash in Bucket 11
	.long	259121563                       ## Hash in Bucket 12
	.long	466678419                       ## Hash in Bucket 12
	.long	2089071269                      ## Hash in Bucket 12
	.long	-442133702                      ## Hash in Bucket 12
	.long	-328414005                      ## Hash in Bucket 12
	.long	-104093792                      ## Hash in Bucket 12
	.long	-103762318                      ## Hash in Bucket 12
.set Lset229, Ltypes15-Ltypes_begin     ## Offset in Bucket 0
	.long	Lset229
.set Lset230, Ltypes22-Ltypes_begin     ## Offset in Bucket 0
	.long	Lset230
.set Lset231, Ltypes2-Ltypes_begin      ## Offset in Bucket 1
	.long	Lset231
.set Lset232, Ltypes4-Ltypes_begin      ## Offset in Bucket 2
	.long	Lset232
.set Lset233, Ltypes24-Ltypes_begin     ## Offset in Bucket 3
	.long	Lset233
.set Lset234, Ltypes10-Ltypes_begin     ## Offset in Bucket 3
	.long	Lset234
.set Lset235, Ltypes25-Ltypes_begin     ## Offset in Bucket 6
	.long	Lset235
.set Lset236, Ltypes11-Ltypes_begin     ## Offset in Bucket 6
	.long	Lset236
.set Lset237, Ltypes23-Ltypes_begin     ## Offset in Bucket 6
	.long	Lset237
.set Lset238, Ltypes13-Ltypes_begin     ## Offset in Bucket 7
	.long	Lset238
.set Lset239, Ltypes20-Ltypes_begin     ## Offset in Bucket 7
	.long	Lset239
.set Lset240, Ltypes21-Ltypes_begin     ## Offset in Bucket 7
	.long	Lset240
.set Lset241, Ltypes8-Ltypes_begin      ## Offset in Bucket 8
	.long	Lset241
.set Lset242, Ltypes14-Ltypes_begin     ## Offset in Bucket 9
	.long	Lset242
.set Lset243, Ltypes18-Ltypes_begin     ## Offset in Bucket 9
	.long	Lset243
.set Lset244, Ltypes0-Ltypes_begin      ## Offset in Bucket 9
	.long	Lset244
.set Lset245, Ltypes16-Ltypes_begin     ## Offset in Bucket 9
	.long	Lset245
.set Lset246, Ltypes12-Ltypes_begin     ## Offset in Bucket 9
	.long	Lset246
.set Lset247, Ltypes26-Ltypes_begin     ## Offset in Bucket 10
	.long	Lset247
.set Lset248, Ltypes1-Ltypes_begin      ## Offset in Bucket 11
	.long	Lset248
.set Lset249, Ltypes6-Ltypes_begin      ## Offset in Bucket 12
	.long	Lset249
.set Lset250, Ltypes3-Ltypes_begin      ## Offset in Bucket 12
	.long	Lset250
.set Lset251, Ltypes17-Ltypes_begin     ## Offset in Bucket 12
	.long	Lset251
.set Lset252, Ltypes7-Ltypes_begin      ## Offset in Bucket 12
	.long	Lset252
.set Lset253, Ltypes9-Ltypes_begin      ## Offset in Bucket 12
	.long	Lset253
.set Lset254, Ltypes19-Ltypes_begin     ## Offset in Bucket 12
	.long	Lset254
.set Lset255, Ltypes5-Ltypes_begin      ## Offset in Bucket 12
	.long	Lset255
Ltypes15:
	.long	591                             ## __darwin_time_t
	.long	1                               ## Num DIEs
	.long	893
	.short	22
	.byte	0
	.long	0
Ltypes22:
	.long	759                             ## fpos_t
	.long	1                               ## Num DIEs
	.long	2816
	.short	22
	.byte	0
	.long	0
Ltypes2:
	.long	216                             ## unsigned int
	.long	1                               ## Num DIEs
	.long	271
	.short	36
	.byte	0
	.long	0
Ltypes4:
	.long	320                             ## __darwin_size_t
	.long	1                               ## Num DIEs
	.long	289
	.short	22
	.byte	0
	.long	0
Ltypes24:
	.long	781                             ## __int64_t
	.long	1                               ## Num DIEs
	.long	2838
	.short	22
	.byte	0
	.long	0
Ltypes10:
	.long	387                             ## __v4sf
	.long	1                               ## Num DIEs
	.long	382
	.short	22
	.byte	0
	.long	0
Ltypes25:
	.long	791                             ## long long
	.long	1                               ## Num DIEs
	.long	2849
	.short	36
	.byte	0
	.long	0
Ltypes11:
	.long	394                             ## __storeu_ps
	.long	1                               ## Num DIEs
	.long	398
	.short	19
	.byte	0
	.long	0
Ltypes23:
	.long	766                             ## __darwin_off_t
	.long	1                               ## Num DIEs
	.long	2827
	.short	22
	.byte	0
	.long	0
Ltypes13:
	.long	448                             ## int
	.long	1                               ## Num DIEs
	.long	549
	.short	36
	.byte	0
	.long	0
Ltypes20:
	.long	688                             ## short
	.long	1                               ## Num DIEs
	.long	2703
	.short	36
	.byte	0
	.long	0
Ltypes21:
	.long	704                             ## __sbuf
	.long	1                               ## Num DIEs
	.long	2710
	.short	19
	.byte	0
	.long	0
Ltypes8:
	.long	371                             ## __m128_u
	.long	1                               ## Num DIEs
	.long	348
	.short	22
	.byte	0
	.long	0
Ltypes14:
	.long	575                             ## timespec
	.long	1                               ## Num DIEs
	.long	860
	.short	19
	.byte	0
	.long	0
Ltypes18:
	.long	650                             ## __sFILE
	.long	1                               ## Num DIEs
	.long	2442
	.short	19
	.byte	0
	.long	0
Ltypes0:
	.long	191                             ## char
	.long	1                               ## Num DIEs
	.long	79
	.short	36
	.byte	0
	.long	0
Ltypes16:
	.long	607                             ## long
	.long	1                               ## Num DIEs
	.long	904
	.short	36
	.byte	0
	.long	0
Ltypes12:
	.long	406                             ## double
	.long	1                               ## Num DIEs
	.long	422
	.short	36
	.byte	0
	.long	0
Ltypes26:
	.long	886                             ## clockid_t
	.long	1                               ## Num DIEs
	.long	2961
	.short	22
	.byte	0
	.long	0
Ltypes1:
	.long	196                             ## __ARRAY_SIZE_TYPE__
	.long	1                               ## Num DIEs
	.long	86
	.short	36
	.byte	0
	.long	0
Ltypes6:
	.long	350                             ## float
	.long	1                               ## Num DIEs
	.long	307
	.short	36
	.byte	0
	.long	0
Ltypes3:
	.long	313                             ## size_t
	.long	1                               ## Num DIEs
	.long	278
	.short	22
	.byte	0
	.long	0
Ltypes17:
	.long	645                             ## FILE
	.long	1                               ## Num DIEs
	.long	2431
	.short	22
	.byte	0
	.long	0
Ltypes7:
	.long	356                             ## __loadu_ps
	.long	1                               ## Num DIEs
	.long	324
	.short	19
	.byte	0
	.long	0
Ltypes9:
	.long	380                             ## __m128
	.long	1                               ## Num DIEs
	.long	371
	.short	22
	.byte	0
	.long	0
Ltypes19:
	.long	661                             ## unsigned char
	.long	1                               ## Num DIEs
	.long	2696
	.short	36
	.byte	0
	.long	0
Ltypes5:
	.long	336                             ## unsigned long
	.long	1                               ## Num DIEs
	.long	300
	.short	36
	.byte	0
	.long	0
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
