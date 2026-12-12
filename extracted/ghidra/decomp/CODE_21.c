// ===== CheckWorldRecords @ 00150000 (CODE 21:0x0) size=420 purge=0 storage=custom callers=[SetState]
// proto: void CheckWorldRecords(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void CheckWorldRecords(void)

{
  int iVar1;
  uint uVar2;
  int lastPlayer;
  int iVar3;
  int playerIdx;
  undefined4 *puVar4;
  uchar *puVar5;
  bool higherIsBetter;
  bool bVar6;
  long alStackY_19a [6];
  undefined4 auStackY_182 [40];
  RecordsFile recFile;
  Rect boxRect;
  long slotOff;
  
  sndTable = (SndTBank **)MacTraps::GetResource(DAT_001501b8,100);
  jt_SetSoundTable(sndTable);
  uVar2 = (uint)(char)lastEvent;
  higherIsBetter = uVar2 == 0;
  if ((-1 < (int)uVar2) && (higherIsBetter = uVar2 == 0xf, (int)uVar2 < 0x10)) {
    higherIsBetter =
         (setScoreEvents_Records[(long)(int)-(uVar2 >> 3) + 1] & '\x01' << ((ulong)uVar2 & 7)) != 0;
  }
  showResults = '\0';
  MacTraps::SetPort(&screenPort);
  jt_OpenRecordsFile(&recFile);
  iVar3 = 0;
  lastPlayer = (int)(char)numPlayers;
  playerIdx = 1;
  do {
    if (lastPlayer < playerIdx) break;
    slotOff = (long)(playerIdx * 0x24);
    if (*(long *)(players[0].rec.name + slotOff + -4) <
        *(long *)(players[0].rec.name + slotOff + -8) == higherIsBetter) {
      *(long *)(players[0].rec.name + slotOff + -4) = *(long *)(players[0].rec.name + slotOff + -8);
    }
    if (*(long *)((long)alStackY_19a + (long)((char)lastEvent * 0x1c)) <
        *(long *)(players[0].rec.name + slotOff + -4) == higherIsBetter) {
      slotOff = (long)(playerIdx * 0x24);
      *(undefined4 *)((long)alStackY_19a + (long)((char)lastEvent * 0x1c)) =
           *(undefined4 *)(players[0].rec.name + slotOff + -4);
      puVar4 = (undefined4 *)((long)alStackY_19a + (long)((char)lastEvent * 0x1c) + 4);
      puVar5 = players[0].rec.name + slotOff;
      iVar3 = 5;
      do {
        *puVar4 = *(undefined4 *)puVar5;
        iVar1 = iVar3 + -1;
        bVar6 = 0 < iVar3;
        puVar4 = puVar4 + 1;
        puVar5 = puVar5 + 4;
        iVar3 = iVar1;
      } while (iVar1 != 0 && bVar6);
      *(undefined4 *)((long)auStackY_182 + (long)((char)lastEvent * 0x1c)) =
           *(undefined4 *)(players[0].rec.country + slotOff);
      iVar3 = playerIdx;
    }
    bVar6 = SCARRY2(playerIdx,1);
    playerIdx = playerIdx + 1;
  } while (!bVar6);
  if (iVar3 != 0) {
    jt_PlaySound(0x12);
    MacTraps::SetRect(&boxRect,0x28,0x46,0x1d3,0xaa);
    MacTraps::FillRect(&boxRect,&qd.white);
    MacTraps::FrameRect(&boxRect);
    MacTraps::MoveTo(0xb4,0x5a);
    MacTraps::DrawString((ConstStringPtr)"\x10New World Record");
    MacTraps::MoveTo(0x3c,0x82);
    jt_DrawRecordLine(&recFile,lastEvent);
    jt_WaitTicksOrInput(true,600);
  }
  jt_StopSound();
  jt_CloseRecordsFile(&recFile,iVar3 != 0);
  MacTraps::UnloadSeg(jt_CloseRecordsFile);
  return;
}


