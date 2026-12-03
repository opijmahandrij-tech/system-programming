	.file	"fibonacci_original.c"
	.file	1 "/workspace/scratch/2a3fab99714f" "work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c"
	.text
	.globl	fibonacci                       // -- Begin function fibonacci
	.p2align	2
	.type	fibonacci,@function
fibonacci:                              // @fibonacci
.Lfunc_begin0:
	.loc	1 3 0                           // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:3:0
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-12]
.Ltmp0:
	.loc	1 4 9 prologue_end              // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:4:9
	ldur	w8, [x29, #-12]
	.loc	1 4 11 is_stmt 0                // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:4:11
	cbnz	w8, .LBB0_2
	b	.LBB0_1
.LBB0_1:
	.loc	1 4 17                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:4:17
	stur	xzr, [x29, #-8]
	b	.LBB0_5
.Ltmp1:
.LBB0_2:
	.loc	1 5 9 is_stmt 1                 // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:5:9
	ldur	w8, [x29, #-12]
	.loc	1 5 11 is_stmt 0                // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:5:11
	subs	w8, w8, #1
	b.ne	.LBB0_4
	b	.LBB0_3
.LBB0_3:
	.loc	1 5 17                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:5:17
	mov	x8, #1                          // =0x1
	stur	x8, [x29, #-8]
	b	.LBB0_5
.Ltmp2:
.LBB0_4:
	.loc	1 6 22 is_stmt 1                // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:22
	ldur	w8, [x29, #-12]
	.loc	1 6 23 is_stmt 0                // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:23
	subs	w0, w8, #1
	.loc	1 6 12                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:12
	bl	fibonacci
	str	x0, [sp, #8]                    // 8-byte Spill
	.loc	1 6 39                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:39
	ldur	w8, [x29, #-12]
	.loc	1 6 40                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:40
	subs	w0, w8, #2
	.loc	1 6 29                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:29
	bl	fibonacci
	mov	x8, x0
	ldr	x0, [sp, #8]                    // 8-byte Reload
	.loc	1 6 27                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:27
	add	x8, x0, x8
	.loc	1 6 5                           // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:6:5
	stur	x8, [x29, #-8]
	b	.LBB0_5
.LBB0_5:
	.loc	1 7 1 is_stmt 1                 // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:7:1
	ldur	x0, [x29, #-8]
	.cfi_def_cfa wsp, 48
	.loc	1 7 1 epilogue_begin is_stmt 0  // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:7:1
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Ltmp3:
.Lfunc_end0:
	.size	fibonacci, .Lfunc_end0-fibonacci
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
.Lfunc_begin1:
	.loc	1 8 0 is_stmt 1                 // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:8:0
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:__stack_chk_guard
	ldr	x8, [x8, :got_lo12:__stack_chk_guard]
	ldr	x8, [x8]
	stur	x8, [x29, #-8]
	str	wzr, [sp, #16]
.Ltmp4:
	.loc	1 10 5 prologue_end             // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:10:5
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
.Ltmp5:
	.loc	1 11 9                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:9
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	sub	x1, x29, #12
	bl	__isoc99_scanf
	.loc	1 11 30 is_stmt 0               // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:30
	subs	w8, w0, #1
	b.ne	.LBB1_3
	b	.LBB1_1
.LBB1_1:
	.loc	1 11 33                         // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:33
	ldur	w8, [x29, #-12]
	.loc	1 11 39                         // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:39
	tbnz	w8, #31, .LBB1_3
	b	.LBB1_2
.LBB1_2:
	.loc	1 11 42                         // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:42
	ldur	w8, [x29, #-12]
	.loc	1 11 39                         // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:39
	subs	w8, w8, #93
	b.le	.LBB1_4
	b	.LBB1_3
.LBB1_3:
	.loc	1 11 50                         // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:11:50
	mov	w8, #1                          // =0x1
	str	w8, [sp, #16]
	b	.LBB1_5
.Ltmp6:
.LBB1_4:
	.loc	1 12 30 is_stmt 1               // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:30
	ldur	w8, [x29, #-12]
	str	w8, [sp, #12]                   // 4-byte Spill
	.loc	1 12 53 is_stmt 0               // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:53
	ldur	w0, [x29, #-12]
	.loc	1 12 33                         // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:33
	bl	fibonacci
	ldr	w1, [sp, #12]                   // 4-byte Reload
	mov	x2, x0
	.loc	1 12 5                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:12:5
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	printf
	.loc	1 13 5 is_stmt 1                // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:13:5
	str	wzr, [sp, #16]
	b	.LBB1_5
.LBB1_5:
	.loc	1 14 1                          // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:14:1
	ldr	w8, [sp, #16]
	str	w8, [sp, #8]                    // 4-byte Spill
	ldur	x9, [x29, #-8]
	adrp	x8, :got:__stack_chk_guard
	ldr	x8, [x8, :got_lo12:__stack_chk_guard]
	ldr	x8, [x8]
	subs	x8, x8, x9
	b.eq	.LBB1_7
	b	.LBB1_6
.LBB1_6:
	bl	__stack_chk_fail
.LBB1_7:
	.loc	1 0 1 is_stmt 0                 // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:0:1
	ldr	w0, [sp, #8]                    // 4-byte Reload
	.cfi_def_cfa wsp, 48
	.loc	1 14 1 epilogue_begin           // work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c:14:1
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Ltmp7:
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"Enter the Fibonacci number (0-93): "
	.size	.L.str, 36

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"%d"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"F(%d) = %llu\n"
	.size	.L.str.2, 14

	.section	.debug_abbrev,"",@progbits
	.byte	1                               // Abbreviation Code
	.byte	17                              // DW_TAG_compile_unit
	.byte	1                               // DW_CHILDREN_yes
	.byte	37                              // DW_AT_producer
	.byte	14                              // DW_FORM_strp
	.byte	19                              // DW_AT_language
	.byte	5                               // DW_FORM_data2
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	16                              // DW_AT_stmt_list
	.byte	23                              // DW_FORM_sec_offset
	.byte	27                              // DW_AT_comp_dir
	.byte	14                              // DW_FORM_strp
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	18                              // DW_AT_high_pc
	.byte	6                               // DW_FORM_data4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	2                               // Abbreviation Code
	.byte	52                              // DW_TAG_variable
	.byte	0                               // DW_CHILDREN_no
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	2                               // DW_AT_location
	.byte	24                              // DW_FORM_exprloc
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	3                               // Abbreviation Code
	.byte	1                               // DW_TAG_array_type
	.byte	1                               // DW_CHILDREN_yes
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	4                               // Abbreviation Code
	.byte	33                              // DW_TAG_subrange_type
	.byte	0                               // DW_CHILDREN_no
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	55                              // DW_AT_count
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	5                               // Abbreviation Code
	.byte	36                              // DW_TAG_base_type
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	62                              // DW_AT_encoding
	.byte	11                              // DW_FORM_data1
	.byte	11                              // DW_AT_byte_size
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	6                               // Abbreviation Code
	.byte	36                              // DW_TAG_base_type
	.byte	0                               // DW_CHILDREN_no
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	11                              // DW_AT_byte_size
	.byte	11                              // DW_FORM_data1
	.byte	62                              // DW_AT_encoding
	.byte	11                              // DW_FORM_data1
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	7                               // Abbreviation Code
	.byte	46                              // DW_TAG_subprogram
	.byte	1                               // DW_CHILDREN_yes
	.byte	17                              // DW_AT_low_pc
	.byte	1                               // DW_FORM_addr
	.byte	18                              // DW_AT_high_pc
	.byte	6                               // DW_FORM_data4
	.byte	64                              // DW_AT_frame_base
	.byte	24                              // DW_FORM_exprloc
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	39                              // DW_AT_prototyped
	.byte	25                              // DW_FORM_flag_present
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	63                              // DW_AT_external
	.byte	25                              // DW_FORM_flag_present
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	8                               // Abbreviation Code
	.byte	5                               // DW_TAG_formal_parameter
	.byte	0                               // DW_CHILDREN_no
	.byte	2                               // DW_AT_location
	.byte	24                              // DW_FORM_exprloc
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	9                               // Abbreviation Code
	.byte	52                              // DW_TAG_variable
	.byte	0                               // DW_CHILDREN_no
	.byte	2                               // DW_AT_location
	.byte	24                              // DW_FORM_exprloc
	.byte	3                               // DW_AT_name
	.byte	14                              // DW_FORM_strp
	.byte	58                              // DW_AT_decl_file
	.byte	11                              // DW_FORM_data1
	.byte	59                              // DW_AT_decl_line
	.byte	11                              // DW_FORM_data1
	.byte	73                              // DW_AT_type
	.byte	19                              // DW_FORM_ref4
	.byte	0                               // EOM(1)
	.byte	0                               // EOM(2)
	.byte	0                               // EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.word	.Ldebug_info_end0-.Ldebug_info_start0 // Length of Unit
.Ldebug_info_start0:
	.hword	4                               // DWARF version number
	.word	.debug_abbrev                   // Offset Into Abbrev. Section
	.byte	8                               // Address Size (in bytes)
	.byte	1                               // Abbrev [1] 0xb:0xea DW_TAG_compile_unit
	.word	.Linfo_string0                  // DW_AT_producer
	.hword	29                              // DW_AT_language
	.word	.Linfo_string1                  // DW_AT_name
	.word	.Lline_table_start0             // DW_AT_stmt_list
	.word	.Linfo_string2                  // DW_AT_comp_dir
	.xword	.Lfunc_begin0                   // DW_AT_low_pc
	.word	.Lfunc_end1-.Lfunc_begin0       // DW_AT_high_pc
	.byte	2                               // Abbrev [2] 0x2a:0x11 DW_TAG_variable
	.word	59                              // DW_AT_type
	.byte	1                               // DW_AT_decl_file
	.byte	10                              // DW_AT_decl_line
	.byte	9                               // DW_AT_location
	.byte	3
	.xword	.L.str
	.byte	3                               // Abbrev [3] 0x3b:0xc DW_TAG_array_type
	.word	71                              // DW_AT_type
	.byte	4                               // Abbrev [4] 0x40:0x6 DW_TAG_subrange_type
	.word	78                              // DW_AT_type
	.byte	36                              // DW_AT_count
	.byte	0                               // End Of Children Mark
	.byte	5                               // Abbrev [5] 0x47:0x7 DW_TAG_base_type
	.word	.Linfo_string3                  // DW_AT_name
	.byte	8                               // DW_AT_encoding
	.byte	1                               // DW_AT_byte_size
	.byte	6                               // Abbrev [6] 0x4e:0x7 DW_TAG_base_type
	.word	.Linfo_string4                  // DW_AT_name
	.byte	8                               // DW_AT_byte_size
	.byte	7                               // DW_AT_encoding
	.byte	2                               // Abbrev [2] 0x55:0x11 DW_TAG_variable
	.word	102                             // DW_AT_type
	.byte	1                               // DW_AT_decl_file
	.byte	11                              // DW_AT_decl_line
	.byte	9                               // DW_AT_location
	.byte	3
	.xword	.L.str.1
	.byte	3                               // Abbrev [3] 0x66:0xc DW_TAG_array_type
	.word	71                              // DW_AT_type
	.byte	4                               // Abbrev [4] 0x6b:0x6 DW_TAG_subrange_type
	.word	78                              // DW_AT_type
	.byte	3                               // DW_AT_count
	.byte	0                               // End Of Children Mark
	.byte	2                               // Abbrev [2] 0x72:0x11 DW_TAG_variable
	.word	131                             // DW_AT_type
	.byte	1                               // DW_AT_decl_file
	.byte	12                              // DW_AT_decl_line
	.byte	9                               // DW_AT_location
	.byte	3
	.xword	.L.str.2
	.byte	3                               // Abbrev [3] 0x83:0xc DW_TAG_array_type
	.word	71                              // DW_AT_type
	.byte	4                               // Abbrev [4] 0x88:0x6 DW_TAG_subrange_type
	.word	78                              // DW_AT_type
	.byte	14                              // DW_AT_count
	.byte	0                               // End Of Children Mark
	.byte	5                               // Abbrev [5] 0x8f:0x7 DW_TAG_base_type
	.word	.Linfo_string5                  // DW_AT_name
	.byte	7                               // DW_AT_encoding
	.byte	4                               // DW_AT_byte_size
	.byte	7                               // Abbrev [7] 0x96:0x28 DW_TAG_subprogram
	.xword	.Lfunc_begin0                   // DW_AT_low_pc
	.word	.Lfunc_end0-.Lfunc_begin0       // DW_AT_high_pc
	.byte	1                               // DW_AT_frame_base
	.byte	109
	.word	.Linfo_string6                  // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	3                               // DW_AT_decl_line
                                        // DW_AT_prototyped
	.word	230                             // DW_AT_type
                                        // DW_AT_external
	.byte	8                               // Abbrev [8] 0xaf:0xe DW_TAG_formal_parameter
	.byte	2                               // DW_AT_location
	.byte	145
	.byte	116
	.word	.Linfo_string10                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	3                               // DW_AT_decl_line
	.word	143                             // DW_AT_type
	.byte	0                               // End Of Children Mark
	.byte	7                               // Abbrev [7] 0xbe:0x28 DW_TAG_subprogram
	.xword	.Lfunc_begin1                   // DW_AT_low_pc
	.word	.Lfunc_end1-.Lfunc_begin1       // DW_AT_high_pc
	.byte	1                               // DW_AT_frame_base
	.byte	109
	.word	.Linfo_string8                  // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	8                               // DW_AT_decl_line
                                        // DW_AT_prototyped
	.word	237                             // DW_AT_type
                                        // DW_AT_external
	.byte	9                               // Abbrev [9] 0xd7:0xe DW_TAG_variable
	.byte	2                               // DW_AT_location
	.byte	145
	.byte	116
	.word	.Linfo_string10                 // DW_AT_name
	.byte	1                               // DW_AT_decl_file
	.byte	9                               // DW_AT_decl_line
	.word	237                             // DW_AT_type
	.byte	0                               // End Of Children Mark
	.byte	5                               // Abbrev [5] 0xe6:0x7 DW_TAG_base_type
	.word	.Linfo_string7                  // DW_AT_name
	.byte	7                               // DW_AT_encoding
	.byte	8                               // DW_AT_byte_size
	.byte	5                               // Abbrev [5] 0xed:0x7 DW_TAG_base_type
	.word	.Linfo_string9                  // DW_AT_name
	.byte	5                               // DW_AT_encoding
	.byte	4                               // DW_AT_byte_size
	.byte	0                               // End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          // string offset=0
.Linfo_string1:
	.asciz	"/workspace/scratch/2a3fab99714f/work/sp_status/finish/lr3/GitHub/lab3/fibonacci_original.c" // string offset=21
.Linfo_string2:
	.asciz	"/workspace/scratch/2a3fab99714f" // string offset=112
.Linfo_string3:
	.asciz	"char"                          // string offset=144
.Linfo_string4:
	.asciz	"__ARRAY_SIZE_TYPE__"           // string offset=149
.Linfo_string5:
	.asciz	"unsigned int"                  // string offset=169
.Linfo_string6:
	.asciz	"fibonacci"                     // string offset=182
.Linfo_string7:
	.asciz	"unsigned long long"            // string offset=192
.Linfo_string8:
	.asciz	"main"                          // string offset=211
.Linfo_string9:
	.asciz	"int"                           // string offset=216
.Linfo_string10:
	.asciz	"n"                             // string offset=220
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym fibonacci
	.addrsig_sym printf
	.addrsig_sym __isoc99_scanf
	.section	.debug_line,"",@progbits
.Lline_table_start0:
