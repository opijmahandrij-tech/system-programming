	.file	"fibonacci_original.c"
	.file	1 "/workspace/scratch/2a3fab99714f" "work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c"
	.text
	.globl	fibonacci                       # -- Begin function fibonacci
	.p2align	4
	.type	fibonacci,@function
fibonacci:                              # @fibonacci
.Lfunc_begin0:
	.loc	1 3 0                           # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:3:0
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movl	%edi, -12(%rbp)
.Ltmp0:
	.loc	1 4 11 prologue_end             # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:4:11
	cmpl	$0, -12(%rbp)
	jne	.LBB0_2
# %bb.1:
	.loc	1 4 17 is_stmt 0                # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:4:17
	movq	$0, -8(%rbp)
	jmp	.LBB0_5
.Ltmp1:
.LBB0_2:
	.loc	1 5 11 is_stmt 1                # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:5:11
	cmpl	$1, -12(%rbp)
	jne	.LBB0_4
# %bb.3:
	.loc	1 5 17 is_stmt 0                # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:5:17
	movq	$1, -8(%rbp)
	jmp	.LBB0_5
.Ltmp2:
.LBB0_4:
	.loc	1 6 22 is_stmt 1                # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:22
	movl	-12(%rbp), %edi
	.loc	1 6 23 is_stmt 0                # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:23
	subl	$1, %edi
	.loc	1 6 12                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:12
	callq	fibonacci@PLT
	movq	%rax, -24(%rbp)                 # 8-byte Spill
	.loc	1 6 39                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:39
	movl	-12(%rbp), %edi
	.loc	1 6 40                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:40
	subl	$2, %edi
	.loc	1 6 29                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:29
	callq	fibonacci@PLT
	movq	%rax, %rcx
	movq	-24(%rbp), %rax                 # 8-byte Reload
	.loc	1 6 27                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:27
	addq	%rcx, %rax
	.loc	1 6 5                           # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:5
	movq	%rax, -8(%rbp)
.LBB0_5:
	.loc	1 7 1 is_stmt 1                 # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:7:1
	movq	-8(%rbp), %rax
	.loc	1 7 1 epilogue_begin is_stmt 0  # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:7:1
	addq	$32, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Ltmp3:
.Lfunc_end0:
	.size	fibonacci, .Lfunc_end0-fibonacci
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
.Lfunc_begin1:
	.loc	1 8 0 is_stmt 1                 # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:8:0
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	movl	$0, -16(%rbp)
.Ltmp4:
	.loc	1 10 5 prologue_end             # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:10:5
	leaq	.L.str(%rip), %rdi
	movb	$0, %al
	callq	printf@PLT
.Ltmp5:
	.loc	1 11 9                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:9
	leaq	.L.str.1(%rip), %rdi
	leaq	-12(%rbp), %rsi
	movb	$0, %al
	callq	__isoc99_scanf@PLT
	.loc	1 11 25 is_stmt 0               # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:25
	cmpl	$1, %eax
	.loc	1 11 30                         # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:30
	jne	.LBB1_3
# %bb.1:
	.loc	1 11 35                         # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:35
	cmpl	$0, -12(%rbp)
	.loc	1 11 39                         # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:39
	jl	.LBB1_3
# %bb.2:
	.loc	1 11 44                         # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:44
	cmpl	$93, -12(%rbp)
	.loc	1 11 39                         # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:39
	jle	.LBB1_4
.LBB1_3:
	.loc	1 11 50                         # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:50
	movl	$1, -16(%rbp)
	jmp	.LBB1_5
.Ltmp6:
.LBB1_4:
	.loc	1 12 30 is_stmt 1               # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:30
	movl	-12(%rbp), %eax
	movl	%eax, -20(%rbp)                 # 4-byte Spill
	.loc	1 12 53 is_stmt 0               # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:53
	movl	-12(%rbp), %edi
	.loc	1 12 33                         # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:33
	callq	fibonacci@PLT
	movl	-20(%rbp), %esi                 # 4-byte Reload
	movq	%rax, %rdx
	.loc	1 12 5                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:5
	leaq	.L.str.2(%rip), %rdi
	movb	$0, %al
	callq	printf@PLT
	.loc	1 13 5 is_stmt 1                # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:13:5
	movl	$0, -16(%rbp)
.LBB1_5:
	.loc	1 14 1                          # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:14:1
	movl	-16(%rbp), %eax
	movl	%eax, -24(%rbp)                 # 4-byte Spill
	movq	%fs:40, %rax
	movq	-8(%rbp), %rcx
	cmpq	%rcx, %rax
	jne	.LBB1_7
# %bb.6:
	.loc	1 0 1 is_stmt 0                 # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:0:1
	movl	-24(%rbp), %eax                 # 4-byte Reload
	.loc	1 14 1 epilogue_begin           # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:14:1
	addq	$32, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.LBB1_7:
	.cfi_def_cfa %rbp, 16
	.loc	1 0 0                           # work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:0
	callq	__stack_chk_fail@PLT