// ===== ComputeMedalStandings @ 001501bc (CODE 21:0x1bc) size=172 purge=0 storage=custom callers=[SetState]
// proto: void ComputeMedalStandings(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void ComputeMedalStandings(void)

{
  long lVar1;
  uchar *puVar2;
  int lastPlayer;
  int playerIdx;
  bool bVar3;
  
  sndTable = (SndTBank **)MacTraps::GetResource(DAT_00150268,100);
  jt_SetSoundTable(sndTable);
  lastEvent = ST_FINAL_STANDINGS;
  lastPlayer = (int)(char)numPlayers;
  playerIdx = 1;
  do {
    if (lastPlayer < playerIdx) {
      return;
    }
    lVar1 = (long)(playerIdx * 0x24);
    puVar2 = players[0].rec.name + lVar1 + -8;
    puVar2[0] = '\0';
    puVar2[1] = '\0';
    puVar2[2] = '\0';
    puVar2[3] = '\0';
    puVar2 = players[0].rec.name + lVar1 + -4;
    puVar2[0] = '\0';
    puVar2[1] = '\0';
    puVar2[2] = '\0';
    puVar2[3] = '\0';
    players[0].rec.name[lVar1 + -1] =
         (players[0].rec.medals[lVar1 + 1] & 0xf) +
         (players[0].rec.medals[lVar1] >> 4) * '\x03' +
         (players[0].rec.medals[lVar1] & 0xf) * '\x05';
    bVar3 = SCARRY2(playerIdx,1);
    playerIdx = playerIdx + 1;
  } while (!bVar3);
  return;
}


// ===== RunResultsDialog @ 0015026c (CODE 21:0x26c) size=1272 purge=0 storage=custom callers=[RunState]
// proto: void RunResultsDialog(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunResultsDialog(void)

