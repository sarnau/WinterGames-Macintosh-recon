// ===== code6_start @ 00060000 (CODE 6:0x0) size=58 purge=6 storage=custom callers=[SetAnimation]
// proto: ASerSeries * * code6_start(AninList * * aninList, sword animIndex)  ret@Stack[0xa]:4  params@[aninList=Stack[0x6]:4, animIndex=Stack[0x4]:2]

/* Lisa Pascal: callee pops 6 arg bytes, result slot (4 bytes) at A6+14 */

ASerSeries ** code6_start(AninList **aninList,sword animIndex)

{
  ASerSeries **ppAVar1;
  
  if (animIndex < 0 || (*aninList)->last < animIndex) {
    ppAVar1 = (ASerSeries **)0x0;
  }
  else {
    ppAVar1 = *(ASerSeries ***)((long)(*aninList)->series + (long)(animIndex << 2));
  }
  return ppAVar1;
}


// ===== SetAnimation @ 0006003a (CODE 6:0x3a) size=74 purge=14 storage=custom callers=[BiathlonLoadSection, BiathlonStepFrame, HotDogDrawFrame, HotDogStepStunt, InitActor, OpeningInit, OpeningRunParade, SkiJumpFlight, SkiJumpFlightView, SkiJumpTakeOffAir]
// proto: void SetAnimation(AnimState * anim, sword animIndex, AninList * * aninList, SpinList * * spinList)  ret@<VOID>  params@[anim=Stack[0xe]:4, animIndex=Stack[0xc]:2, aninList=Stack[0x8]:4, spinList=Stack[0x4]:4]

/* Lisa Pascal: callee pops 14 arg bytes */

void SetAnimation(AnimState *anim,sword animIndex,AninList **aninList,SpinList **spinList)

{
  ASerSeries **local_c;
  
  anim->spin = spinList;
  local_c = code6_start(aninList,animIndex);
  anim->aser = local_c;
  local_c = (ASerSeries **)MacTraps::TickCount();
  anim->nextTick = (long)local_c;
  anim->cursor = '\0';
  anim->flags = (*anim->aser)->flags;
  return;
}


// ===== StepAnimation @ 00060084 (CODE 6:0x84) size=344 purge=8 storage=custom callers=[BiathlonSkiSection, OpeningParade, RunState, SkiJumpInRun, SkiJumpRunOut]
// proto: void StepAnimation(AnimState * anim, sdword ticks)  ret@<VOID>  params@[anim=Stack[0x8]:4, ticks=Stack[0x4]:4]

/* Lisa Pascal: callee pops 8 arg bytes */

void StepAnimation(AnimState *anim,sdword ticks)

{
  uint cursor;
  uint local_D6w_76;
  ASerSeries *series;
  uint lastIdx;
  
  series = *anim->aser;
  if (anim->nextTick <= ticks) {
    lastIdx = (*anim->aser)->last;
    cursor = (uint)anim->cursor;
    local_D6w_76 = 1;
    if ((anim->flags & 0x80) != 0) {
      local_D6w_76 = 2;
    }
    if ((anim->flags & 1) == 0) {
      if ((anim->flags & 2) != 0) {
        cursor = cursor - local_D6w_76;
      }
    }
    else {
      cursor = local_D6w_76 + cursor;
    }
    if (((int)cursor < 0) || ((int)lastIdx < (int)cursor)) {
      if ((anim->flags & 4) == 0) {
        if ((anim->flags & 8) == 0) {
          cursor = (uint)anim->cursor;
        }
        else {
          anim->flags = anim->flags ^ 3;
          if ((int)cursor < 0) {
            cursor = local_D6w_76;
          }
          else {
            cursor = lastIdx - local_D6w_76;
          }
        }
      }
      else if ((int)cursor < 0) {
        cursor = lastIdx;
      }
      else {
        cursor = 0;
      }
    }
    if (series->data[(int)cursor] < 0) {
      cursor = (int)series->data[(int)cursor] + cursor;
    }
    if ((anim->flags & 0x80) == 0) {
      anim->nextTick = ticks + (ulong)(*anim->aser)->delay;
    }
    else {
      anim->nextTick = ticks + (int)series->data[(int)(cursor + 1)];
    }
    anim->cursor = (uchar)cursor;
  }
  return;
}


