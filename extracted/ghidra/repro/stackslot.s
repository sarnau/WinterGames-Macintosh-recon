| Minimal case: a callee returns a byte in a caller-cleared stack slot (Pascal FUNCTION result),
| written only on some paths. Three callers use the result in different ways.
        .text
        .globl  _start
_start:
| caller_pop_to_global: result popped straight into memory (shape of SkiJumpStepPhase, Winter Games 17:0x8a6)
caller_pop_to_global:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     callee
        move.b  (%sp)+,g_dir
        unlk    %fp
        rts
| caller_test: result tested (shape of BiathlonSkiSection, 15:0xc3e)
caller_test:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     callee
        tst.b   (%sp)+
        beq.s   1f
        move.w  #1,g_flag
1:      unlk    %fp
        rts
| caller_pop_to_reg: result popped into a register, then stored
caller_pop_to_reg:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     callee
        move.b  (%sp)+,%d0
        move.b  %d0,g_dir
        unlk    %fp
        rts
| caller_via_thunk: as caller_pop_to_global, but through a jump-table style thunk
caller_via_thunk:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     thunk
        move.b  (%sp)+,g_dir
        unlk    %fp
        rts
| caller_case: as caller_pop_to_global, followed by a Pascal CASE jump table on another global
caller_case:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     callee
        move.b  (%sp)+,g_dir
        move.b  g_phase,%d0
        ext.w   %d0
        bmi.s   9f
        cmpi.w  #2,%d0
        bgt.s   9f
        lsl.w   #1,%d0
        move.w  ctab(%pc,%d0.w),%d0
        jmp     ctab(%pc,%d0.w)
ctab:   .word   c0-ctab, c1-ctab, c2-ctab
c0:     jsr     leaf_a
        bra.s   9f
c1:     jsr     leaf_b
        bra.s   9f
c2:     jsr     leaf_a
9:      unlk    %fp
        rts
leaf_a: addq.b  #1,g_flag
        rts
leaf_b: subq.b  #1,g_flag
        rts
thunk:  jmp     callee
| callee: FUNCTION callee: SignedByte; result slot at 8(fp) = Stack[4] at entry, written only if g_in <> g_last
callee:
        link    %fp,#0
        move.b  g_in,%d0
        cmp.b   g_last,%d0
        beq.s   1f
        move.b  %d0,g_last
        move.b  %d0,8(%fp)
1:      unlk    %fp
        rts
| --- A5-relative variants (A5 = 0x2100 is set as a context value by the script) ---
| caller_a5_store: direct call, result popped into an A5-relative global (A5-0xfe = g_dir)
caller_a5_store:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     callee
        move.b  (%sp)+,-0xfe(%a5)
        unlk    %fp
        rts
| caller_a5_jt: call through the jump table at A5+0x100, result popped into an A5-relative global
| (exact shape of SkiJumpStepPhase: CLR.W -(SP); JSR d(A5); MOVE.B (SP)+,d(A5))
caller_a5_jt:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     0x100(%a5)
        move.b  (%sp)+,-0xfe(%a5)
        unlk    %fp
        rts
| caller_a5_jt_test: call through the jump table, result tested (shape of BiathlonSkiSection)
caller_a5_jt_test:
        link    %fp,#0
        clr.w   -(%sp)
        jsr     0x100(%a5)
        tst.b   (%sp)+
        beq.s   1f
        move.w  #1,g_flag
1:      unlk    %fp
        rts
        .data
g_in:   .byte 0
g_last: .byte 0
g_dir:  .byte 0
g_phase: .byte 0
        .even
g_flag: .word 0
        .org    0x200
jtab:   jmp     callee
