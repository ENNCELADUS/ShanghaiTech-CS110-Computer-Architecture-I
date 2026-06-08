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
	sub	rsp, 96
	mov	dword ptr [rbp - 4], 0
Ltmp0:
	.loc	1 69 9 prologue_end             ## part2_3.c:69:9
	mov	dword ptr [rbp - 8], 1000000
	.loc	1 70 28                         ## part2_3.c:70:28
	movsxd	rdi, dword ptr [rbp - 8]
	.loc	1 70 38 is_stmt 0               ## part2_3.c:70:38
	shl	rdi, 2
	.loc	1 70 42                         ## part2_3.c:70:42
	shl	rdi, 2
	.loc	1 70 21                         ## part2_3.c:70:21
	call	_malloc
	.loc	1 70 12                         ## part2_3.c:70:12
	mov	qword ptr [rbp - 16], rax
	.loc	1 71 21 is_stmt 1               ## part2_3.c:71:21
	mov	edi, 64
	call	_malloc
	.loc	1 71 12 is_stmt 0               ## part2_3.c:71:12
	mov	qword ptr [rbp - 24], rax
	.loc	1 72 25 is_stmt 1               ## part2_3.c:72:25
	movsxd	rdi, dword ptr [rbp - 8]
	.loc	1 72 35 is_stmt 0               ## part2_3.c:72:35
	shl	rdi, 2
	.loc	1 72 39                         ## part2_3.c:72:39
	shl	rdi, 2
	.loc	1 72 18                         ## part2_3.c:72:18
	call	_malloc
	.loc	1 72 12                         ## part2_3.c:72:12
	mov	qword ptr [rbp - 32], rax
	.loc	1 73 25 is_stmt 1               ## part2_3.c:73:25
	movsxd	rdi, dword ptr [rbp - 8]
	.loc	1 73 35 is_stmt 0               ## part2_3.c:73:35
	shl	rdi, 2
	.loc	1 73 39                         ## part2_3.c:73:39
	shl	rdi, 2
	.loc	1 73 18                         ## part2_3.c:73:18
	call	_malloc
	.loc	1 73 12                         ## part2_3.c:73:12
	mov	qword ptr [rbp - 40], rax
Ltmp1:
	.loc	1 75 14 is_stmt 1               ## part2_3.c:75:14
	mov	dword ptr [rbp - 44], 0
LBB0_1:                                 ## =>This Inner Loop Header: Depth=1
Ltmp2:
	.loc	1 75 19 is_stmt 0               ## part2_3.c:75:19
	mov	eax, dword ptr [rbp - 44]
	.loc	1 75 21                         ## part2_3.c:75:21
	mov	ecx, dword ptr [rbp - 8]
	.loc	1 75 22                         ## part2_3.c:75:22
	shl	ecx, 2
	.loc	1 75 20                         ## part2_3.c:75:20
	cmp	eax, ecx
Ltmp3:
	.loc	1 75 5                          ## part2_3.c:75:5
	jge	LBB0_4
## %bb.2:                               ##   in Loop: Header=BB0_1 Depth=1
Ltmp4:
	.loc	1 75 52                         ## part2_3.c:75:52
	call	_rand
	.loc	1 75 59                         ## part2_3.c:75:59
	mov	ecx, 100
	cdq
	idiv	ecx
	.loc	1 75 44                         ## part2_3.c:75:44
	cvtsi2ss	xmm0, edx
	.loc	1 75 65                         ## part2_3.c:75:65
	movss	xmm1, dword ptr [rip + LCPI0_0] ## xmm1 = [1.0E+1,0.0E+0,0.0E+0,0.0E+0]
	divss	xmm0, xmm1
	.loc	1 75 31                         ## part2_3.c:75:31
	mov	rax, qword ptr [rbp - 16]
	movsxd	rcx, dword ptr [rbp - 44]
	.loc	1 75 41                         ## part2_3.c:75:41
	movss	dword ptr [rax + 4*rcx], xmm0
## %bb.3:                               ##   in Loop: Header=BB0_1 Depth=1
	.loc	1 75 27                         ## part2_3.c:75:27
	mov	eax, dword ptr [rbp - 44]
	add	eax, 1
	mov	dword ptr [rbp - 44], eax
	.loc	1 75 5                          ## part2_3.c:75:5
	jmp	LBB0_1
Ltmp5:
LBB0_4:
	.loc	1 76 14 is_stmt 1               ## part2_3.c:76:14
	mov	dword ptr [rbp - 48], 0
LBB0_5:                                 ## =>This Inner Loop Header: Depth=1
Ltmp6:
	.loc	1 76 20 is_stmt 0               ## part2_3.c:76:20
	cmp	dword ptr [rbp - 48], 16
Ltmp7:
	.loc	1 76 5                          ## part2_3.c:76:5
	jge	LBB0_8
## %bb.6:                               ##   in Loop: Header=BB0_5 Depth=1
Ltmp8:
	.loc	1 76 51                         ## part2_3.c:76:51
	call	_rand
	.loc	1 76 58                         ## part2_3.c:76:58
	mov	ecx, 100
	cdq
	idiv	ecx
	.loc	1 76 43                         ## part2_3.c:76:43
	cvtsi2ss	xmm0, edx
	.loc	1 76 64                         ## part2_3.c:76:64
	movss	xmm1, dword ptr [rip + LCPI0_0] ## xmm1 = [1.0E+1,0.0E+0,0.0E+0,0.0E+0]
	divss	xmm0, xmm1
	.loc	1 76 30                         ## part2_3.c:76:30
	mov	rax, qword ptr [rbp - 24]
	movsxd	rcx, dword ptr [rbp - 48]
	.loc	1 76 40                         ## part2_3.c:76:40
	movss	dword ptr [rax + 4*rcx], xmm0
## %bb.7:                               ##   in Loop: Header=BB0_5 Depth=1
	.loc	1 76 26                         ## part2_3.c:76:26
	mov	eax, dword ptr [rbp - 48]
	add	eax, 1
	mov	dword ptr [rbp - 48], eax
	.loc	1 76 5                          ## part2_3.c:76:5
	jmp	LBB0_5
Ltmp9:
LBB0_8:
	.loc	1 78 16 is_stmt 1               ## part2_3.c:78:16
	mov	rdi, qword ptr [rbp - 16]
	.loc	1 78 24 is_stmt 0               ## part2_3.c:78:24
	mov	rsi, qword ptr [rbp - 24]
	.loc	1 78 32                         ## part2_3.c:78:32
	mov	rdx, qword ptr [rbp - 32]
	.loc	1 78 37                         ## part2_3.c:78:37
	mov	ecx, dword ptr [rbp - 8]
	.loc	1 78 5                          ## part2_3.c:78:5
	call	_naive_mimo
Ltmp10:
	.loc	1 79 13 is_stmt 1               ## part2_3.c:79:13
	mov	dword ptr [rbp - 52], 0
LBB0_9:                                 ## =>This Inner Loop Header: Depth=1
Ltmp11:
	.loc	1 79 18 is_stmt 0               ## part2_3.c:79:18
	mov	eax, dword ptr [rbp - 52]
	.loc	1 79 20                         ## part2_3.c:79:20
	mov	ecx, dword ptr [rbp - 8]
	.loc	1 79 21                         ## part2_3.c:79:21
	shl	ecx, 2
	.loc	1 79 19                         ## part2_3.c:79:19
	cmp	eax, ecx
Ltmp12:
	.loc	1 79 5                          ## part2_3.c:79:5
	jge	LBB0_12
## %bb.10:                              ##   in Loop: Header=BB0_9 Depth=1
Ltmp13:
	.loc	1 79 30                         ## part2_3.c:79:30
	mov	rax, qword ptr [rbp - 40]
	movsxd	rcx, dword ptr [rbp - 52]
	.loc	1 79 37                         ## part2_3.c:79:37
	xorps	xmm0, xmm0
	movss	dword ptr [rax + 4*rcx], xmm0
## %bb.11:                              ##   in Loop: Header=BB0_9 Depth=1
	.loc	1 79 26                         ## part2_3.c:79:26
	mov	eax, dword ptr [rbp - 52]
	add	eax, 1
	mov	dword ptr [rbp - 52], eax
	.loc	1 79 5                          ## part2_3.c:79:5
	jmp	LBB0_9
Ltmp14:
LBB0_12:
	.loc	1 80 27 is_stmt 1               ## part2_3.c:80:27
	mov	rdi, qword ptr [rbp - 16]
	.loc	1 80 35 is_stmt 0               ## part2_3.c:80:35
	mov	rsi, qword ptr [rbp - 24]
	.loc	1 80 43                         ## part2_3.c:80:43
	mov	rdx, qword ptr [rbp - 40]
	.loc	1 80 48                         ## part2_3.c:80:48
	mov	ecx, dword ptr [rbp - 8]
	.loc	1 80 5                          ## part2_3.c:80:5
	call	_loop_unroll_simd_mimo
	.loc	1 82 9 is_stmt 1                ## part2_3.c:82:9
	mov	dword ptr [rbp - 56], 0
	.loc	1 83 64                         ## part2_3.c:83:64
	mov	rsi, qword ptr [rbp - 32]
	.loc	1 83 69 is_stmt 0               ## part2_3.c:83:69
	mov	rdx, qword ptr [rbp - 40]
	.loc	1 83 15                         ## part2_3.c:83:15
	lea	rdi, [rip + L_.str]
	mov	ecx, 3
	call	_check_close
	.loc	1 83 12                         ## part2_3.c:83:12
	or	eax, dword ptr [rbp - 56]
	mov	dword ptr [rbp - 56], eax
Ltmp15:
	.loc	1 84 9 is_stmt 1                ## part2_3.c:84:9
	cmp	dword ptr [rbp - 56], 0
Ltmp16:
	.loc	1 84 9 is_stmt 0                ## part2_3.c:84:9
	je	LBB0_14
## %bb.13:
Ltmp17:
	.loc	1 84 17                         ## part2_3.c:84:17
	mov	dword ptr [rbp - 4], 1
	jmp	LBB0_15
Ltmp18:
LBB0_14:
	.loc	1 86 17 is_stmt 1               ## part2_3.c:86:17
	call	_now_sec
	.loc	1 86 12 is_stmt 0               ## part2_3.c:86:12
	movsd	qword ptr [rbp - 64], xmm0
	.loc	1 87 16 is_stmt 1               ## part2_3.c:87:16
	mov	rdi, qword ptr [rbp - 16]
	.loc	1 87 24 is_stmt 0               ## part2_3.c:87:24
	mov	rsi, qword ptr [rbp - 24]
	.loc	1 87 32                         ## part2_3.c:87:32
	mov	rdx, qword ptr [rbp - 32]
	.loc	1 87 37                         ## part2_3.c:87:37
	mov	ecx, dword ptr [rbp - 8]
	.loc	1 87 5                          ## part2_3.c:87:5
	call	_naive_mimo
	.loc	1 88 17 is_stmt 1               ## part2_3.c:88:17
	call	_now_sec
	.loc	1 88 12 is_stmt 0               ## part2_3.c:88:12
	movsd	qword ptr [rbp - 72], xmm0
	.loc	1 89 25 is_stmt 1               ## part2_3.c:89:25
	movsd	xmm0, qword ptr [rbp - 72]      ## xmm0 = mem[0],zero
	.loc	1 89 28 is_stmt 0               ## part2_3.c:89:28
	subsd	xmm0, qword ptr [rbp - 64]
	.loc	1 89 12                         ## part2_3.c:89:12
	movsd	qword ptr [rbp - 80], xmm0
	.loc	1 90 34 is_stmt 1               ## part2_3.c:90:34
	movsd	xmm0, qword ptr [rbp - 80]      ## xmm0 = mem[0],zero
	.loc	1 90 5 is_stmt 0                ## part2_3.c:90:5
	lea	rdi, [rip + L_.str.1]
	mov	al, 1
	call	_printf
	.loc	1 92 10 is_stmt 1               ## part2_3.c:92:10
	call	_now_sec
	.loc	1 92 8 is_stmt 0                ## part2_3.c:92:8
	movsd	qword ptr [rbp - 64], xmm0
	.loc	1 93 27 is_stmt 1               ## part2_3.c:93:27
	mov	rdi, qword ptr [rbp - 16]
	.loc	1 93 35 is_stmt 0               ## part2_3.c:93:35
	mov	rsi, qword ptr [rbp - 24]
	.loc	1 93 43                         ## part2_3.c:93:43
	mov	rdx, qword ptr [rbp - 40]
	.loc	1 93 48                         ## part2_3.c:93:48
	mov	ecx, dword ptr [rbp - 8]
	.loc	1 93 5                          ## part2_3.c:93:5
	call	_loop_unroll_simd_mimo
	.loc	1 94 10 is_stmt 1               ## part2_3.c:94:10
	call	_now_sec
	.loc	1 94 8 is_stmt 0                ## part2_3.c:94:8
	movsd	qword ptr [rbp - 72], xmm0
	.loc	1 95 24 is_stmt 1               ## part2_3.c:95:24
	movsd	xmm0, qword ptr [rbp - 72]      ## xmm0 = mem[0],zero
	.loc	1 95 27 is_stmt 0               ## part2_3.c:95:27
	subsd	xmm0, qword ptr [rbp - 64]
	.loc	1 95 12                         ## part2_3.c:95:12
	movsd	qword ptr [rbp - 88], xmm0
	.loc	1 96 45 is_stmt 1               ## part2_3.c:96:45
	movsd	xmm0, qword ptr [rbp - 88]      ## xmm0 = mem[0],zero
	.loc	1 96 5 is_stmt 0                ## part2_3.c:96:5
	lea	rdi, [rip + L_.str.2]
	mov	al, 1
	call	_printf
	.loc	1 97 32 is_stmt 1               ## part2_3.c:97:32
	movsd	xmm0, qword ptr [rbp - 80]      ## xmm0 = mem[0],zero
	.loc	1 97 43 is_stmt 0               ## part2_3.c:97:43
	divsd	xmm0, qword ptr [rbp - 88]
	.loc	1 97 5                          ## part2_3.c:97:5
	lea	rdi, [rip + L_.str.3]
	mov	al, 1
	call	_printf
	.loc	1 98 5 is_stmt 1                ## part2_3.c:98:5
	mov	dword ptr [rbp - 4], 0
LBB0_15:
	.loc	1 99 1                          ## part2_3.c:99:1
	mov	eax, dword ptr [rbp - 4]
	.loc	1 99 1 epilogue_begin is_stmt 0 ## part2_3.c:99:1
	add	rsp, 96
	pop	rbp
	ret
Ltmp19:
Lfunc_end0:
	.cfi_endproc
                                        ## -- End function
	.p2align	4, 0x90                         ## -- Begin function naive_mimo
_naive_mimo:                            ## @naive_mimo
Lfunc_begin1:
	.loc	1 21 0 is_stmt 1                ## part2_3.c:21:0
	.cfi_startproc
## %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
	mov	qword ptr [rbp - 8], rdi
	mov	qword ptr [rbp - 16], rsi
	mov	qword ptr [rbp - 24], rdx
	mov	dword ptr [rbp - 28], ecx
Ltmp20:
	.loc	1 22 14 prologue_end            ## part2_3.c:22:14
	mov	dword ptr [rbp - 32], 0
LBB1_1:                                 ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB1_3 Depth 2
                                        ##       Child Loop BB1_5 Depth 3
Ltmp21:
	.loc	1 22 21 is_stmt 0               ## part2_3.c:22:21
	mov	eax, dword ptr [rbp - 32]
	.loc	1 22 23                         ## part2_3.c:22:23
	cmp	eax, dword ptr [rbp - 28]