// ===== CurrentAnimFrame @ 000601dc (CODE 6:0x1dc) size=60 purge=4 storage=custom callers=[BiathlonStepFrame, HotDogDrawFrame, OpeningParade, SkiJumpDrawFrame]
// proto: SpatFrame * * CurrentAnimFrame(AnimState * anim)  ret@Stack[0x8]:4  params@[anim=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes, result slot (4 bytes) at A6+12 */

SpatFrame ** CurrentAnimFrame(AnimState *anim)

{
  SpatFrame **frame;
  
  frame = jt_GetSpriteFrame(anim->spin,(int)(*anim->aser)->data[(int)(uint)anim->cursor]);
  return frame;
}


// ===== SelectLIMTSegment @ 00060218 (CODE 6:0x218) size=60 purge=2 storage=custom callers=[LoadLIMT, OpeningParade]
// proto: void SelectLIMTSegment(sword segIndex)  ret@<VOID>  params@[segIndex=Stack[0x4]:2]

/* Lisa Pascal: callee pops 2 arg bytes */

void SelectLIMTSegment(sword segIndex)

{
  limtCurPt = *(Point *)((long)&(*limtHandle)->pts[0].v + (long)(segIndex << 2));
  limtNextPt = *(Point *)((long)&(*limtHandle)->pts[0].v + (long)((segIndex + 1) * 4));
  limtSegIndex = segIndex + 2;
  return;
}


// ===== LoadLIMT @ 00060254 (CODE 6:0x254) size=48 purge=4 storage=custom callers=[BobsledInit, InitActor]
// proto: void LoadLIMT(sword resID, sword startIndex)  ret@<VOID>  params@[resID=Stack[0x6]:2, startIndex=Stack[0x4]:2]

/* Lisa Pascal: callee pops 4 arg bytes */

void LoadLIMT(sword resID,sword startIndex)

{
  limtHandle = (LimtProfile **)MacTraps::GetResource(DAT_00060284,resID);
  MacTraps::LoadResource((Handle)limtHandle);
  jt_HNoPurge((Handle)limtHandle);
  SelectLIMTSegment(startIndex);
  return;
}


// ===== ReleaseLIMT @ 00060288 (CODE 6:0x288) size=22 purge=0 storage=custom callers=[BiathlonMain]
// proto: void ReleaseLIMT(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void ReleaseLIMT(void)

{
  if (limtHandle != (LimtProfile **)0x0) {
    jt_HPurge((Handle)limtHandle);
  }
  return;
}


// ===== GroundHeightAt @ 0006029e (CODE 6:0x29e) size=132 purge=4 storage=custom callers=[BiathlonStepFrame, HotDogDrawFrame, OpeningParade, SkiJumpDrawFrame]
// proto: bool GroundHeightAt(GameObject * obj)  ret@Stack[0x8]:1  params@[obj=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes, result slot (1 bytes) at A6+12 */

bool GroundHeightAt(GameObject *obj)

{
  bool bVar1;
  sdword sVar2;
  int objX;
  int temp_41f6911bc95;
  
  bVar1 = false;
  objX = *(int *)&(obj->x).pos;
  while (limtNextPt.h < objX) {
    limtCurPt = limtNextPt;
    temp_41f6911bc95 = limtSegIndex << 2;
    limtSegIndex = limtSegIndex + 1;
    bVar1 = true;
    limtNextPt = *(Point *)((long)&(*limtHandle)->pts[0].v + (long)temp_41f6911bc95);
  }
  sVar2 = jt__I_MUL4((long)(objX - limtCurPt.h),(long)(limtNextPt.v - limtCurPt.v));
  sVar2 = jt_IDIVMOD(sVar2,(long)(limtNextPt.h - limtCurPt.h));
  *(int *)&(obj->y).pmax = (int)sVar2 + limtCurPt.v;
  return bVar1;
}


