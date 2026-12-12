// ===== EnterWorldRecords @ 00160000 (CODE 22:0x0) size=102 purge=0 storage=custom callers=[SetState]
// proto: void EnterWorldRecords(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void EnterWorldRecords(void)

{
  Rect boxRect;
  
  sndTable = (SndTBank **)MacTraps::GetResource(DAT_00160074,100);
  jt_SetSoundTable(sndTable);
  MacTraps::SetPort(&screenPort);
  MacTraps::SetRect(&boxRect,0x28,0x28,0x1d3,0xf5);
  MacTraps::FillRect(&boxRect,&qd.white);
  MacTraps::FrameRect(&boxRect);
  MacTraps::MoveTo(200,0x3c);
  MacTraps::DrawString((ConstStringPtr)"\rWorld Records");
  MacTraps::InitCursor();
  MacTraps::SetCursor(&watchCursor);
  return;
}


// ===== RunWorldRecords @ 00160078 (CODE 22:0x78) size=210 purge=0 storage=custom callers=[RunState]
// proto: void RunWorldRecords(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunWorldRecords(void)

{
  int row;
  GameState eventState;
  Rect okRect;
  RecordsFile recFile;
  
  jt_OpenRecordsFile(&recFile);
  jt_CloseRecordsFile(&recFile,false);
  MacTraps::UnloadSeg(jt_CloseRecordsFile);
  jt_PlaySound(0x13);
  row = 0;
  for (eventState = ST_HOT_DOG; (char)eventState < '\x0e'; eventState = eventState + ST_SEQUENCER) {
    MacTraps::MoveTo(0x37,row * 0x14 + 100);
    jt_DrawRecordLine(&recFile,eventState);
    row = row + 1;
  }
  MacTraps::SetRect(&okRect,0x96,0xdc,200,0xf0);
  MacTraps::FrameRoundRect(&okRect,8,8);
  MacTraps::MoveTo(0xa8,0xea);
  MacTraps::DrawString((ConstStringPtr)"\x02OK");
  MacTraps::InitCursor();
  jt_WaitTicksOrInput(true,0);
  jt_StopSound();
  jt_HUnlock((Handle)sndTable);
  jt_HPurge((Handle)sndTable);
  jt_SetState(ST_SEQUENCER);
  return;
}


