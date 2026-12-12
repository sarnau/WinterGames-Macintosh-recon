// ===== EnterEventSelect @ 000c0000 (CODE 12:0x0) size=26 purge=0 storage=custom callers=[SetState]
// proto: void EnterEventSelect(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void EnterEventSelect(void)

{
  gameState = ST_EVENT_SELECT;
  jt_OpenGameDialog(DLG_EVENT_SELECT,true);
  return;
}


// ===== StartCompetition @ 000c001a (CODE 12:0x1a) size=114 purge=4 storage=custom callers=[RunMainMenu]
// proto: void StartCompetition(CompMode mode, bool isCompeting)  ret@<VOID>  params@[mode=Stack[0x6]:1, isCompeting=Stack[0x4]:1]

/* Lisa Pascal: callee pops 4 arg bytes */

void StartCompetition(CompMode mode,bool isCompeting)

{
  char nibbleIdx;
  int playerIdx;
  uchar *medalByte;
  ulong shift;
  
  compMode = mode;
  competing = isCompeting;
  for (playerIdx = 1; playerIdx < 9; playerIdx = playerIdx + 1) {
    for (nibbleIdx = '\0'; nibbleIdx < '\x03'; nibbleIdx = nibbleIdx + '\x01') {
      shift = (ulong)(((int)nibbleIdx & 1U) << 2);
      medalByte = players[0].rec.medals + (int)(playerIdx * 0x24 + ((uint)(int)nibbleIdx >> 1));
      *medalByte = (-0x10 << shift | 0xf0U >> 8 - shift) & *medalByte;
      *medalByte = '\0' << shift | *medalByte;
    }
  }
  pendingStates = SS_REGISTER_THEN_SELECT;
  jt_SetState(ST_SEQUENCER);
  return;
}


// ===== RunEventSelect @ 000c008c (CODE 12:0x8c) size=472 purge=0 storage=custom callers=[RunState]
// proto: void RunEventSelect(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunEventSelect(void)

{
  char unaff_D7b;
  word eventState;
  sword sVar1;
  sword sVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  Rect itemRect;
  int itemType;
  ControlHandle ppCStack_c;
  DlgEventSelectItem itemNo;
  bool done;
  sword ctlValue;
  
  pendingStates = 0;
  if (compMode == CM_ALL) {
    pendingStates = SS_FULL_COMPETITION;
    jt_SetState(ST_SEQUENCER);
  }
  else {
    if (compMode == CM_ONE) {
      MacTraps::GetDialogItem(curDialog,1,&itemType,(Handle *)&ppCStack_c,&itemRect);
      MacTraps::MoveControl(ppCStack_c,1000,1000);
    }
    else {
      pendingStates = SS_FINAL_STANDINGS;
      for (itemNo = EVSEL_HOT_DOG; (int)itemNo < 9; itemNo = itemNo + EVSEL_OK) {
        MacTraps::GetDialogItem(curDialog,itemNo,&itemType,(Handle *)&ppCStack_c,&itemRect);
        if (itemType == 4) {
          *(ulong *)(*ppCStack_c + 0x18) = *(ulong *)(*ppCStack_c + 0x18) & 0xffffff | 0x5000000;
        }
      }
    }
    done = false;
    MacTraps::ShowWindow(curDialog);
    do {
      MacTraps::ModalDialog((ModalFilterUPP)0x0,(short *)&itemNo);
      switch(itemNo) {
      case EVSEL_OK:
      case EVSEL_CANCEL:
        done = true;
        unaff_D7b = '\0';
        if (itemNo == EVSEL_CANCEL) {
          pendingStates = 0;
        }
        break;
      case EVSEL_HOT_DOG:
        unaff_D7b = '\b';
        break;
      case EVSEL_BIATHLON:
        unaff_D7b = '\t';
        break;
      case EVSEL_FIGURE_SKATING:
        unaff_D7b = '\n';
        break;
      case EVSEL_SKI_JUMP:
        unaff_D7b = '\v';
        break;
      case EVSEL_FREE_SKATING:
        unaff_D7b = '\f';
        break;
      case EVSEL_BOBSLED:
        unaff_D7b = '\r';
      }
      if (unaff_D7b != '\0') {
        MacTraps::GetDialogItem(curDialog,itemNo,&itemType,(Handle *)&ppCStack_c,&itemRect);
        ctlValue = MacTraps::GetControlValue(ppCStack_c);
        uVar4 = (undefined1)pendingStates;
        uVar3 = (undefined1)(pendingStates >> 8);
        if (ctlValue == 0) {
          sVar2 = 2;
          eventState = (word)unaff_D7b;
          sVar1 = 0x1da;
          jt___SetSingleton(eventState);
          jt___SetUnion(sVar1,eventState,sVar2,CONCAT11(uVar3,uVar4));
          jt___SetPop(2,sVar2,CONCAT11(uVar3,uVar4));
          pendingStates = CONCAT11(uVar3,uVar4);
        }
        else {
          sVar2 = 2;
          eventState = (word)unaff_D7b;
          sVar1 = 0x202;
          jt___SetSingleton(eventState);
          jt___SetDiff(sVar1,eventState,sVar2,CONCAT11(uVar3,uVar4));
          jt___SetPop(2,sVar2,CONCAT11(uVar3,uVar4));
          pendingStates = CONCAT11(uVar3,uVar4);
        }
        if (compMode == CM_ONE) {
          done = true;
        }
        else {
          MacTraps::SetControlValue(ppCStack_c,ctlValue + 1U & 1);
        }
      }
    } while (!done);
    MacTraps::DisposeDialog(curDialog);
    if ((pendingStates != 0) && (competing != '\0')) {
      pendingStates = pendingStates | SS_OPENING_CEREMONY;
    }
    jt_SetState(ST_SEQUENCER);
  }
  return;
}


