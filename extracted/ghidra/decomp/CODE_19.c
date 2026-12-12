// ===== EnterRegistration @ 00130000 (CODE 19:0x0) size=138 purge=0 storage=custom callers=[SetState]
// proto: void EnterRegistration(void)  ret@<VOID>

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Lisa Pascal: callee pops 0 arg bytes */

void EnterRegistration(void)

{
  char acStack_104 [4];
  char acStack_100 [4];
  undefined4 uStack_fc;
  
  players[1].rec.flag = CTRY_EPX;
  builtin_memcpy((((PlayerSlot *)(&players[0].rec + 1))->rec).country,"\x03EPX",4);
  acStack_104 = (char  [4])s_Contestant_00130094._0_4_;
  acStack_100 = (char  [4])s_Contestant_00130094._4_4_;
  uStack_fc = ram0x0013009c;
  jt_BlockMove(acStack_104,(Ptr)((long)players + 0x2c),0x14);
  if (competing == '\x01') {
    sndTable = (SndTBank **)MacTraps::GetResource(ResType_00130090,100);
    jt_SetSoundTable(sndTable);
    overlayRefNum = MacTraps::OpenResFile((ConstStringPtr)"\x05Flags");
    jt_OpenGameDialog(DLG_REGISTRATION,true);
  }
  else {
    numPlayers = '\x01';
    jt_SetState(ST_SEQUENCER);
  }
  return;
}


// ===== RegistrationUnhighlight @ 001300a0 (CODE 19:0xa0) size=56 purge=4 storage=custom callers=[RegistrationHighlightItem, RunRegistration]
// proto: void RegistrationUnhighlight(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Erases the highlight frame around the selected dialog item, if any
   Lisa Pascal: callee pops 4 arg bytes */

void RegistrationUnhighlight(Ptr parentFrame)

{
  if (parentFrame[-0x25] != '\0') {
    jt_StopSound();
    MacTraps::PenSize(3,3);
    MacTraps::PenMode(10);
    MacTraps::FrameRect((Rect *)(parentFrame + -0x22));
    parentFrame[-0x25] = '\0';
    MacTraps::PenNormal();
  }
  return;
}


// ===== RegistrationHighlightItem @ 001300d8 (CODE 19:0xd8) size=174 purge=6 storage=custom callers=[RunRegistration]
// proto: void RegistrationHighlightItem(DlgFlagsItem itemNo, Ptr parentFrame)  ret@<VOID>  params@[itemNo=Stack[0x8]:2, parentFrame=Stack[0x4]:4]

/* Frames a dialog item with a thick XOR pen, records the selection and plays its sound
   Lisa Pascal: callee pops 6 arg bytes */

void RegistrationHighlightItem(DlgFlagsItem itemNo,Ptr parentFrame)

{
  if (parentFrame[-0x25] != '\0') {
    RegistrationUnhighlight(parentFrame);
  }
  MacTraps::GetDialogItem
            (curDialog,itemNo,(short *)(parentFrame + -0x12),(Handle *)(parentFrame + -0xe),
             (Rect *)(parentFrame + -0x22));
  *(int *)(parentFrame + -0x22) = *(int *)(parentFrame + -0x22) + -4;
  *(int *)(parentFrame + -0x20) = *(int *)(parentFrame + -0x20) + -4;
  *(int *)(parentFrame + -0x1c) = *(int *)(parentFrame + -0x1c) + 3;
  *(int *)(parentFrame + -0x1e) = *(int *)(parentFrame + -0x1e) + 3;
  MacTraps::PenSize(3,3);
  *(int *)(parentFrame + -0x1e) = *(int *)(parentFrame + -0x1e) + 1;
  *(int *)(parentFrame + -0x1c) = *(int *)(parentFrame + -0x1c) + 1;
  MacTraps::FrameRect((Rect *)(parentFrame + -0x22));
  parentFrame[-0x25] = (char)itemNo + (char)*(undefined2 *)(parentFrame + -0x24) + -0x31;
  jt_PlaySound(parentFrame[-0x25] + -1);
  return;
}


// ===== RunRegistration @ 00130186 (CODE 19:0x186) size=610 purge=0 storage=custom callers=[RunState]
// proto: void RunRegistration(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunRegistration(void)

{
  int iVar1;
  int iVar2;
  undefined4 *puVar3;
  char *pcVar4;
  byte itemText [256];
  undefined4 countryCodes [64];
  uchar selCountry;
  int pictBase;
  Rect itemRect;
  short itemType [2];
  Handle flagPict;
  Handle textItem;
  DlgFlagsItem itemHit [3];
  bool done;
  byte nameLen;
  long slotOff;
  
  numPlayers = '\0';
  pictBase = 0x12d;
  selCountry = '\0';
  pcVar4 = "PICT6USAFRAGBRURSCANMEXJPNHOLEPXFRGAUTITAESPDENAUSNORIRLBRA";
  puVar3 = countryCodes;
  iVar2 = 0xe;
  do {
    pcVar4 = pcVar4 + 4;
    *puVar3 = *(undefined4 *)pcVar4;
    iVar1 = iVar2 + -1;
    done = 0 < iVar2;
    puVar3 = puVar3 + 1;
    iVar2 = iVar1;
  } while (iVar1 != 0 && done);
  MacTraps::ShowWindow(curDialog);
  MacTraps::SetPort(curDialog);
  do {
    MacTraps::ModalDialog((ModalFilterUPP)0x0,(short *)itemHit);
    done = false;
    if (itemHit[0] == REG_DONE) {
      MacTraps::GetDialogItem(curDialog,4,itemType,&textItem,&itemRect);
      MacTraps::GetDialogItemText(textItem,itemText);
      nameLen = itemText[0];
      if (itemText[0] == 0) {
        done = true;
      }
      else {
        MacTraps::SetDialogItemText(textItem,(ConstStringPtr)"");
        if (selCountry == '\0') {
          RegistrationHighlightItem(REG_FLAG_9,(Ptr)(itemHit + 3));
        }
        numPlayers = numPlayers + '\x01';
        slotOff = (long)((char)numPlayers * 0x24);
        players[0].rec.country[slotOff + 4] = selCountry;
        players[0].rec.country[slotOff] = '\x03';
        for (iVar2 = 1; iVar2 < 4; iVar2 = iVar2 + 1) {
          *(undefined1 *)(slotOff + 0x1ffcd2 + (long)iVar2) =
               *(undefined1 *)((long)countryCodes + (long)(iVar2 + ((char)selCountry + -1) * 3));
        }
        if (0x13 < nameLen) {
          itemText[0] = 0x13;
        }
        jt_BlockMove((Ptr)itemText,(Ptr)(players[0].rec.name + slotOff),0x14);
        RegistrationUnhighlight((Ptr)(itemHit + 3));
        if ((char)numPlayers < '\b') {
          MacTraps::GetDialogItem(curDialog,3,itemType,&textItem,&itemRect);
          MacTraps::GetDialogItemText(textItem,itemText);
          itemText[(int)(uint)itemText[0]] = numPlayers + 0x31;
          MacTraps::SetDialogItemText(textItem,itemText);
          MacTraps::InvalRect(&itemRect);
        }
        else {
          done = true;
        }
      }
    }
    else if (itemHit[0] == REG_MORE_FLAGS) {
      RegistrationUnhighlight((Ptr)(itemHit + 3));
      if (pictBase == 0x12d) {
        pictBase = 0x136;
      }
      else {
        pictBase = 0x12d;
      }
      for (iVar2 = 0; iVar2 < 9; iVar2 = iVar2 + 1) {
        itemHit[0] = iVar2 + REG_FLAG_1;
        MacTraps::GetDialogItem(curDialog,itemHit[0],itemType,&flagPict,&itemRect);
        jt_HPurge(flagPict);
        flagPict = MacTraps::GetResource
                             (s_PICT6USAFRAGBRURSCANMEXJPNHOLEPX_001303ea._0_4_,pictBase + iVar2);
        MacTraps::SetDialogItem(curDialog,itemHit[0],itemType[0],flagPict,&itemRect);
        MacTraps::InvalRect(&itemRect);
      }
    }
    else if (4 < (int)itemHit[0]) {
      RegistrationHighlightItem(itemHit[0],(Ptr)(itemHit + 3));
    }
    MacTraps::PenNormal();
  } while (!done);
  MacTraps::CloseResFile(overlayRefNum);
  MacTraps::DisposeDialog(curDialog);
  MacTraps::HideCursor();
  jt_StopSound();
  jt_HUnlock((Handle)sndTable);
  jt_HPurge((Handle)sndTable);
  if (numPlayers == '\0') {
    pendingStates = 0;
  }
  jt_SetState(ST_SEQUENCER);
  return;
}