Ltmp22:
	.loc	1 22 5                          ## part2_3.c:22:5
	jge	LBB1_12
## %bb.2:                               ##   in Loop: Header=BB1_1 Depth=1
Ltmp23:
	.loc	1 23 18 is_stmt 1               ## part2_3.c:23:18
	mov	dword ptr [rbp - 36], 0
LBB1_3:                                 ##   Parent Loop BB1_1 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB1_5 Depth 3
Ltmp24:
	.loc	1 23 27 is_stmt 0               ## part2_3.c:23:27
	cmp	dword ptr [rbp - 36], 4
Ltmp25:
	.loc	1 23 9                          ## part2_3.c:23:9
	jge	LBB1_10
## %bb.4:                               ##   in Loop: Header=BB1_3 Depth=2
Ltmp26:
	.loc	1 24 19 is_stmt 1               ## part2_3.c:24:19
	xorps	xmm0, xmm0
	movss	dword ptr [rbp - 40], xmm0
Ltmp27:
	.loc	1 25 22                         ## part2_3.c:25:22
	mov	dword ptr [rbp - 44], 0
LBB1_5:                                 ##   Parent Loop BB1_1 Depth=1
                                        ##     Parent Loop BB1_3 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
Ltmp28:
	.loc	1 25 31 is_stmt 0               ## part2_3.c:25:31
	cmp	dword ptr [rbp - 44], 4
Ltmp29:
	.loc	1 25 13                         ## part2_3.c:25:13
	jge	LBB1_8
## %bb.6:                               ##   in Loop: Header=BB1_5 Depth=3
Ltmp30:
	.loc	1 26 24 is_stmt 1               ## part2_3.c:26:24
	mov	rax, qword ptr [rbp - 8]
	.loc	1 26 31 is_stmt 0               ## part2_3.c:26:31
	mov	ecx, dword ptr [rbp - 32]
	.loc	1 26 33                         ## part2_3.c:26:33
	shl	ecx, 2
	.loc	1 26 37                         ## part2_3.c:26:37
	add	ecx, dword ptr [rbp - 44]
	.loc	1 26 24                         ## part2_3.c:26:24
	movsxd	rcx, ecx
	movss	xmm0, dword ptr [rax + 4*rcx]   ## xmm0 = mem[0],zero,zero,zero
	.loc	1 26 44                         ## part2_3.c:26:44
	mov	rax, qword ptr [rbp - 16]
	.loc	1 26 51                         ## part2_3.c:26:51
	mov	ecx, dword ptr [rbp - 44]
	.loc	1 26 53                         ## part2_3.c:26:53
	shl	ecx, 2
	.loc	1 26 57                         ## part2_3.c:26:57
	add	ecx, dword ptr [rbp - 36]
	.loc	1 26 44                         ## part2_3.c:26:44
	movsxd	rcx, ecx
	movss	xmm2, dword ptr [rax + 4*rcx]   ## xmm2 = mem[0],zero,zero,zero
	.loc	1 26 21                         ## part2_3.c:26:21
	movss	xmm1, dword ptr [rbp - 40]      ## xmm1 = mem[0],zero,zero,zero
	mulss	xmm0, xmm2
	addss	xmm0, xmm1
	movss	dword ptr [rbp - 40], xmm0
Ltmp31:
## %bb.7:                               ##   in Loop: Header=BB1_5 Depth=3
	.loc	1 25 36 is_stmt 1               ## part2_3.c:25:36
	mov	eax, dword ptr [rbp - 44]
	add	eax, 1
	mov	dword ptr [rbp - 44], eax
	.loc	1 25 13 is_stmt 0               ## part2_3.c:25:13
	jmp	LBB1_5
Ltmp32:
LBB1_8:                                 ##   in Loop: Header=BB1_3 Depth=2
	.loc	1 28 34 is_stmt 1               ## part2_3.c:28:34
	movss	xmm0, dword ptr [rbp - 40]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 28 13 is_stmt 0               ## part2_3.c:28:13
	mov	rax, qword ptr [rbp - 24]
	.loc	1 28 21                         ## part2_3.c:28:21
	mov	ecx, dword ptr [rbp - 32]
	.loc	1 28 23                         ## part2_3.c:28:23
	shl	ecx, 2
	.loc	1 28 27                         ## part2_3.c:28:27
	add	ecx, dword ptr [rbp - 36]
	.loc	1 28 13                         ## part2_3.c:28:13
	movsxd	rcx, ecx
	.loc	1 28 32                         ## part2_3.c:28:32
	movss	dword ptr [rax + 4*rcx], xmm0
Ltmp33:
## %bb.9:                               ##   in Loop: Header=BB1_3 Depth=2
	.loc	1 23 32 is_stmt 1               ## part2_3.c:23:32
	mov	eax, dword ptr [rbp - 36]
	add	eax, 1
	mov	dword ptr [rbp - 36], eax
	.loc	1 23 9 is_stmt 0                ## part2_3.c:23:9
	jmp	LBB1_3
Ltmp34:
LBB1_10:                                ##   in Loop: Header=BB1_1 Depth=1
	.loc	1 30 5 is_stmt 1                ## part2_3.c:30:5
	jmp	LBB1_11
Ltmp35:
LBB1_11:                                ##   in Loop: Header=BB1_1 Depth=1
	.loc	1 22 28                         ## part2_3.c:22:28
	mov	eax, dword ptr [rbp - 32]
	add	eax, 1
	mov	dword ptr [rbp - 32], eax
	.loc	1 22 5 is_stmt 0                ## part2_3.c:22:5
	jmp	LBB1_1
Ltmp36:
LBB1_12:
	.loc	1 31 1 epilogue_begin is_stmt 1 ## part2_3.c:31:1
	pop	rbp
	ret
Ltmp37:
Lfunc_end1:
	.cfi_endproc
                                        ## -- End function
	.p2align	4, 0x90                         ## -- Begin function loop_unroll_simd_mimo
_loop_unroll_simd_mimo:                 ## @loop_unroll_simd_mimo
Lfunc_begin2:
	.loc	1 33 0                          ## part2_3.c:33:0
	.cfi_startproc
## %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
	sub	rsp, 512
	mov	qword ptr [rbp - 424], rdi
	mov	qword ptr [rbp - 432], rsi
	mov	qword ptr [rbp - 440], rdx
	mov	dword ptr [rbp - 444], ecx
Ltmp38:
	.loc	1 35 33 prologue_end            ## part2_3.c:35:33
	mov	rax, qword ptr [rbp - 432]
	.loc	1 35 19 is_stmt 0               ## part2_3.c:35:19
	mov	qword ptr [rbp - 392], rax
	mov	rax, qword ptr [rbp - 392]
	movups	xmm0, xmmword ptr [rax]
	.loc	1 35 12                         ## part2_3.c:35:12
	movaps	xmmword ptr [rbp - 464], xmm0
	.loc	1 36 33 is_stmt 1               ## part2_3.c:36:33
	mov	rax, qword ptr [rbp - 432]
	add	rax, 16
	.loc	1 36 19 is_stmt 0               ## part2_3.c:36:19
	mov	qword ptr [rbp - 400], rax
	mov	rax, qword ptr [rbp - 400]
	movups	xmm0, xmmword ptr [rax]
	.loc	1 36 12                         ## part2_3.c:36:12
	movaps	xmmword ptr [rbp - 480], xmm0
	.loc	1 37 33 is_stmt 1               ## part2_3.c:37:33
	mov	rax, qword ptr [rbp - 432]
	add	rax, 32
	.loc	1 37 19 is_stmt 0               ## part2_3.c:37:19
	mov	qword ptr [rbp - 408], rax
	mov	rax, qword ptr [rbp - 408]
	movups	xmm0, xmmword ptr [rax]
	.loc	1 37 12                         ## part2_3.c:37:12
	movaps	xmmword ptr [rbp - 496], xmm0
	.loc	1 38 33 is_stmt 1               ## part2_3.c:38:33
	mov	rax, qword ptr [rbp - 432]
	add	rax, 48
	.loc	1 38 19 is_stmt 0               ## part2_3.c:38:19
	mov	qword ptr [rbp - 416], rax
	mov	rax, qword ptr [rbp - 416]
	movups	xmm0, xmmword ptr [rax]
	.loc	1 38 12                         ## part2_3.c:38:12
	movaps	xmmword ptr [rbp - 512], xmm0
Ltmp39:
	.loc	1 40 14 is_stmt 1               ## part2_3.c:40:14
	mov	dword ptr [rbp - 516], 0
LBB2_1:                                 ## =>This Inner Loop Header: Depth=1
Ltmp40:
	.loc	1 40 21 is_stmt 0               ## part2_3.c:40:21
	mov	eax, dword ptr [rbp - 516]
	.loc	1 40 23                         ## part2_3.c:40:23
	cmp	eax, dword ptr [rbp - 444]
Ltmp41:
	.loc	1 40 5                          ## part2_3.c:40:5
	jge	LBB2_4
## %bb.2:                               ##   in Loop: Header=BB2_1 Depth=1
Ltmp42:
	.loc	1 41 28 is_stmt 1               ## part2_3.c:41:28
	mov	rax, qword ptr [rbp - 424]
	.loc	1 41 35 is_stmt 0               ## part2_3.c:41:35
	mov	ecx, dword ptr [rbp - 516]
	.loc	1 41 37                         ## part2_3.c:41:37
	shl	ecx, 2
	.loc	1 41 28                         ## part2_3.c:41:28
	movsxd	rcx, ecx
	lea	rax, [rax + 4*rcx]
	.loc	1 41 22                         ## part2_3.c:41:22
	mov	qword ptr [rbp - 528], rax
	.loc	1 42 46 is_stmt 1               ## part2_3.c:42:46
	mov	rax, qword ptr [rbp - 528]
	movss	xmm0, dword ptr [rax]           ## xmm0 = mem[0],zero,zero,zero
	.loc	1 42 34 is_stmt 0               ## part2_3.c:42:34
	movss	dword ptr [rbp - 132], xmm0
	movss	xmm0, dword ptr [rbp - 132]     ## xmm0 = mem[0],zero,zero,zero
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	movaps	xmmword ptr [rbp - 160], xmm0
	movaps	xmm1, xmmword ptr [rbp - 160]
	.loc	1 42 54                         ## part2_3.c:42:54
	movaps	xmm0, xmmword ptr [rbp - 464]
	.loc	1 42 23                         ## part2_3.c:42:23
	movaps	xmmword ptr [rbp - 272], xmm1
	movaps	xmmword ptr [rbp - 288], xmm0
	movaps	xmm0, xmmword ptr [rbp - 272]
	movaps	xmm1, xmmword ptr [rbp - 288]
	mulps	xmm0, xmm1
	.loc	1 42 16                         ## part2_3.c:42:16
	movaps	xmmword ptr [rbp - 544], xmm0
	.loc	1 43 46 is_stmt 1               ## part2_3.c:43:46
	mov	rax, qword ptr [rbp - 528]
	movss	xmm0, dword ptr [rax + 4]       ## xmm0 = mem[0],zero,zero,zero
	.loc	1 43 34 is_stmt 0               ## part2_3.c:43:34
	movss	dword ptr [rbp - 164], xmm0
	movss	xmm0, dword ptr [rbp - 164]     ## xmm0 = mem[0],zero,zero,zero
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	movaps	xmmword ptr [rbp - 192], xmm0
	movaps	xmm1, xmmword ptr [rbp - 192]
	.loc	1 43 54                         ## part2_3.c:43:54
	movaps	xmm0, xmmword ptr [rbp - 480]
	.loc	1 43 23                         ## part2_3.c:43:23
	movaps	xmmword ptr [rbp - 304], xmm1
	movaps	xmmword ptr [rbp - 320], xmm0
	movaps	xmm0, xmmword ptr [rbp - 304]
	movaps	xmm1, xmmword ptr [rbp - 320]
	mulps	xmm0, xmm1
	.loc	1 43 16                         ## part2_3.c:43:16
	movaps	xmmword ptr [rbp - 560], xmm0
	.loc	1 44 46 is_stmt 1               ## part2_3.c:44:46
	mov	rax, qword ptr [rbp - 528]
	movss	xmm0, dword ptr [rax + 8]       ## xmm0 = mem[0],zero,zero,zero
	.loc	1 44 34 is_stmt 0               ## part2_3.c:44:34
	movss	dword ptr [rbp - 196], xmm0
	movss	xmm0, dword ptr [rbp - 196]     ## xmm0 = mem[0],zero,zero,zero
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	movaps	xmmword ptr [rbp - 224], xmm0
	movaps	xmm1, xmmword ptr [rbp - 224]
	.loc	1 44 54                         ## part2_3.c:44:54
	movaps	xmm0, xmmword ptr [rbp - 496]
	.loc	1 44 23                         ## part2_3.c:44:23
	movaps	xmmword ptr [rbp - 336], xmm1
	movaps	xmmword ptr [rbp - 352], xmm0
	movaps	xmm0, xmmword ptr [rbp - 336]
	movaps	xmm1, xmmword ptr [rbp - 352]
	mulps	xmm0, xmm1
	.loc	1 44 16                         ## part2_3.c:44:16
	movaps	xmmword ptr [rbp - 576], xmm0
	.loc	1 45 46 is_stmt 1               ## part2_3.c:45:46
	mov	rax, qword ptr [rbp - 528]
	movss	xmm0, dword ptr [rax + 12]      ## xmm0 = mem[0],zero,zero,zero
	.loc	1 45 34 is_stmt 0               ## part2_3.c:45:34
	movss	dword ptr [rbp - 240], xmm0
	movaps	xmm0, xmmword ptr [rbp - 240]
	shufps	xmm0, xmm0, 0                   ## xmm0 = xmm0[0,0,0,0]
	movaps	xmmword ptr [rbp - 256], xmm0
	movaps	xmm1, xmmword ptr [rbp - 256]
	.loc	1 45 54                         ## part2_3.c:45:54
	movaps	xmm0, xmmword ptr [rbp - 512]
	.loc	1 45 23                         ## part2_3.c:45:23
	movaps	xmmword ptr [rbp - 368], xmm1
	movaps	xmmword ptr [rbp - 384], xmm0
	movaps	xmm0, xmmword ptr [rbp - 368]
	mulps	xmm0, xmmword ptr [rbp - 384]
	.loc	1 45 16                         ## part2_3.c:45:16
	movaps	xmmword ptr [rbp - 592], xmm0
	.loc	1 47 35 is_stmt 1               ## part2_3.c:47:35
	movaps	xmm1, xmmword ptr [rbp - 544]
	.loc	1 47 41 is_stmt 0               ## part2_3.c:47:41
	movaps	xmm0, xmmword ptr [rbp - 560]
	.loc	1 47 24                         ## part2_3.c:47:24
	movaps	xmmword ptr [rbp - 48], xmm1
	movaps	xmmword ptr [rbp - 64], xmm0
	movaps	xmm0, xmmword ptr [rbp - 48]
	addps	xmm0, xmmword ptr [rbp - 64]
	.loc	1 47 16                         ## part2_3.c:47:16
	movaps	xmmword ptr [rbp - 608], xmm0
	.loc	1 48 35 is_stmt 1               ## part2_3.c:48:35
	movaps	xmm1, xmmword ptr [rbp - 576]
	.loc	1 48 41 is_stmt 0               ## part2_3.c:48:41
	movaps	xmm0, xmmword ptr [rbp - 592]
	.loc	1 48 24                         ## part2_3.c:48:24
	movaps	xmmword ptr [rbp - 80], xmm1
	movaps	xmmword ptr [rbp - 96], xmm0
	movaps	xmm0, xmmword ptr [rbp - 80]
	addps	xmm0, xmmword ptr [rbp - 96]
	.loc	1 48 16                         ## part2_3.c:48:16
	movaps	xmmword ptr [rbp - 624], xmm0
	.loc	1 49 33 is_stmt 1               ## part2_3.c:49:33
	movaps	xmm1, xmmword ptr [rbp - 608]
	.loc	1 49 40 is_stmt 0               ## part2_3.c:49:40
	movaps	xmm0, xmmword ptr [rbp - 624]
	.loc	1 49 22                         ## part2_3.c:49:22
	movaps	xmmword ptr [rbp - 112], xmm1
	movaps	xmmword ptr [rbp - 128], xmm0
	movaps	xmm0, xmmword ptr [rbp - 112]
	addps	xmm0, xmmword ptr [rbp - 128]
	.loc	1 49 16                         ## part2_3.c:49:16
	movaps	xmmword ptr [rbp - 640], xmm0
	.loc	1 50 24 is_stmt 1               ## part2_3.c:50:24
	mov	rax, qword ptr [rbp - 440]
	.loc	1 50 32 is_stmt 0               ## part2_3.c:50:32
	mov	ecx, dword ptr [rbp - 516]
	.loc	1 50 34                         ## part2_3.c:50:34
	shl	ecx, 2
	.loc	1 50 24                         ## part2_3.c:50:24
	movsxd	rcx, ecx
	shl	rcx, 2
	add	rax, rcx
	.loc	1 50 40                         ## part2_3.c:50:40
	movaps	xmm0, xmmword ptr [rbp - 640]
	.loc	1 50 9                          ## part2_3.c:50:9
	mov	qword ptr [rbp - 8], rax
	movaps	xmmword ptr [rbp - 32], xmm0
	movaps	xmm0, xmmword ptr [rbp - 32]
	mov	rax, qword ptr [rbp - 8]
	movups	xmmword ptr [rax], xmm0
Ltmp43:
## %bb.3:                               ##   in Loop: Header=BB2_1 Depth=1
	.loc	1 40 28 is_stmt 1               ## part2_3.c:40:28
	mov	eax, dword ptr [rbp - 516]
	add	eax, 1
	mov	dword ptr [rbp - 516], eax
	.loc	1 40 5 is_stmt 0                ## part2_3.c:40:5
	jmp	LBB2_1
Ltmp44:
LBB2_4:
	.loc	1 55 1 epilogue_begin is_stmt 1 ## part2_3.c:55:1
	add	rsp, 512
	pop	rbp
	ret
Ltmp45:
Lfunc_end2:
	.cfi_endproc
                                        ## -- End function
	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0                          ## -- Begin function check_close
LCPI3_0:
	.long	0x38d1b717                      ## float 9.99999974E-5
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0
LCPI3_1:
	.long	0x7fffffff                      ## float NaN
	.long	0x7fffffff                      ## float NaN
	.long	0x7fffffff                      ## float NaN
	.long	0x7fffffff                      ## float NaN
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	4, 0x90
_check_close:                           ## @check_close
Lfunc_begin3:
	.loc	1 57 0                          ## part2_3.c:57:0
	.cfi_startproc
## %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
	sub	rsp, 48
	mov	qword ptr [rbp - 16], rdi
	mov	qword ptr [rbp - 24], rsi
	mov	qword ptr [rbp - 32], rdx
	mov	dword ptr [rbp - 36], ecx
Ltmp46:
	.loc	1 58 14 prologue_end            ## part2_3.c:58:14
	mov	dword ptr [rbp - 40], 0
LBB3_1:                                 ## =>This Inner Loop Header: Depth=1
Ltmp47:
	.loc	1 58 21 is_stmt 0               ## part2_3.c:58:21
	mov	eax, dword ptr [rbp - 40]
	.loc	1 58 25                         ## part2_3.c:58:25
	mov	ecx, dword ptr [rbp - 36]
	.loc	1 58 26                         ## part2_3.c:58:26
	shl	ecx, 2
	.loc	1 58 23                         ## part2_3.c:58:23
	cmp	eax, ecx
Ltmp48:
	.loc	1 58 5                          ## part2_3.c:58:5
	jge	LBB3_6
## %bb.2:                               ##   in Loop: Header=BB3_1 Depth=1
Ltmp49:
	.loc	1 59 19 is_stmt 1               ## part2_3.c:59:19
	mov	rax, qword ptr [rbp - 24]
	movsxd	rcx, dword ptr [rbp - 40]
	movss	xmm0, dword ptr [rax + 4*rcx]   ## xmm0 = mem[0],zero,zero,zero
	.loc	1 59 28 is_stmt 0               ## part2_3.c:59:28
	mov	rax, qword ptr [rbp - 32]
	movsxd	rcx, dword ptr [rbp - 40]
	.loc	1 59 26                         ## part2_3.c:59:26
	subss	xmm0, dword ptr [rax + 4*rcx]
	.loc	1 59 13                         ## part2_3.c:59:13
	movaps	xmm1, xmmword ptr [rip + LCPI3_1] ## xmm1 = [NaN,NaN,NaN,NaN]
	pand	xmm0, xmm1
Ltmp50:
	.loc	1 59 13                         ## part2_3.c:59:13
	movss	xmm1, dword ptr [rip + LCPI3_0] ## xmm1 = [9.99999974E-5,0.0E+0,0.0E+0,0.0E+0]
Ltmp51:
	.loc	1 59 36                         ## part2_3.c:59:36
	ucomiss	xmm0, xmm1
Ltmp52:
	.loc	1 59 13                         ## part2_3.c:59:13
	jbe	LBB3_4
## %bb.3:
Ltmp53:
	.loc	1 60 21 is_stmt 1               ## part2_3.c:60:21
	mov	rax, qword ptr [rip + ___stderrp@GOTPCREL]
	mov	rdi, qword ptr [rax]
	.loc	1 60 69 is_stmt 0               ## part2_3.c:60:69
	mov	rdx, qword ptr [rbp - 16]
	.loc	1 60 75                         ## part2_3.c:60:75
	mov	ecx, dword ptr [rbp - 40]
	.loc	1 60 78                         ## part2_3.c:60:78
	mov	rax, qword ptr [rbp - 24]
	movsxd	rsi, dword ptr [rbp - 40]
	movss	xmm0, dword ptr [rax + 4*rsi]   ## xmm0 = mem[0],zero,zero,zero
	cvtss2sd	xmm0, xmm0
	.loc	1 60 86                         ## part2_3.c:60:86
	mov	rax, qword ptr [rbp - 32]
	movsxd	rsi, dword ptr [rbp - 40]
	movss	xmm1, dword ptr [rax + 4*rsi]   ## xmm1 = mem[0],zero,zero,zero
	cvtss2sd	xmm1, xmm1
	.loc	1 60 13                         ## part2_3.c:60:13
	lea	rsi, [rip + L_.str.4]
	mov	al, 2
	call	_fprintf
	.loc	1 61 13 is_stmt 1               ## part2_3.c:61:13
	mov	dword ptr [rbp - 4], 1
	jmp	LBB3_7
Ltmp54:
LBB3_4:                                 ##   in Loop: Header=BB3_1 Depth=1
	.loc	1 63 5                          ## part2_3.c:63:5
	jmp	LBB3_5
Ltmp55:
LBB3_5:                                 ##   in Loop: Header=BB3_1 Depth=1
	.loc	1 58 30                         ## part2_3.c:58:30
	mov	eax, dword ptr [rbp - 40]
	add	eax, 1
	mov	dword ptr [rbp - 40], eax
	.loc	1 58 5 is_stmt 0                ## part2_3.c:58:5
	jmp	LBB3_1
Ltmp56:
LBB3_6:
	.loc	1 64 26 is_stmt 1               ## part2_3.c:64:26
	mov	rsi, qword ptr [rbp - 16]
	.loc	1 64 5 is_stmt 0                ## part2_3.c:64:5
	lea	rdi, [rip + L_.str.5]
	mov	al, 0
	call	_printf
	.loc	1 65 5 is_stmt 1                ## part2_3.c:65:5
	mov	dword ptr [rbp - 4], 0
LBB3_7:
	.loc	1 66 1                          ## part2_3.c:66:1
	mov	eax, dword ptr [rbp - 4]
	.loc	1 66 1 epilogue_begin is_stmt 0 ## part2_3.c:66:1
	add	rsp, 48
	pop	rbp
	ret
Ltmp57:
Lfunc_end3:
	.cfi_endproc
                                        ## -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ## -- Begin function now_sec
LCPI4_0:
	.quad	0x41cdcd6500000000              ## double 1.0E+9
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	4, 0x90
_now_sec:                               ## @now_sec
Lfunc_begin4:
	.loc	1 15 0 is_stmt 1                ## part2_3.c:15:0
	.cfi_startproc
## %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
	sub	rsp, 16
Ltmp58:
	.loc	1 17 5 prologue_end             ## part2_3.c:17:5
	mov	edi, 6
	lea	rsi, [rbp - 16]
	call	_clock_gettime
	.loc	1 18 12                         ## part2_3.c:18:12
	cvtsi2sd	xmm0, qword ptr [rbp - 16]
	.loc	1 18 32 is_stmt 0               ## part2_3.c:18:32
	cvtsi2sd	xmm1, qword ptr [rbp - 8]
	.loc	1 18 51                         ## part2_3.c:18:51
	movsd	xmm2, qword ptr [rip + LCPI4_0] ## xmm2 = [1.0E+9,0.0E+0]
	divsd	xmm1, xmm2
	.loc	1 18 30                         ## part2_3.c:18:30
	addsd	xmm0, xmm1
	.loc	1 18 5 epilogue_begin           ## part2_3.c:18:5
	add	rsp, 16
	pop	rbp
	ret
Ltmp59:
Lfunc_end4:
	.cfi_endproc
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

	.file	6 "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/sys/_types" "_timespec.h"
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
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	64                              ## DW_AT_frame_base
	.byte	24                              ## DW_FORM_exprloc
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
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	16                              ## Abbreviation Code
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
	.byte	17                              ## Abbreviation Code
	.byte	11                              ## DW_TAG_lexical_block
	.byte	1                               ## DW_CHILDREN_yes
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	18                              ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	1                               ## DW_CHILDREN_yes
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	64                              ## DW_AT_frame_base
	.byte	24                              ## DW_FORM_exprloc
	.byte	3                               ## DW_AT_name
	.byte	14                              ## DW_FORM_strp
	.byte	58                              ## DW_AT_decl_file
	.byte	11                              ## DW_FORM_data1
	.byte	59                              ## DW_AT_decl_line
	.byte	11                              ## DW_FORM_data1
	.byte	39                              ## DW_AT_prototyped
	.byte	25                              ## DW_FORM_flag_present
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	19                              ## Abbreviation Code
	.byte	5                               ## DW_TAG_formal_parameter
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
	.byte	20                              ## Abbreviation Code
	.byte	46                              ## DW_TAG_subprogram
	.byte	1                               ## DW_CHILDREN_yes
	.byte	17                              ## DW_AT_low_pc
	.byte	1                               ## DW_FORM_addr
	.byte	18                              ## DW_AT_high_pc
	.byte	6                               ## DW_FORM_data4
	.byte	64                              ## DW_AT_frame_base
	.byte	24                              ## DW_FORM_exprloc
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
	.byte	0                               ## EOM(1)
	.byte	0                               ## EOM(2)
	.byte	21                              ## Abbreviation Code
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
	.byte	22                              ## Abbreviation Code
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
	.byte	0                               ## EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
.set Lset0, Ldebug_info_end0-Ldebug_info_start0 ## Length of Unit
	.long	Lset0
Ldebug_info_start0:
	.short	4                               ## DWARF version number
.set Lset1, Lsection_abbrev-Lsection_abbrev ## Offset Into Abbrev. Section
	.long	Lset1
	.byte	8                               ## Address Size (in bytes)
	.byte	1                               ## Abbrev [1] 0xb:0x578 DW_TAG_compile_unit
	.long	0                               ## DW_AT_producer
	.short	29                              ## DW_AT_language
	.long	47                              ## DW_AT_name
	.long	57                              ## DW_AT_LLVM_sysroot
	.long	109                             ## DW_AT_APPLE_sdk
.set Lset2, Lline_table_start0-Lsection_line ## DW_AT_stmt_list
	.long	Lset2
	.long	120                             ## DW_AT_comp_dir
	.quad	Lfunc_begin0                    ## DW_AT_low_pc
.set Lset3, Lfunc_end4-Lfunc_begin0     ## DW_AT_high_pc
	.long	Lset3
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
	.byte	15                              ## Abbrev [15] 0x1ad:0xfd DW_TAG_subprogram
	.quad	Lfunc_begin0                    ## DW_AT_low_pc
.set Lset4, Lfunc_end0-Lfunc_begin0     ## DW_AT_high_pc
	.long	Lset4
	.byte	1                               ## DW_AT_frame_base
	.byte	86
	.long	413                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	68                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	1327                            ## DW_AT_type
                                        ## DW_AT_external
	.byte	16                              ## Abbrev [16] 0x1c6:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	120
	.long	475                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	69                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x1d4:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	112
	.long	477                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	70                              ## DW_AT_decl_line
	.long	1334                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x1e2:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	104
	.long	484                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	71                              ## DW_AT_decl_line
	.long	1334                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x1f0:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	96
	.long	491                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	72                              ## DW_AT_decl_line
	.long	1334                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x1fe:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	88
	.long	495                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	73                              ## DW_AT_decl_line
	.long	1334                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x20c:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	72
	.long	501                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	82                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x21a:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	64
	.long	508                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	86                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x228:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\270\177"
	.long	511                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	88                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x237:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\260\177"
	.long	514                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	89                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x246:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\250\177"
	.long	525                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	95                              ## DW_AT_decl_line
	.long	422                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x255:0x1c DW_TAG_lexical_block
	.quad	Ltmp1                           ## DW_AT_low_pc
.set Lset5, Ltmp5-Ltmp1                 ## DW_AT_high_pc
	.long	Lset5
	.byte	16                              ## Abbrev [16] 0x262:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	84
	.long	499                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	75                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	17                              ## Abbrev [17] 0x271:0x1c DW_TAG_lexical_block
	.quad	Ltmp5                           ## DW_AT_low_pc
.set Lset6, Ltmp9-Ltmp5                 ## DW_AT_high_pc
	.long	Lset6
	.byte	16                              ## Abbrev [16] 0x27e:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	80
	.long	499                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	76                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	17                              ## Abbrev [17] 0x28d:0x1c DW_TAG_lexical_block
	.quad	Ltmp10                          ## DW_AT_low_pc
.set Lset7, Ltmp14-Ltmp10               ## DW_AT_high_pc
	.long	Lset7
	.byte	16                              ## Abbrev [16] 0x29a:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	76
	.long	499                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	79                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	18                              ## Abbrev [18] 0x2aa:0xbe DW_TAG_subprogram
	.quad	Lfunc_begin1                    ## DW_AT_low_pc
.set Lset8, Lfunc_end1-Lfunc_begin1     ## DW_AT_high_pc
	.long	Lset8
	.byte	1                               ## DW_AT_frame_base
	.byte	86
	.long	418                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.byte	19                              ## Abbrev [19] 0x2bf:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	120
	.long	477                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	1339                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x2cd:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	112
	.long	484                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	1339                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x2db:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	104
	.long	535                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	1334                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x2e9:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	100
	.long	475                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	21                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x2f7:0x70 DW_TAG_lexical_block
	.quad	Ltmp20                          ## DW_AT_low_pc
.set Lset9, Ltmp36-Ltmp20               ## DW_AT_high_pc
	.long	Lset9
	.byte	16                              ## Abbrev [16] 0x304:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	96
	.long	499                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	22                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x312:0x54 DW_TAG_lexical_block
	.quad	Ltmp23                          ## DW_AT_low_pc
.set Lset10, Ltmp34-Ltmp23              ## DW_AT_high_pc
	.long	Lset10
	.byte	16                              ## Abbrev [16] 0x31f:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	92
	.long	543                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	23                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x32d:0x38 DW_TAG_lexical_block
	.quad	Ltmp26                          ## DW_AT_low_pc
.set Lset11, Ltmp33-Ltmp26              ## DW_AT_high_pc
	.long	Lset11
	.byte	16                              ## Abbrev [16] 0x33a:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	88
	.long	545                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	24                              ## DW_AT_decl_line
	.long	307                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x348:0x1c DW_TAG_lexical_block
	.quad	Ltmp27                          ## DW_AT_low_pc
.set Lset12, Ltmp32-Ltmp27              ## DW_AT_high_pc
	.long	Lset12
	.byte	16                              ## Abbrev [16] 0x355:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	84
	.long	549                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	25                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	18                              ## Abbrev [18] 0x368:0x131 DW_TAG_subprogram
	.quad	Lfunc_begin2                    ## DW_AT_low_pc
.set Lset13, Lfunc_end2-Lfunc_begin2    ## DW_AT_high_pc
	.long	Lset13
	.byte	1                               ## DW_AT_frame_base
	.byte	86
	.long	429                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.byte	19                              ## Abbrev [19] 0x37d:0xf DW_TAG_formal_parameter
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\330|"
	.long	477                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	1339                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x38c:0xf DW_TAG_formal_parameter
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\320|"
	.long	484                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	1339                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x39b:0xf DW_TAG_formal_parameter
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\310|"
	.long	535                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	1334                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x3aa:0xf DW_TAG_formal_parameter
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\304|"
	.long	475                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x3b9:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\260|"
	.long	551                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	35                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x3c8:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\240|"
	.long	556                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	36                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x3d7:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\220|"
	.long	561                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	37                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x3e6:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\200|"
	.long	566                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	38                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x3f5:0xa3 DW_TAG_lexical_block
	.quad	Ltmp39                          ## DW_AT_low_pc
.set Lset14, Ltmp44-Ltmp39              ## DW_AT_high_pc
	.long	Lset14
	.byte	16                              ## Abbrev [16] 0x402:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\374{"
	.long	499                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	40                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x411:0x86 DW_TAG_lexical_block
	.quad	Ltmp42                          ## DW_AT_low_pc
