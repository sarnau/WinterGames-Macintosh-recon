_start = 0x10000;
ENTRY(_start)
SECTIONS {
  .lowmem 0x0 (NOLOAD) : { *(.lowmem) }
  .code1 0x10000 : { *(.code1) }
  .code2 0x20000 : { *(.code2) }
  .code3 0x30000 : { *(.code3) }
  .code4 0x40000 : { *(.code4) }
  .code5 0x50000 : { *(.code5) }
  .code6 0x60000 : { *(.code6) }
  .code7 0x70000 : { *(.code7) }
  .code8 0x80000 : { *(.code8) }
  .code9 0x90000 : { *(.code9) }
  .code10 0xa0000 : { *(.code10) }
  .code12 0xc0000 : { *(.code12) }
  .code13 0xd0000 : { *(.code13) }
  .code14 0xe0000 : { *(.code14) }
  .code15 0xf0000 : { *(.code15) }
  .code16 0x100000 : { *(.code16) }
  .code17 0x110000 : { *(.code17) }
  .code18 0x120000 : { *(.code18) }
  .code19 0x130000 : { *(.code19) }
  .code20 0x140000 : { *(.code20) }
  .code21 0x150000 : { *(.code21) }
  .code22 0x160000 : { *(.code22) }
  .a5below 0x1ffb4e (NOLOAD) : { *(.a5below) }
  .a5above 0x200000 : { *(.a5above) }
}
