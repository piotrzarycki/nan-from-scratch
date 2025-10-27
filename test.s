	.file	"test.c"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC1:
	.string	"is not the same"
.LC2:
	.string	"x is NaN"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	pxor	xmm0, xmm0
	divsd	xmm0, xmm0
	movsd	QWORD PTR -8[rbp], xmm0
	movsd	xmm0, QWORD PTR -8[rbp]
	ucomisd	xmm0, QWORD PTR -8[rbp]
	jnp	.L2
	lea	rax, .LC1[rip]
	mov	rdi, rax
	call	puts@PLT
.L2:
	movsd	xmm0, QWORD PTR -8[rbp]
	ucomisd	xmm0, QWORD PTR -8[rbp]
	jnp	.L4
	lea	rax, .LC2[rip]
	mov	rdi, rax
	call	puts@PLT
.L4:
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.ident	"GCC: (GNU) 15.2.1 20250813"
	.section	.note.GNU-stack,"",@progbits