{
  byte *pbVar1;
  byte bVar2;
  int iVar3;
  char cVar4;
  uint uVar5;
  int iVar6;
  byte medalIdx;
  int iVar7;
  uchar *puVar8;
  bool bVar9;
  bool bVar10;
  int aiStackY_803a [15447];
  Boolean BVar13;
  ulong uVar11;
  uchar *puVar12;
  uchar auStack_660 [256];
  uchar auStack_560 [256];
  uchar auStack_460 [256];
  long fanfareEnd;
  uchar itemText [256];
  uchar auStack_25c [256];
  uchar auStack_15c [256];
  Rect itemRect;
  short itemType;
  Handle itemHandle;
  undefined4 uStack_4c;
  undefined2 local_48;
  bool local_45;
  bool local_44;
  long scoreA;
  long scoreB;
  short local_3a;
  undefined4 uStack_38;
  int standings [24];
  long slotOff;
  
  overlayRefNum = MacTraps::OpenResFile((ConstStringPtr)"\x05Flags");
  MacTraps::FlushEvents(-1,0);
  jt_OpenGameDialog(DLG_RESULTS,true);
  uVar5 = (uint)(char)lastEvent;
  bVar9 = uVar5 == 0;
  if ((-1 < (int)uVar5) && (bVar9 = uVar5 == 0xf, (int)uVar5 < 0x10)) {
    bVar9 = (setHigherIsBetter_Results[(long)(int)-(uVar5 >> 3) + 1] & '\x01' << ((ulong)uVar5 & 7))
            != 0;
  }
  fanfareEnd = 0;
  if (gameState == ST_FINAL_STANDINGS) {
    jt_PlaySound(0x15);
    uVar11 = MacTraps::TickCount();
    fanfareEnd = uVar11 + 600;
  }
  for (local_3a = 1; local_3a < 9; local_3a = local_3a + 1) {
    *(undefined4 *)((long)standings + (long)(local_3a * 6) + -4) =
         *(undefined4 *)(players[0].rec.name + (long)(local_3a * 0x24) + -4);
    *(short *)((long)standings + (long)(local_3a * 6) + -6) = local_3a;
  }
  if ('\x01' < (char)numPlayers) {
    for (local_3a = (int)(char)numPlayers; 1 < local_3a; local_3a = local_3a + -1) {
      iVar6 = local_3a + -1;
      iVar7 = 1;
      do {
        if (iVar6 < iVar7) break;
        scoreA = *(long *)((long)standings + (long)(local_3a * 6) + -4);
        scoreB = *(long *)((long)standings + (long)(iVar7 * 6) + -4);
        local_45 = scoreA < scoreB;
        local_44 = scoreB < scoreA;
        if ((bool)(scoreA < scoreB & (bVar9 ^ 1U)) || (bool)(scoreB < scoreA & bVar9)) {
          uStack_4c = *(undefined4 *)((long)standings + (long)(local_3a * 6) + -6);
          local_48 = *(undefined2 *)((long)standings + (long)(local_3a * 6) + -2);
          *(undefined4 *)((long)standings + (long)(local_3a * 6) + -6) =
               *(undefined4 *)((long)standings + (long)(iVar7 * 6) + -6);
          *(undefined2 *)((long)standings + (long)(local_3a * 6) + -2) =
               *(undefined2 *)((long)standings + (long)(iVar7 * 6) + -2);
          *(undefined4 *)((long)standings + (long)(iVar7 * 6) + -6) = uStack_4c;
          *(undefined2 *)((long)standings + (long)(iVar7 * 6) + -2) = local_48;
        }
        bVar10 = SCARRY2(iVar7,1);
        iVar7 = iVar7 + 1;
      } while (!bVar10);
    }
  }
  if (gameState != ST_FINAL_STANDINGS) {
    for (medalIdx = 0; (char)medalIdx < '\x03'; medalIdx = medalIdx + 1) {
      slotOff = (long)(*(int *)((long)standings + (long)(((char)medalIdx + 1) * 6) + -6) * 0x24);
      bVar2 = *(byte *)(slotOff + 0x1ffcd8 + (long)((int)(char)medalIdx >> 1));
      uVar11 = (ulong)(((int)(char)medalIdx & 1U) << 2);
      pbVar1 = (byte *)(slotOff + 0x1ffcd8 + (long)(int)((uint)(int)(char)medalIdx >> 1));
      *pbVar1 = (-0x10 << uVar11 | 0xf0U >> 8 - uVar11) & *pbVar1;
      *pbVar1 = ((bVar2 >> ((medalIdx & 1) << 2) & 0xf) + 1 & 0xf) << uVar11 | *pbVar1;
    }
  }
  for (local_3a = 1; local_3a < 9; local_3a = local_3a + 1) {
    slotOff = (long)(*(int *)((long)standings + (long)(local_3a * 6) + -6) * 0x24);
    bVar9 = local_3a <= (char)numPlayers;
    if (local_3a < 4) {
      iVar7 = local_3a + 5;
      MacTraps::GetDialogItem(curDialog,iVar7,&itemType,&itemHandle,&itemRect);
      if (bVar9) {
        itemHandle = MacTraps::GetResource
                               (DAT_0015076e,(char)players[0].rec.country[slotOff + 4] + 300);
      }
      else {
        MacTraps::OffsetRect(&itemRect,1000,0);
      }
      MacTraps::SetDialogItem(curDialog,iVar7,itemType,itemHandle,&itemRect);
    }
    uStack_38._2_2_ = local_3a * 4 + 5;
    for (iVar7 = 0; iVar7 < 4; iVar7 = iVar7 + 1) {
      iVar6 = iVar7 + uStack_38._2_2_;
      MacTraps::GetDialogItem(curDialog,iVar6,&itemType,&itemHandle,&itemRect);
      if (bVar9) {
        MacTraps::GetDialogItemText(itemHandle,itemText);
        if (iVar7 == 0) {
          puVar12 = *jt_FormatScore(*(sdword *)(players[0].rec.name + slotOff + -4),lastEvent);
          puVar8 = itemText;
          iVar6 = 0x40;
          do {
            *(undefined4 *)puVar8 = *(undefined4 *)puVar12;
            iVar3 = iVar6 + -1;
            bVar10 = 0 < iVar6;
            puVar12 = puVar12 + 4;
            puVar8 = puVar8 + 4;
            iVar6 = iVar3;
          } while (iVar3 != 0 && bVar10);
        }
        else if (iVar7 == 1) {
          puVar12 = itemText;
          puVar8 = players[0].rec.name + slotOff;
          iVar6 = 5;
          do {
            *(undefined4 *)puVar12 = *(undefined4 *)puVar8;
            iVar3 = iVar6 + -1;
            bVar10 = 0 < iVar6;
            puVar12 = puVar12 + 4;
            puVar8 = puVar8 + 4;
            iVar6 = iVar3;
          } while (iVar3 != 0 && bVar10);
        }
        else if (iVar7 == 2) {
          itemText._0_4_ = *(undefined4 *)(players[0].rec.country + slotOff);
        }
        else if (iVar7 == 3) {
          jt_NumToString((ulong)(players[0].rec.medals[slotOff] & 0xf),&auStack_25c);
          jt_NumToString((ulong)(players[0].rec.medals[slotOff] >> 4),&itemText);
          jt___CAT(3,&auStack_460,&itemText,(Str255 *)"\b        ",&auStack_25c);
          puVar12 = auStack_15c;
          puVar8 = auStack_460;
          iVar6 = 0x40;
          do {
            *(undefined4 *)puVar12 = *(undefined4 *)puVar8;
            iVar3 = iVar6 + -1;
            bVar10 = 0 < iVar6;
            puVar12 = puVar12 + 4;
            puVar8 = puVar8 + 4;
            iVar6 = iVar3;
          } while (iVar3 != 0 && bVar10);
          jt_NumToString((ulong)(players[0].rec.medals[slotOff + 1] & 0xf),&itemText);
          jt___CAT(3,&auStack_560,&itemText,(Str255 *)"\b        ",&auStack_15c);
          puVar12 = auStack_25c;
          puVar8 = auStack_560;
          iVar6 = 0x40;
          do {
            *(undefined4 *)puVar12 = *(undefined4 *)puVar8;
            iVar3 = iVar6 + -1;
            bVar10 = 0 < iVar6;
            puVar12 = puVar12 + 4;
            puVar8 = puVar8 + 4;
            iVar6 = iVar3;
          } while (iVar3 != 0 && bVar10);
          jt_NumToString((ulong)((players[0].rec.medals[slotOff + 1] & 0xf) +
                                (uint)(players[0].rec.medals[slotOff] >> 4) * 3 +
                                (players[0].rec.medals[slotOff] & 0xf) * 5),&auStack_15c);
          jt___CAT(3,&auStack_660,&auStack_15c,(Str255 *)"\b        ",&auStack_25c);
          puVar12 = itemText;
          puVar8 = auStack_660;
          iVar6 = 0x40;
          do {
            *(undefined4 *)puVar12 = *(undefined4 *)puVar8;
            iVar3 = iVar6 + -1;
            bVar10 = 0 < iVar6;
            puVar12 = puVar12 + 4;
            puVar8 = puVar8 + 4;
            iVar6 = iVar3;
          } while (iVar3 != 0 && bVar10);
        }
        MacTraps::SetDialogItemText(itemHandle,itemText);
      }
      else {
        MacTraps::OffsetRect(&itemRect,1000,0);
        MacTraps::SetDialogItem(curDialog,iVar6,itemType,itemHandle,&itemRect);
      }
    }
  }
  MacTraps::ShowWindow(curDialog);
  do {
    uVar11 = MacTraps::TickCount();
    if (fanfareEnd <= (long)uVar11) break;
    BVar13 = MacTraps::Button();
    cVar4 = __pascal_result(BVar13);
  } while (cVar4 == '\0');
  jt_PlaySound((char)players[0].rec.country[(long)(standings[0] * 0x24) + 4] + -1);
  MacTraps::ModalDialog((ModalFilterUPP)0x0,&local_3a);
  MacTraps::DisposeDialog(curDialog);
  MacTraps::CloseResFile(overlayRefNum);
  jt_StopSound();
  jt_HUnlock((Handle)sndTable);
  jt_HPurge((Handle)sndTable);
  jt_SetState(ST_SEQUENCER);
  return;
}