.Ltmp7:
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"Enter the Fibonacci number (0-93): "
	.size	.L.str, 36

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"F(%d) = %llu\n"
	.size	.L.str.2, 14

	.section	.debug_abbrev,"",@progbits
	.byte	1                               # Abbreviation Code
	.byte	17                              # DW_TAG_compile_unit
	.byte	1                               # DW_CHILDREN_yes
	.byte	37                              # DW_AT_producer
	.byte	14                              # DW_FORM_strp
	.byte	19                              # DW_AT_language
	.byte	5                               # DW_FORM_data2
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	16                              # DW_AT_stmt_list
	.byte	23                              # DW_FORM_sec_offset
	.byte	27                              # DW_AT_comp_dir
	.byte	14                              # DW_FORM_strp
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	2                               # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	3                               # Abbreviation Code
	.byte	1                               # DW_TAG_array_type
	.byte	1                               # DW_CHILDREN_yes
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	4                               # Abbreviation Code
	.byte	33                              # DW_TAG_subrange_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	55                              # DW_AT_count
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	5                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	6                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	7                               # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	8                               # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	9                               # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	0                               # EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 # Length of Unit
.Ldebug_info_start0:
	.short	4                               # DWARF version number
	.long	.debug_abbrev                   # Offset Into Abbrev. Section
	.byte	8                               # Address Size (in bytes)
	.byte	1                               # Abbrev [1] 0xb:0xea DW_TAG_compile_unit
	.long	.Linfo_string0                  # DW_AT_producer
	.short	29                              # DW_AT_language
	.long	.Linfo_string1                  # DW_AT_name
	.long	.Lline_table_start0             # DW_AT_stmt_list
	.long	.Linfo_string2                  # DW_AT_comp_dir
	.quad	.Lfunc_begin0                   # DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin0       # DW_AT_high_pc
	.byte	2                               # Abbrev [2] 0x2a:0x11 DW_TAG_variable
	.long	59                              # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	10                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str
	.byte	3                               # Abbrev [3] 0x3b:0xc DW_TAG_array_type
	.long	71                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x40:0x6 DW_TAG_subrange_type
	.long	78                              # DW_AT_type
	.byte	36                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x47:0x7 DW_TAG_base_type
	.long	.Linfo_string3                  # DW_AT_name
	.byte	6                               # DW_AT_encoding
	.byte	1                               # DW_AT_byte_size
	.byte	6                               # Abbrev [6] 0x4e:0x7 DW_TAG_base_type
	.long	.Linfo_string4                  # DW_AT_name
	.byte	8                               # DW_AT_byte_size
	.byte	7                               # DW_AT_encoding
	.byte	2                               # Abbrev [2] 0x55:0x11 DW_TAG_variable
	.long	102                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	11                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.1
	.byte	3                               # Abbrev [3] 0x66:0xc DW_TAG_array_type
	.long	71                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x6b:0x6 DW_TAG_subrange_type
	.long	78                              # DW_AT_type
	.byte	3                               # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	2                               # Abbrev [2] 0x72:0x11 DW_TAG_variable
	.long	131                             # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	12                              # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str.2
	.byte	3                               # Abbrev [3] 0x83:0xc DW_TAG_array_type
	.long	71                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x88:0x6 DW_TAG_subrange_type
	.long	78                              # DW_AT_type
	.byte	14                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x8f:0x7 DW_TAG_base_type
	.long	.Linfo_string5                  # DW_AT_name
	.byte	7                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	7                               # Abbrev [7] 0x96:0x28 DW_TAG_subprogram
	.quad	.Lfunc_begin0                   # DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	86
	.long	.Linfo_string6                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	230                             # DW_AT_type
                                        # DW_AT_external
	.byte	8                               # Abbrev [8] 0xaf:0xe DW_TAG_formal_parameter
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	116
	.long	.Linfo_string10                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
	.long	143                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	7                               # Abbrev [7] 0xbe:0x28 DW_TAG_subprogram
	.quad	.Lfunc_begin1                   # DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin1       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	86
	.long	.Linfo_string8                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	237                             # DW_AT_type
                                        # DW_AT_external
	.byte	9                               # Abbrev [9] 0xd7:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	116
	.long	.Linfo_string10                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.long	237                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0xe6:0x7 DW_TAG_base_type
	.long	.Linfo_string7                  # DW_AT_name
	.byte	7                               # DW_AT_encoding
	.byte	8                               # DW_AT_byte_size
	.byte	5                               # Abbrev [5] 0xed:0x7 DW_TAG_base_type
	.long	.Linfo_string9                  # DW_AT_name
	.byte	5                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	0                               # End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          # string offset=0
.Linfo_string1:
	.asciz	"/workspace/scratch/2a3fab99714f/work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c" # string offset=21
.Linfo_string2:
	.asciz	"/workspace/scratch/2a3fab99714f" # string offset=112
.Linfo_string3:
	.asciz	"char"                          # string offset=144
.Linfo_string4:
	.asciz	"__ARRAY_SIZE_TYPE__"           # string offset=149
.Linfo_string5:
	.asciz	"unsigned int"                  # string offset=169
.Linfo_string6:
	.asciz	"fibonacci"                     # string offset=182
.Linfo_string7:
	.asciz	"unsigned long long"            # string offset=192
.Linfo_string8:
	.asciz	"main"                          # string offset=211
.Linfo_string9:
	.asciz	"int"                           # string offset=216
.Linfo_string10:
	.asciz	"n"                             # string offset=220
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym fibonacci
	.addrsig_sym printf
	.addrsig_sym __isoc99_scanf
	.addrsig_sym __stack_chk_fail
	.section	.debug_line,"",@progbits
.Lline_table_start0:
