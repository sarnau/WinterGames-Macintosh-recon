// ===== DrawStringAt @ 00090000 (CODE 9:0x0) size=44 purge=8 storage=custom callers=[ShowJudgesScores]
// proto: void DrawStringAt(Str255 * str, sword h, sword v)  ret@<VOID>  params@[str=Stack[0x8]:4, h=Stack[0x6]:2, v=Stack[0x4]:2]

/* Lisa Pascal: callee pops 8 arg bytes */

void DrawStringAt(Str255 *str,sword h,sword v)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  uchar buf [256];
  uchar *dst;
  
  dst = buf;
  iVar3 = 0x40;
  do {
    *(undefined4 *)dst = *(undefined4 *)str;
    iVar2 = iVar3 + -1;
    bVar1 = 0 < iVar3;
    str = (Str255 *)((long)str + 4);
    dst = dst + 4;
    iVar3 = iVar2;
  } while (iVar2 != 0 && bVar1);
  MacTraps::MoveTo(h,v);
  MacTraps::DrawString(buf);
  return;
}


// ===== ShowJudgesScores @ 0009002c (CODE 9:0x2c) size=528 purge=6 storage=custom callers=[HotDogCleanup, HotDogScore, SkateCleanup, SkateScore]
// proto: short ShowJudgesScores(sword baseScore, sword top, sword maxScore)  ret@Stack[0xa]:2  params@[baseScore=Stack[0x8]:2, top=Stack[0x6]:2, maxScore=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes, result slot (2 bytes) at A6+14 */

short ShowJudgesScores(sword baseScore,sword top,sword maxScore)

{
  char charIdx;
  int judgeScore;
  int iVar1;
  uchar *puVar3;
  uchar *puVar2;
  char *pcVar5;
  char *pcVar4;
  bool bVar6;
  uint uVar7;
  uchar label [4];
  undefined2 auStack_114 [126];
  Rect boxRect;
  int total;
  sdword finalTicks;
  
  jt_Delay(10,&finalTicks);
  jt_ShowMainPage();
  MacTraps::SetPort(&screenPort);
  MacTraps::SetRect(&boxRect,0x14,top,0x1ec,top + 0x28);
  MacTraps::FillRect(&boxRect,&qd.white);
  MacTraps::PenSize(2,2);
  MacTraps::FrameRect(&boxRect);
  MacTraps::InsetRect(&boxRect,3,3);
  MacTraps::PenSize(1,1);
  boxRect.right = boxRect.left + 0x32;
  MacTraps::InsetRect(&boxRect,2,2);
  for (iVar1 = 0; iVar1 < 8; iVar1 = iVar1 + 1) {
    MacTraps::FrameRect(&boxRect);
    MacTraps::OffsetRect(&boxRect,0x32,0);
  }
  boxRect.right = 0x11;
  MacTraps::FrameRect(&boxRect);
  total = 0;
  uVar7 = 6;
  puVar2 = label;
  pcVar4 = "\x18URSYUGFRGITASUIGDRUSACAN";
  do {
    pcVar5 = pcVar4 + 4;
    puVar3 = puVar2 + 4;
    *(undefined4 *)puVar2 = *(undefined4 *)pcVar4;
    bVar6 = SBORROW2(uVar7,1);
    uVar7 = uVar7 - 1;
    puVar2 = puVar3;
    pcVar4 = pcVar5;
  } while (uVar7 != 0 && bVar6 == (long)((ulong)uVar7 << 0x10) < 0);
  *(undefined2 *)puVar3 = *(undefined2 *)pcVar5;
  for (iVar1 = 0; iVar1 < 8; iVar1 = iVar1 + 1) {
    label[0] = '\x03';
    DrawStringAt((Str255 *)label,iVar1 * 0x32 + 0x26,top + 0x12);
    for (charIdx = '\x01'; charIdx < '\x17'; charIdx = charIdx + '\x01') {
      label[(int)charIdx] = label[charIdx + 3];
    }
  }
  DrawStringAt((Str255 *)"\x05Total",0x1b8,top + 0x12);
  for (iVar1 = 0; iVar1 < 8; iVar1 = iVar1 + 1) {
    if (baseScore < 1) {
      judgeScore = 0;
    }
    else if (baseScore < maxScore) {
      uVar7 = MacTraps::Random();
      judgeScore = (int)(((ulong)(uVar7 & 0xff) & 0x60) >> 5) + baseScore + -1;
    }
    else {
      judgeScore = maxScore;
    }
    if (judgeScore < 0) {
      judgeScore = 0;
    }
    if (maxScore < judgeScore) {
      judgeScore = maxScore;
    }
    total = judgeScore + total;
    jt_DrawScore((long)judgeScore,ST_HOT_DOG,iVar1 * 0x32 + 0x26,top + 0x20);
    if (0 < judgeScore) {
      jt_PlaySound(SND_JUDGE_BLIP);
      jt_Delay(0xf,&finalTicks);
    }
  }
  iVar1 = (total + 4) / 8;
  jt_DrawScore((long)iVar1,ST_HOT_DOG,0x1bc,top + 0x20);
  jt_PlaySound(SND_JUDGE_BLIP);
  return iVar1;
}


