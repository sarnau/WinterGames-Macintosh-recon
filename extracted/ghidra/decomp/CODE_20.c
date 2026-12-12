// ===== CloseRecordsFile @ 00140000 (CODE 20:0x0) size=98 purge=6 storage=custom callers=[CheckWorldRecords, OpenRecordsFile, RunWorldRecords]
// proto: void CloseRecordsFile(RecordsFile * records, bool writeBack)  ret@<VOID>  params@[records=Stack[0x6]:4, writeBack=Stack[0x4]:1]

/* Lisa Pascal: callee pops 6 arg bytes */

void CloseRecordsFile(RecordsFile *records,bool writeBack)

{
  sdword byteCount;
  
  if (writeBack) {
    jt_SetFPos(recordsRefNum,1,0);
    byteCount = 0xa8;
    jt_FSWrite(recordsRefNum,&byteCount,(Ptr)records);
  }
  jt_FSClose(recordsRefNum);
  if (writeBack) {
    jt_FlushVol((Str255 *)0x0,0);
  }
  return;
}


// ===== OpenRecordsFile @ 00140062 (CODE 20:0x62) size=194 purge=4 storage=custom callers=[CheckWorldRecords, RunWorldRecords]
// proto: void OpenRecordsFile(RecordsFile * records)  ret@<VOID>  params@[records=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void OpenRecordsFile(RecordsFile *records)

{
  int byteIdx;
  RecordsFile *pRVar1;
  bool bVar2;
  undefined1 fndrInfo [16];
  undefined4 byteCount;
  short err;
  
  err = jt_GetFInfo((Str255 *)"\rWorld Records",0,fndrInfo);
  byteCount = 0xa8;
  if (err != 0) {
    jt_FSDelete((Str255 *)"\rWorld Records",0);
    jt_Create((Str255 *)"\rWorld Records",0,ResType_00140132,ResType_00140132);
    byteIdx = 0;
    pRVar1 = records;
    do {
      if (byteCount._2_2_ < byteIdx) break;
      *(undefined1 *)&pRVar1->rec[0].score = 0;
      pRVar1 = (RecordsFile *)((long)&pRVar1->rec[0].score + 1);
      bVar2 = SCARRY2(byteIdx,1);
      byteIdx = byteIdx + 1;
    } while (!bVar2);
    records->rec[1].score = 0x633b09;
    records->rec[5].score = 0x633b09;
    jt_FSOpen((Str255 *)"\rWorld Records",0,&recordsRefNum);
    CloseRecordsFile(records,true);
  }
  jt_FSOpen((Str255 *)"\rWorld Records",0,&recordsRefNum);
  jt_FSRead(recordsRefNum,&byteCount,(Ptr)records);
  return;
}


// ===== DrawStringInField @ 00140136 (CODE 20:0x136) size=60 purge=6 storage=custom callers=[DrawRecordLine]
// proto: void DrawStringInField(Str255 * str, sword fieldWidth)  ret@<VOID>  params@[str=Stack[0x6]:4, fieldWidth=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes */

void DrawStringInField(Str255 *str,sword fieldWidth)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  uchar *puVar4;
  uchar localStr [256];
  short strWidth;
  
  puVar4 = localStr;
  iVar3 = 0x40;
  do {
    *(undefined4 *)puVar4 = *(undefined4 *)str;
    iVar2 = iVar3 + -1;
    bVar1 = 0 < iVar3;
    str = (Str255 *)((long)str + 4);
    puVar4 = puVar4 + 4;
    iVar3 = iVar2;
  } while (iVar2 != 0 && bVar1);
  strWidth = MacTraps::StringWidth(localStr);
  MacTraps::DrawString(localStr);
  MacTraps::Move(fieldWidth - strWidth,0);
  return;
}


// ===== DrawRecordLine @ 00140172 (CODE 20:0x172) size=232 purge=6 storage=custom callers=[CheckWorldRecords, RunWorldRecords]
// proto: void DrawRecordLine(RecordsFile * records, GameState eventState)  ret@<VOID>  params@[records=Stack[0x6]:4, eventState=Stack[0x4]:1]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Lisa Pascal: callee pops 6 arg bytes */

void DrawRecordLine(RecordsFile *records,GameState eventState)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  uchar eventName [4];
  uchar auStack_1ac [4];
  undefined2 auStack_1a8 [2];
  undefined2 auStack_1a4 [12];
  sdword sStack_18c;
  uchar auStack_188 [20];
  uchar auStack_174 [196];
  Point penPos;
  undefined4 localRecords [42];
  long recOff;
  
  puVar4 = localRecords;
  iVar3 = 0x2a;
  do {
    *puVar4 = *(undefined4 *)records;
    iVar2 = iVar3 + -1;
    bVar1 = 0 < iVar3;
    records = (RecordsFile *)((long)records + 4);
    puVar4 = puVar4 + 1;
    iVar3 = iVar2;
  } while (iVar2 != 0 && bVar1);
  switch(eventState) {
  case ST_HOT_DOG:
    eventName = (uchar  [4])s_Hot_Dog_00140296._0_4_;
    auStack_1ac = (uchar  [4])s_Hot_Dog_00140296._4_4_;
    break;
  case ST_BIATHLON:
    eventName = (uchar  [4])s_Biathlon_0014029e._0_4_;
    auStack_1ac = (uchar  [4])s_Biathlon_0014029e._4_4_;
    auStack_1a8[0] = ram0x001402a6;
    break;
  case ST_FIGURE_SKATING:
    eventName = (uchar  [4])s_Figure_Skating_00140274._0_4_;
    auStack_1ac = (uchar  [4])s_Figure_Skating_00140274._4_4_;
    auStack_1a8 = (undefined2  [2])s_Figure_Skating_00140274._8_4_;
    auStack_1a4._0_4_ = ram0x00140280;
    break;
  case ST_SKI_JUMP:
    eventName = (uchar  [4])s_Ski_Jump_0014028c._0_4_;
    auStack_1ac = (uchar  [4])s_Ski_Jump_0014028c._4_4_;
    auStack_1a8[0] = ram0x00140294;
    break;
  case ST_FREE_SKATING:
    eventName = (uchar  [4])s_Free_Skating_00140266._0_4_;
    auStack_1ac = (uchar  [4])s_Free_Skating_00140266._4_4_;
    auStack_1a8 = (undefined2  [2])s_Free_Skating_00140266._8_4_;
    auStack_1a4[0] = ram0x00140272;
    break;
  case ST_BOBSLED:
    eventName = (uchar  [4])s_Bobsled_00140284._0_4_;
    auStack_1ac = (uchar  [4])s_Bobsled_00140284._4_4_;
  }
  recOff = (long)((char)eventState * 0x1c);
  DrawStringInField((Str255 *)eventName,100);
  DrawStringInField((Str255 *)(auStack_188 + recOff),0xa0);
  DrawStringInField((Str255 *)(auStack_174 + recOff),0x5a);
  MacTraps::GetPen(&penPos);
  jt_DrawScore(*(sdword *)((long)auStack_1a4 + recOff + 0x18),eventState,penPos.h,penPos.v);
  return;
}