.set Lset15, Ltmp43-Ltmp42              ## DW_AT_high_pc
	.long	Lset15
	.byte	16                              ## Abbrev [16] 0x41e:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\360{"
	.long	571                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	41                              ## DW_AT_decl_line
	.long	1339                            ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x42d:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\340{"
	.long	574                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	42                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x43c:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\320{"
	.long	579                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	43                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x44b:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\300{"
	.long	584                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	44                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x45a:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\260{"
	.long	589                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	45                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x469:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\240{"
	.long	594                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	47                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x478:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\220{"
	.long	600                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	48                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x487:0xf DW_TAG_variable
	.byte	3                               ## DW_AT_location
	.byte	145
	.ascii	"\200{"
	.long	495                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	49                              ## DW_AT_decl_line
	.long	371                             ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	20                              ## Abbrev [20] 0x499:0x6e DW_TAG_subprogram
	.quad	Lfunc_begin3                    ## DW_AT_low_pc
.set Lset16, Lfunc_end3-Lfunc_begin3    ## DW_AT_high_pc
	.long	Lset16
	.byte	1                               ## DW_AT_frame_base
	.byte	86
	.long	451                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	1327                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x4b2:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	112
	.long	606                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	1349                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x4c0:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	104
	.long	491                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	1339                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x4ce:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	96
	.long	495                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	1339                            ## DW_AT_type
	.byte	19                              ## Abbrev [19] 0x4dc:0xe DW_TAG_formal_parameter
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	92
	.long	475                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	57                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	17                              ## Abbrev [17] 0x4ea:0x1c DW_TAG_lexical_block
	.quad	Ltmp46                          ## DW_AT_low_pc
.set Lset17, Ltmp56-Ltmp46              ## DW_AT_high_pc
	.long	Lset17
	.byte	16                              ## Abbrev [16] 0x4f7:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	88
	.long	499                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	58                              ## DW_AT_decl_line
	.long	1327                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	0                               ## End Of Children Mark
	.byte	20                              ## Abbrev [20] 0x507:0x28 DW_TAG_subprogram
	.quad	Lfunc_begin4                    ## DW_AT_low_pc
.set Lset18, Lfunc_end4-Lfunc_begin4    ## DW_AT_high_pc
	.long	Lset18
	.byte	1                               ## DW_AT_frame_base
	.byte	86
	.long	463                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	15                              ## DW_AT_decl_line
                                        ## DW_AT_prototyped
	.long	422                             ## DW_AT_type
	.byte	16                              ## Abbrev [16] 0x520:0xe DW_TAG_variable
	.byte	2                               ## DW_AT_location
	.byte	145
	.byte	112
	.long	611                             ## DW_AT_name
	.byte	1                               ## DW_AT_decl_file
	.byte	16                              ## DW_AT_decl_line
	.long	1359                            ## DW_AT_type
	.byte	0                               ## End Of Children Mark
	.byte	5                               ## Abbrev [5] 0x52f:0x7 DW_TAG_base_type
	.long	471                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	4                               ## DW_AT_byte_size
	.byte	10                              ## Abbrev [10] 0x536:0x5 DW_TAG_pointer_type
	.long	307                             ## DW_AT_type
	.byte	10                              ## Abbrev [10] 0x53b:0x5 DW_TAG_pointer_type
	.long	1344                            ## DW_AT_type
	.byte	11                              ## Abbrev [11] 0x540:0x5 DW_TAG_const_type
	.long	307                             ## DW_AT_type
	.byte	10                              ## Abbrev [10] 0x545:0x5 DW_TAG_pointer_type
	.long	1354                            ## DW_AT_type
	.byte	11                              ## Abbrev [11] 0x54a:0x5 DW_TAG_const_type
	.long	79                              ## DW_AT_type
	.byte	21                              ## Abbrev [21] 0x54f:0x21 DW_TAG_structure_type
	.long	614                             ## DW_AT_name
	.byte	16                              ## DW_AT_byte_size
	.byte	6                               ## DW_AT_decl_file
	.byte	33                              ## DW_AT_decl_line
	.byte	22                              ## Abbrev [22] 0x557:0xc DW_TAG_member
	.long	623                             ## DW_AT_name
	.long	1392                            ## DW_AT_type
	.byte	6                               ## DW_AT_decl_file
	.byte	35                              ## DW_AT_decl_line
	.byte	0                               ## DW_AT_data_member_location
	.byte	22                              ## Abbrev [22] 0x563:0xc DW_TAG_member
	.long	651                             ## DW_AT_name
	.long	1403                            ## DW_AT_type
	.byte	6                               ## DW_AT_decl_file
	.byte	36                              ## DW_AT_decl_line
	.byte	8                               ## DW_AT_data_member_location
	.byte	0                               ## End Of Children Mark
	.byte	9                               ## Abbrev [9] 0x570:0xb DW_TAG_typedef
	.long	1403                            ## DW_AT_type
	.long	630                             ## DW_AT_name
	.byte	3                               ## DW_AT_decl_file
	.byte	143                             ## DW_AT_decl_line
	.byte	5                               ## Abbrev [5] 0x57b:0x7 DW_TAG_base_type
	.long	646                             ## DW_AT_name
	.byte	5                               ## DW_AT_encoding
	.byte	8                               ## DW_AT_byte_size
	.byte	0                               ## End Of Children Mark
Ldebug_info_end0:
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
	.asciz	"main"                          ## string offset=413
	.asciz	"naive_mimo"                    ## string offset=418
	.asciz	"loop_unroll_simd_mimo"         ## string offset=429
	.asciz	"check_close"                   ## string offset=451
	.asciz	"now_sec"                       ## string offset=463
	.asciz	"int"                           ## string offset=471
	.asciz	"n"                             ## string offset=475
	.asciz	"sig_in"                        ## string offset=477
	.asciz	"matrix"                        ## string offset=484
	.asciz	"ref"                           ## string offset=491
	.asciz	"out"                           ## string offset=495
	.asciz	"i"                             ## string offset=499
	.asciz	"failed"                        ## string offset=501
	.asciz	"t0"                            ## string offset=508
	.asciz	"t1"                            ## string offset=511
	.asciz	"time_naive"                    ## string offset=514
	.asciz	"time_simd"                     ## string offset=525
	.asciz	"sig_out"                       ## string offset=535
	.asciz	"j"                             ## string offset=543
	.asciz	"sum"                           ## string offset=545
	.asciz	"k"                             ## string offset=549
	.asciz	"row0"                          ## string offset=551
	.asciz	"row1"                          ## string offset=556
	.asciz	"row2"                          ## string offset=561
	.asciz	"row3"                          ## string offset=566
	.asciz	"in"                            ## string offset=571
	.asciz	"acc0"                          ## string offset=574
	.asciz	"acc1"                          ## string offset=579
	.asciz	"acc2"                          ## string offset=584
	.asciz	"acc3"                          ## string offset=589
	.asciz	"sum01"                         ## string offset=594
	.asciz	"sum23"                         ## string offset=600
	.asciz	"name"                          ## string offset=606
	.asciz	"ts"                            ## string offset=611
	.asciz	"timespec"                      ## string offset=614
	.asciz	"tv_sec"                        ## string offset=623
	.asciz	"__darwin_time_t"               ## string offset=630
	.asciz	"long"                          ## string offset=646
	.asciz	"tv_nsec"                       ## string offset=651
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
.set Lset19, LNames2-Lnames_begin       ## Offset in Bucket 0
	.long	Lset19
.set Lset20, LNames3-Lnames_begin       ## Offset in Bucket 0
	.long	Lset20
.set Lset21, LNames0-Lnames_begin       ## Offset in Bucket 1
	.long	Lset21
.set Lset22, LNames4-Lnames_begin       ## Offset in Bucket 2
	.long	Lset22
.set Lset23, LNames1-Lnames_begin       ## Offset in Bucket 3
	.long	Lset23
LNames2:
	.long	429                             ## loop_unroll_simd_mimo
	.long	1                               ## Num DIEs
	.long	872
	.long	0
LNames3:
	.long	451                             ## check_close
	.long	1                               ## Num DIEs
	.long	1177
	.long	0
LNames0:
	.long	413                             ## main
	.long	1                               ## Num DIEs
	.long	429
	.long	0
LNames4:
	.long	463                             ## now_sec
	.long	1                               ## Num DIEs
	.long	1287
	.long	0
LNames1:
	.long	418                             ## naive_mimo
	.long	1                               ## Num DIEs
	.long	682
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
	.long	8                               ## Header Bucket Count
	.long	17                              ## Header Hash Count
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
	.long	5                               ## Bucket 3
	.long	-1                              ## Bucket 4
	.long	10                              ## Bucket 5
	.long	13                              ## Bucket 6
	.long	14                              ## Bucket 7
	.long	193495088                       ## Hash in Bucket 0
	.long	-113419488                      ## Hash in Bucket 0
	.long	-243996567                      ## Hash in Bucket 1
	.long	-442133702                      ## Hash in Bucket 2
	.long	-103762318                      ## Hash in Bucket 2
	.long	259121563                       ## Hash in Bucket 3
	.long	466678419                       ## Hash in Bucket 3
	.long	2090147939                      ## Hash in Bucket 3
	.long	-594775205                      ## Hash in Bucket 3
	.long	-328414005                      ## Hash in Bucket 3
	.long	2090479413                      ## Hash in Bucket 5
	.long	-1304652851                     ## Hash in Bucket 5
	.long	-282664779                      ## Hash in Bucket 5
	.long	-328085114                      ## Hash in Bucket 6
	.long	567385087                       ## Hash in Bucket 7
	.long	-1160562625                     ## Hash in Bucket 7
	.long	-1135999673                     ## Hash in Bucket 7
.set Lset24, Ltypes13-Ltypes_begin      ## Offset in Bucket 0
	.long	Lset24
.set Lset25, Ltypes12-Ltypes_begin      ## Offset in Bucket 0
	.long	Lset25
.set Lset26, Ltypes15-Ltypes_begin      ## Offset in Bucket 1
	.long	Lset26
.set Lset27, Ltypes7-Ltypes_begin       ## Offset in Bucket 2
	.long	Lset27
.set Lset28, Ltypes5-Ltypes_begin       ## Offset in Bucket 2
	.long	Lset28
.set Lset29, Ltypes6-Ltypes_begin       ## Offset in Bucket 3
	.long	Lset29
.set Lset30, Ltypes3-Ltypes_begin       ## Offset in Bucket 3
	.long	Lset30
.set Lset31, Ltypes0-Ltypes_begin       ## Offset in Bucket 3
	.long	Lset31
.set Lset32, Ltypes1-Ltypes_begin       ## Offset in Bucket 3
	.long	Lset32
.set Lset33, Ltypes9-Ltypes_begin       ## Offset in Bucket 3
	.long	Lset33
.set Lset34, Ltypes16-Ltypes_begin      ## Offset in Bucket 5
	.long	Lset34
.set Lset35, Ltypes2-Ltypes_begin       ## Offset in Bucket 5
	.long	Lset35
.set Lset36, Ltypes4-Ltypes_begin       ## Offset in Bucket 5
	.long	Lset36
.set Lset37, Ltypes10-Ltypes_begin      ## Offset in Bucket 6
	.long	Lset37
.set Lset38, Ltypes14-Ltypes_begin      ## Offset in Bucket 7
	.long	Lset38
.set Lset39, Ltypes8-Ltypes_begin       ## Offset in Bucket 7
	.long	Lset39
.set Lset40, Ltypes11-Ltypes_begin      ## Offset in Bucket 7
	.long	Lset40
Ltypes13:
	.long	471                             ## int
	.long	1                               ## Num DIEs
	.long	1327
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
Ltypes15:
	.long	630                             ## __darwin_time_t
	.long	1                               ## Num DIEs
	.long	1392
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
Ltypes5:
	.long	336                             ## unsigned long
	.long	1                               ## Num DIEs
	.long	300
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
Ltypes0:
	.long	191                             ## char
	.long	1                               ## Num DIEs
	.long	79
	.short	36
	.byte	0
	.long	0
Ltypes1:
	.long	196                             ## __ARRAY_SIZE_TYPE__
	.long	1                               ## Num DIEs
	.long	86
	.short	36
	.byte	0
	.long	0
Ltypes9:
	.long	380                             ## __m128
	.long	1                               ## Num DIEs
	.long	371
	.short	22
	.byte	0
	.long	0
Ltypes16:
	.long	646                             ## long
	.long	1                               ## Num DIEs
	.long	1403
	.short	36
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
Ltypes10:
	.long	387                             ## __v4sf
	.long	1                               ## Num DIEs
	.long	382
	.short	22
	.byte	0
	.long	0
Ltypes14:
	.long	614                             ## timespec
	.long	1                               ## Num DIEs
	.long	1359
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
Ltypes11:
	.long	394                             ## __storeu_ps
	.long	1                               ## Num DIEs
	.long	398
	.short	19
	.byte	0
	.long	0
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
