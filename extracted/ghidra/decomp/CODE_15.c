// ===== BiathlonInit @ 000f0000 (CODE 15:0x0) size=60 purge=0 storage=custom callers=[SetState]
// proto: void BiathlonInit(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BiathlonInit(void)

{
  uchar numStr [96];
  EventVars EStack_a4;
  
  jt_NumToString(1,(Str255 *)numStr);
  jt_OpenEventOverlay(OVL_BIATHLON,true,(Str255 *)"\bBiathlon");
  ev.biathlon.sect = (SectCourse **)MacTraps::GetResource(DAT_000f003c,400);
  MacTraps::UnloadSeg(jt_OpenEventOverlay);
  return;
}


// ===== BiathlonCleanup @ 000f004a (CODE 15:0x4a) size=22 purge=0 storage=custom callers=[BiathlonMain]
// proto: void BiathlonCleanup(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BiathlonCleanup(void)

{
  MacTraps::ReleaseResource((Handle)ev.biathlon.sect);
  jt_CloseEventOverlay(OVL_BIATHLON);
  return;
}


// ===== BiathlonDrawHUDLabel @ 000f0060 (CODE 15:0x60) size=132 purge=8 storage=custom callers=[BiathlonDrawHUD]
// proto: void BiathlonDrawHUDLabel(Str255 * label, sword h, sword v)  ret@<VOID>  params@[label=Stack[0x8]:4, h=Stack[0x6]:2, v=Stack[0x4]:2]

/* Draws a fixed HUD caption on the front page and copies it to the back page
   Lisa Pascal: callee pops 8 arg bytes */

void BiathlonDrawHUDLabel(Str255 *label,sword h,sword v)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  sword left;
  Rect *r;
  Rect labelRect;
  Str255 labelCopy;
  uchar *dst;
  short textWidth;
  
  dst = labelCopy;
  iVar3 = 0x40;
  do {
    *(undefined4 *)dst = *(undefined4 *)label;
    iVar2 = iVar3 + -1;
    bVar1 = 0 < iVar3;
    label = (Str255 *)((long)label + 4);
    dst = dst + 4;
    iVar3 = iVar2;
  } while (iVar2 != 0 && bVar1);
  MacTraps::SetPort(frontPort);
  r = &labelRect;
  iVar3 = v + -9;
  left = h;
  textWidth = MacTraps::StringWidth(labelCopy);
  MacTraps::SetRect(r,left,iVar3,h + textWidth,v + 3);
  MacTraps::MoveTo(h,v);
  MacTraps::DrawString(labelCopy);
  MacTraps::CopyBits((BitMap *)&frontPort->field_0x2,(BitMap *)&backPort->field_0x2,&labelRect,
                     &labelRect,0,(RgnHandle)0x0);
  return;
}


// ===== BiathlonDrawHUDNumber @ 000f00e4 (CODE 15:0xe4) size=182 purge=8 storage=custom callers=[BiathlonDrawPulse, BiathlonDrawShotCounts]
// proto: void BiathlonDrawHUDNumber(sword value, sword h, sword v, sword width)  ret@<VOID>  params@[value=Stack[0xa]:2, h=Stack[0x8]:2, v=Stack[0x6]:2, width=Stack[0x4]:2]

/* Draws a right-aligned number in a white field on both pages
   Lisa Pascal: callee pops 8 arg bytes */

void BiathlonDrawHUDNumber(sword value,sword h,sword v,sword width)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  uchar *puVar4;
  uchar *puVar5;
  uchar catStr [258];
  Rect fieldRect;
  Str255 paddedStr;
  Str255 numStr;
  short textWidth;
  
  jt_NumToString((long)value,&numStr);
  jt___CAT(2,(Str255 *)catStr,&numStr,(Str255 *)"\x02  ");
  puVar4 = paddedStr;
  puVar5 = catStr;
  iVar3 = 0x40;
  do {
    *(undefined4 *)puVar4 = *(undefined4 *)puVar5;
    iVar2 = iVar3 + -1;
    bVar1 = 0 < iVar3;
    puVar4 = puVar4 + 4;
    puVar5 = puVar5 + 4;
    iVar3 = iVar2;
  } while (iVar2 != 0 && bVar1);
  textWidth = MacTraps::StringWidth(paddedStr);
  iVar3 = h + (width - textWidth);
  MacTraps::SetPort(frontPort);
  MacTraps::SetRect(&fieldRect,iVar3,v + -9,iVar3 + width,v);
  MacTraps::FillRect(&fieldRect,&qd.white);
  MacTraps::MoveTo(iVar3,v);
  MacTraps::DrawString(paddedStr);
  MacTraps::CopyBits((BitMap *)&frontPort->field_0x2,(BitMap *)&backPort->field_0x2,&fieldRect,
                     &fieldRect,0,(RgnHandle)0x0);
  return;
}


// ===== BiathlonDrawShotCounts @ 000f019e (CODE 15:0x19e) size=68 purge=0 storage=custom callers=[BiathlonDrawHUD, BiathlonFireShot]
// proto: void BiathlonDrawShotCounts(void)  ret@<VOID>

/* Updates the hits, misses and shots-left numbers
   Lisa Pascal: callee pops 0 arg bytes */

void BiathlonDrawShotCounts(void)

{
  BiathlonDrawHUDNumber(ev.biathlon.hits,0x105,0x13e,0x18);
  BiathlonDrawHUDNumber(ev.biathlon.misses,300,0x13e,0x18);
  BiathlonDrawHUDNumber(ev.biathlon.shotsLeft,0x154,0x13e,0x18);
  return;
}


// ===== BiathlonDrawPulse @ 000f01e2 (CODE 15:0x1e2) size=34 purge=0 storage=custom callers=[BiathlonDrawHUD, BiathlonSkiSection]
// proto: void BiathlonDrawPulse(void)  ret@<VOID>

/* Updates the pulse number (pulse32 >> 5 = bpm)
   Lisa Pascal: callee pops 0 arg bytes */

void BiathlonDrawPulse(void)

{
  BiathlonDrawHUDNumber((uint)ev.biathlon.pulse32 >> 5,0x1a4,0x13e,0x24);
  return;
}


// ===== BiathlonDrawSpeedBar @ 000f0204 (CODE 15:0x204) size=160 purge=0 storage=custom callers=[BiathlonDrawHUD, BiathlonSkiSection]
// proto: void BiathlonDrawSpeedBar(void)  ret@<VOID>

/* Draws the speed bar: black up to min(vel,vmax)>>12 px, light gray for the rest
   Lisa Pascal: callee pops 0 arg bytes */

void BiathlonDrawSpeedBar(void)

{
  int barRight;
  ulong clampedVel;
  
  MacTraps::SetPort(frontPort);
  clampedVel = player.x.vel;
  if (player.x.vmax < player.x.vel) {
    clampedVel = player.x.vmax;
  }
  barRight = ((uint)(clampedVel >> 0xc) & 0x7f) + 0x20;
  ev.biathlon.speedBarRect.right = barRight;
  ev.biathlon.scratchRect.left = barRight;
  MacTraps::FillRect(&ev.biathlon.speedBarRect,&qd.black);
  MacTraps::FillRect(&ev.biathlon.scratchRect,&qd.ltGray);
  ev.biathlon.speedBarRect.right = ev.biathlon.scratchRect.right;
  ev.biathlon.scratchRect.top = ev.biathlon.speedBarRect.top;
  ev.biathlon.scratchRect.left = ev.biathlon.speedBarRect.left;
  ev.biathlon.scratchRect.bottom = ev.biathlon.speedBarRect.bottom;
  MacTraps::InsetRect(&ev.biathlon.scratchRect,-1,-1);
  MacTraps::CopyBits((BitMap *)&frontPort->field_0x2,(BitMap *)&backPort->field_0x2,
                     &ev.biathlon.scratchRect,&ev.biathlon.scratchRect,0,(RgnHandle)0x0);
  ev.biathlon.scratchRect.top = ev.biathlon.speedBarRect.top;
  ev.biathlon.scratchRect.left = ev.biathlon.speedBarRect.left;
  ev.biathlon.scratchRect.bottom = ev.biathlon.speedBarRect.bottom;
  ev.biathlon.scratchRect.right = ev.biathlon.speedBarRect.right;
  return;
}


// ===== BiathlonDrawElapsedTime @ 000f02a4 (CODE 15:0x2a4) size=118 purge=0 storage=custom callers=[BiathlonDrawHUD, BiathlonSkiSection]
// proto: void BiathlonDrawElapsedTime(void)  ret@<VOID>

/* Draws the current player's running time
   Lisa Pascal: callee pops 0 arg bytes */

void BiathlonDrawElapsedTime(void)

{
  Rect timeRect;
  
  MacTraps::SetPort(backPort);
  MacTraps::SetRect(&timeRect,0xae,0x135,0xee,0x13e);
  MacTraps::FillRect(&timeRect,&qd.white);
  jt_DrawScore(*(sdword *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -4),ST_BIATHLON,
               0xae,0x13e);
  MacTraps::CopyBits((BitMap *)&backPort->field_0x2,(BitMap *)&frontPort->field_0x2,&timeRect,
                     &timeRect,0,(RgnHandle)0x0);
  return;
}


// ===== BiathlonDrawHUD @ 000f031a (CODE 15:0x31a) size=206 purge=0 storage=custom callers=[BiathlonLoadSection]
// proto: void BiathlonDrawHUD(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BiathlonDrawHUD(void)

{
  uchar speedLabel [4];
  uchar local_100 [252];
  
  speedLabel = (uchar  [4])s_Speed_000f0404._0_4_;
  local_100._0_2_ = s_Speed_000f0404._4_2_;
  BiathlonDrawHUDLabel((Str255 *)speedLabel,0x3c,0x130);
  BiathlonDrawHUDLabel((Str255 *)"\x04Time",0xb8,0x130);
  BiathlonDrawHUDLabel((Str255 *)"\x03Hit",0x10c,0x130);
  BiathlonDrawHUDLabel((Str255 *)"\x04Miss",300,0x130);
  BiathlonDrawHUDLabel((Str255 *)"\x05Shots",0x154,0x130);
  BiathlonDrawHUDLabel((Str255 *)"\x05Pulse",0x1aa,0x130);
  BiathlonDrawShotCounts();
  BiathlonDrawPulse();
  MacTraps::SetRect(&ev.biathlon.speedBarRect,0x20,0x135,0x80,0x13e);
  ev.biathlon.scratchRect.top = ev.biathlon.speedBarRect.top;
  ev.biathlon.scratchRect.left = ev.biathlon.speedBarRect.left;
  ev.biathlon.scratchRect.bottom = ev.biathlon.speedBarRect.bottom;
  ev.biathlon.scratchRect.right = ev.biathlon.speedBarRect.right;
  MacTraps::InsetRect(&ev.biathlon.scratchRect,-1,-1);
  MacTraps::FrameRect(&ev.biathlon.scratchRect);
  ev.biathlon.scratchRect.top = ev.biathlon.speedBarRect.top;
  ev.biathlon.scratchRect.left = ev.biathlon.speedBarRect.left;
  ev.biathlon.scratchRect.bottom = ev.biathlon.speedBarRect.bottom;
  ev.biathlon.scratchRect.right = ev.biathlon.speedBarRect.right;
  BiathlonDrawSpeedBar();
  BiathlonDrawElapsedTime();
  return;
}


// ===== BiathlonCheckTargetHit @ 000f040a (CODE 15:0x40a) size=238 purge=4 storage=custom callers=[BiathlonFireShot]
// proto: bool BiathlonCheckTargetHit(Ptr parentFrame)  ret@Stack[0x8]:1  params@[parentFrame=Stack[0x4]:4]

/* Nested in BiathlonFireShot: crosshair vs standing targets; on a hit knocks the target down and
   returns true
   Lisa Pascal: callee pops 4 arg bytes, result slot (1 bytes) at A6+12 */

bool BiathlonCheckTargetHit(Ptr parentFrame)

{
  ulong uVar1;
  Boolean BVar2;
  Rect targetRect;
  char inRect;
  uchar *standingByte;
  uint targetIdx;
  
  MacTraps::SetRect(&targetRect,0xce,0x70,0xdd,0x7f);
  if ((0x70 < ev.biathlon.crosshair.v) &&
     ((byte)(-(ev.biathlon.crosshair.v < 0x7f) & -(0x70 < ev.biathlon.crosshair.v)) != 0)) {
    uVar1 = 0;
    while (targetIdx = (uint)uVar1, (int)targetIdx < 5) {
      if ((*(uchar *)((long)((Point *)(ev.biathlon.heartSave + 6) + 2) + (long)((int)targetIdx >> 3)
                     ) & '\x01' << (uVar1 & 7)) != 0) {
        BVar2 = MacTraps::PtInRect(ev.biathlon.crosshair,&targetRect);
        inRect = __pascal_result(BVar2);
        if (inRect != '\0') {
          uVar1 = (ulong)(targetIdx & 7);
          standingByte = (uchar *)((long)((Point *)(ev.biathlon.heartSave + 6) + 2) +
                                  (long)(int)(targetIdx >> 3));
          *standingByte = (-2 << uVar1 | 0xfeU >> 8 - uVar1) & *standingByte;
          *standingByte = '\0' << uVar1 | *standingByte;
          jt_RestoreSpriteBackgrounds(player.saveUnder[1]);
          jt_RestoreSpriteBackgrounds(player.saveUnder[0]);
          *(undefined1 *)&player.saveUnder[1]->colsMinus1 = 0xff;
          *(undefined1 *)&player.saveUnder[0]->colsMinus1 = 0xff;
          MacTraps::SetPort(&screenPort);
          MacTraps::FillRect(&targetRect,&qd.black);
          MacTraps::SetPort(&altPort);
          MacTraps::FillRect(&targetRect,&qd.black);
          return true;
        }
      }
      MacTraps::OffsetRect(&targetRect,0x11,0);
      uVar1 = (ulong)(targetIdx + 1);
    }
  }
  return false;
}


// ===== BiathlonFireShot @ 000f04f8 (CODE 15:0x4f8) size=124 purge=0 storage=custom callers=[BiathlonSkiSection]
// proto: bool BiathlonFireShot(void)  ret@Stack[0x4]:1

/* Shot sound, delays the heartbeat, counts hit or miss, redraws counts; true after 5 shots at the
   range
   Lisa Pascal: callee pops 0 arg bytes, result slot (1 bytes) at A6+8 */

bool BiathlonFireShot(void)

{
  bool bVar1;
  char local_8 [4];
  ulong now;
  
  jt_PlaySound(4);
  now = MacTraps::TickCount();
  ev.biathlon.nextBeatTick = now + 0x3c;
  ev.biathlon.rangeShots = ev.biathlon.rangeShots + 1;
  ev.biathlon.shotsLeft = ev.biathlon.shotsLeft + -1;
  bVar1 = BiathlonCheckTargetHit(local_8 + 4);
  if (bVar1) {
    ev.biathlon.hits = ev.biathlon.hits + 1;
  }
  else {
    ev.biathlon.misses = ev.biathlon.misses + 1;
  }
  bVar1 = 4 < ev.biathlon.rangeShots;
  BiathlonDrawShotCounts();
  return bVar1;
}


// ===== BiathlonSetTerrainPush @ 000f0574 (CODE 15:0x574) size=94 purge=2 storage=custom callers=[BiathlonLoadSection, BiathlonStepFrame]
// proto: void BiathlonSetTerrainPush(BiathlonTerrain terrain)  ret@<VOID>  params@[terrain=Stack[0x4]:2]

/* Sets pushInc/pushCap for a section type (0 flat, 2 downhill, 3 shooting: no push) and resets
   pushPower; uphill sections start on 0 and switch to 1 (negative push, backward accel) when the
   ground segment changes
   Lisa Pascal: callee pops 2 arg bytes */

void BiathlonSetTerrainPush(BiathlonTerrain terrain)

{
  if (terrain == BT_FLAT) {
    ev.biathlon.pushCap = -0x5f00;
    ev.biathlon.pushInc = 0xc00;
  }
  else if (terrain == BT_UPHILL) {
    ev.biathlon.pushCap = -0x5f00;
    ev.biathlon.pushInc = -0x6000;
    player.x.accel = -0x1000;
  }
  else if (terrain == BT_DOWNHILL) {
    ev.biathlon.pushCap = -0xf00;
    ev.biathlon.pushInc = 0x1f00;
  }
  else if (terrain == BT_SHOOTING_RANGE) {
    ev.biathlon.pushCap = 0;
    ev.biathlon.pushInc = 0;
  }
  ev.biathlon.pushPower = 0;
  return;
}


// ===== BiathlonStepFrame @ 000f05d2 (CODE 15:0x5d2) size=590 purge=4 storage=custom callers=[BiathlonLoadSection, BiathlonSkiSection]
// proto: bool BiathlonStepFrame(sdword tick)  ret@Stack[0x8]:1  params@[tick=Stack[0x4]:4]

/* Per-frame update for every section type: when the last flip is done, redraws heart and skier on
   the back page, requests a flip, moves the actor (terrain push switch on uphill), heartbeat timing
   and push power; returns MoveActor result bit 0x20: the skier was clamped at X pmax = 512 (right
   screen edge), so the section moves to the next screen (was misnamed BiathlonShooting)
   Lisa Pascal: callee pops 4 arg bytes, result slot (1 bytes) at A6+12 */

bool BiathlonStepFrame(sdword tick)

{
  undefined4 uVar1;
  int step;
  undefined2 uVar2;
  bool bVar3;
  SpatFrame **ppSVar4;
  SpriteRectRec *rect;
  undefined2 uVar5;
  sword h;
  MoveActorFlags h_00;
  undefined1 uVar6;
  undefined1 uVar7;
  Point mouse;
  GrafPtr savedPort;
  MoveActorFlags local_8 [2];
  bool segAdvanced;
  SpatFrame **frame;
  sdword beatInterval;
  
  bVar3 = false;
  if (flipRequest == '\0') {
    MacTraps::GetPort(&savedPort);
    bVar3 = shownPage == '\0';
    if (bVar3) {
      backPort = &altPort;
      frontPort = &screenPort;
    }
    else {
      backPort = &screenPort;
      frontPort = &altPort;
    }
    MacTraps::SetPort(backPort);
    jt_RestoreSpriteBackgrounds
              (*(SpriteSaveRec **)((long)player.saveUnder + (long)(int)((uint)bVar3 << 2)));
    uVar6 = 1;
    uVar7 = 0x26;
    h = 0x1ea;
    rect = (SpriteRectRec *)
           ((long)&ev.biathlon.heartSave[0].colsMinus1 + (long)(int)((uint)bVar3 * 10));
    frame = jt_CurrentAnimFrame(&ev.biathlon.heartAnim);
    jt_DrawSprite(CONCAT11(uVar6,uVar7),h,rect,*frame,(BitMap *)&backPort->field_0x2);
    if (ev.biathlon.sectionType == BT_SHOOTING_RANGE) {
      MacTraps::GetMouse(&mouse);
      local_8[0] = mouse.h;
      ev.biathlon.crosshair.v = mouse.v + player.y.pos._0_2_;
      ev.biathlon.crosshair.h = mouse.h;
      uVar2 = ev.biathlon.crosshair.v;
    }
    else {
      local_8[0] = player.x.pos._0_2_;
      uVar2 = player.y.pos._0_2_;
    }
    uVar6 = (undefined1)((uint)uVar2 >> 8);
    uVar7 = (undefined1)uVar2;
    uVar1 = *(undefined4 *)((long)player.saveUnder + (long)(int)((uint)bVar3 << 2));
    uVar2 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar5 = (undefined2)uVar1;
    h_00 = local_8[0];
    ppSVar4 = jt_CurrentAnimFrame(&player.anim);
    jt_DrawSpriteSaveUnder
              (CONCAT11(uVar6,uVar7),h_00,(SpriteSaveRec *)CONCAT22(uVar2,uVar5),*ppSVar4,
               (BitMap *)&backPort->field_0x2);
    flipRequest = '\x01';
    local_8[0] = MV_X_ONLY;
    jt_MoveActor(&player,local_8);
    bVar3 = (local_8[0] & MV_X_AT_MAX) != 0;
    if (((ev.biathlon.sectionType != BT_SHOOTING_RANGE) &&
        (segAdvanced = jt_GroundHeightAt(&player), segAdvanced)) &&
       (ev.biathlon.sectionType == BT_UPHILL)) {
      BiathlonSetTerrainPush(BT_UPHILL);
      jt_SetAnimation(&player.anim,1,animSet,spriteSet);
    }
    local_8[0] = MV_Y_ONLY;
    jt_MoveActor(&player,local_8);
    ev.biathlon.pulse32 = ev.biathlon.pulse32 + -1;
    if (ev.biathlon.pulse32 < 0x780) {
      ev.biathlon.pulse32 = 0x780;
    }
    if (ev.biathlon.nextBeatTick <= tick) {
      beatInterval = jt_IDIVMOD(0x1c200,(long)ev.biathlon.pulse32);
      ev.biathlon.nextBeatTick = tick + beatInterval;
      ev.biathlon.heartAnim.cursor = '\0';
      ev.biathlon.heartAnim.nextTick = tick + 0xf;
      if (ev.biathlon.sectionType == BT_SHOOTING_RANGE) {
        jt_PlaySound(1);
        player.y.pos = 0;
      }
    }
    if (ev.biathlon.sectionType != BT_SHOOTING_RANGE) {
      if ((player.anim.flags & 0x80) == 0) {
        step = 1;
      }
      else {
        step = 2;
      }
      if ((((int)(step + (uint)player.anim.cursor) < (*player.anim.aser)->last) &&
          ((*player.anim.aser)->data[(int)(step + (uint)player.anim.cursor)] < 0)) &&
         (ev.biathlon.pushPower = ev.biathlon.pushPower + ev.biathlon.pushInc,
         ev.biathlon.pushCap < ev.biathlon.pushPower)) {
        ev.biathlon.pushPower = ev.biathlon.pushCap;
      }
    }
  }
  return bVar3;
}


// ===== BiathlonResetRunStats @ 000f0820 (CODE 15:0x820) size=32 purge=0 storage=custom callers=[BiathlonLoadSection]
// proto: void BiathlonResetRunStats(void)  ret@<VOID>

/* Start of run: pulse 60 bpm, 20 shots, hits and misses 0
   Lisa Pascal: callee pops 0 arg bytes */

void BiathlonResetRunStats(void)

{
  ev.biathlon.pulse32 = 0x780;
  ev.biathlon.nextBeatTick = 0;
  ev.biathlon.shotsLeft = 0x14;
  ev.biathlon.misses = 0;
  ev.biathlon.hits = 0;
  return;
}


// ===== BiathlonLoadSection @ 000f0840 (CODE 15:0x840) size=466 purge=0 storage=custom callers=[BiathlonMain]
// proto: void BiathlonLoadSection(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BiathlonLoadSection(void)

{
  int page;
  uint target;
  undefined2 uVar1;
  undefined2 uVar2;
  sword h;
  ulong uVar3;
  sword v;
  uchar picName [4];
  uchar auStack_100 [4];
  uchar local_fc [248];
  SpatFrame **endFrame;
  Fixed savedVel;
  uchar *standingByte;
  
  if (ev.biathlon.screenIndex == 0) {
    BiathlonResetRunStats();
  }
  else {
    jt_RestoreSpriteBackgrounds(player.saveUnder[1]);
    jt_RestoreSpriteBackgrounds(player.saveUnder[0]);
  }
  ev.biathlon.sectionType =
       *(BiathlonTerrain *)((long)(*ev.biathlon.sect)->type + (long)(ev.biathlon.screenIndex << 1));
  if (ev.biathlon.sectionType == BT_FLAT) {
    picName[0] = s_Bflat_pic_000f0a30[0];
    picName[1] = s_Bflat_pic_000f0a30[1];
    picName[2] = s_Bflat_pic_000f0a30[2];
    picName[3] = s_Bflat_pic_000f0a30[3];
    auStack_100[0] = s_Bflat_pic_000f0a30[4];
    auStack_100[1] = s_Bflat_pic_000f0a30[5];
    auStack_100[2] = s_Bflat_pic_000f0a30[6];
    auStack_100[3] = s_Bflat_pic_000f0a30[7];
    local_fc[0] = s_Bflat_pic_000f0a30[8];
    local_fc[1] = s_Bflat_pic_000f0a30[9];
  }
  else if (ev.biathlon.sectionType == BT_UPHILL) {
    picName[0] = s_Bup_pic_000f0a28[0];
    picName[1] = s_Bup_pic_000f0a28[1];
    picName[2] = s_Bup_pic_000f0a28[2];
    picName[3] = s_Bup_pic_000f0a28[3];
    auStack_100[0] = s_Bup_pic_000f0a28[4];
    auStack_100[1] = s_Bup_pic_000f0a28[5];
    auStack_100[2] = s_Bup_pic_000f0a28[6];
    auStack_100[3] = s_Bup_pic_000f0a28[7];
  }
  else if (ev.biathlon.sectionType == BT_DOWNHILL) {
    picName[0] = s_Bdown_pic_000f0a1e[0];
    picName[1] = s_Bdown_pic_000f0a1e[1];
    picName[2] = s_Bdown_pic_000f0a1e[2];
    picName[3] = s_Bdown_pic_000f0a1e[3];
    auStack_100[0] = s_Bdown_pic_000f0a1e[4];
    auStack_100[1] = s_Bdown_pic_000f0a1e[5];
    auStack_100[2] = s_Bdown_pic_000f0a1e[6];
    auStack_100[3] = s_Bdown_pic_000f0a1e[7];
    local_fc[0] = s_Bdown_pic_000f0a1e[8];
    local_fc[1] = s_Bdown_pic_000f0a1e[9];
  }
  else if (ev.biathlon.sectionType == BT_SHOOTING_RANGE) {
    picName[0] = s_Bshoot_pic_000f0a12[0];
    picName[1] = s_Bshoot_pic_000f0a12[1];
    picName[2] = s_Bshoot_pic_000f0a12[2];
    picName[3] = s_Bshoot_pic_000f0a12[3];
    auStack_100[0] = s_Bshoot_pic_000f0a12[4];
    auStack_100[1] = s_Bshoot_pic_000f0a12[5];
    auStack_100[2] = s_Bshoot_pic_000f0a12[6];
    auStack_100[3] = s_Bshoot_pic_000f0a12[7];
    local_fc[0] = s_Bshoot_pic_000f0a12[8];
    local_fc[1] = s_Bshoot_pic_000f0a12[9];
    local_fc[2] = s_Bshoot_pic_000f0a12[10];
    local_fc[3] = UCHAR_00h_000f0a1d;
  }
  jt_LoadPicFile((Str255 *)picName);
  if (ev.biathlon.screenIndex == (*ev.biathlon.sect)->last) {
    v = 0xb7;
    h = 0x14d;
    uVar1 = (undefined2)((ulong)player.saveUnder[1] >> 0x10);
    uVar2 = SUB42(player.saveUnder[1],0);
    endFrame = jt_GetSpriteFrame(spriteSet,0x17);
    jt_DrawSpriteSaveUnder
              (v,h,(SpriteSaveRec *)CONCAT22(uVar1,uVar2),*endFrame,(BitMap *)&altPort.field_0x2);
    *(undefined1 *)&player.saveUnder[1]->colsMinus1 = 0xff;
    jt_CopyAltPageToScreen();
  }
  savedVel = player.x.vel;
  if (ev.biathlon.sectionType == BT_UPHILL) {
    jt_InitActor(0x191,400,0);
    BiathlonSetTerrainPush(BT_FLAT);
    player.y.pos._0_2_ = 0xfe;
  }
  else {
    jt_InitActor(ev.biathlon.sectionType + 400,ev.biathlon.sectionType + 400,ev.biathlon.sectionType
                );
    BiathlonSetTerrainPush(ev.biathlon.sectionType);
  }
  jt_SetAnimation(&ev.biathlon.heartAnim,4,animSet,spriteSet);
  for (page = 0; page < 2; page = page + 1) {
    *(undefined2 *)((long)&ev.biathlon.heartSave[0].colsMinus1 + (long)(page * 10)) = 0xffff;
  }
  if (ev.biathlon.screenIndex != 0) {
    player.x.vel = savedVel;
  }
  BiathlonDrawHUD();
  MacTraps::FlushEvents(-1,0);
  jt_ResetMouseStick();
  if (ev.biathlon.sectionType == BT_SHOOTING_RANGE) {
    ev.biathlon.rangeShots = 0;
    for (target = 0; (int)target < 5; target = target + 1) {
      uVar3 = (ulong)(target & 7);
      standingByte = (uchar *)((long)((Point *)(ev.biathlon.heartSave + 6) + 2) +
                              (long)(int)(target >> 3));
      *standingByte = (-2 << uVar3 | 0xfeU >> 8 - uVar3) & *standingByte;
      *standingByte = '\x01' << uVar3 | *standingByte;
    }
    jt_SetCrsrPin(&savedCrsrPin);
    jt_SetMousePos((Point)0x2800f8);
  }
  if (ev.biathlon.screenIndex == 0) {
    uVar3 = MacTraps::TickCount();
    BiathlonStepFrame(uVar3);
    jt_WaitForStart();
  }
  return;
}


// ===== BiathlonSkiStroke @ 000f0a3a (CODE 15:0xa3a) size=212 purge=0 storage=custom callers=[BiathlonSkiSection]
// proto: void BiathlonSkiStroke(void)  ret@<VOID>

/* Per stroke: raises the pulse, advances the stride; on a push frame adds pushPower to velocity,
   sound 5
   Lisa Pascal: callee pops 0 arg bytes */

void BiathlonSkiStroke(void)

{
  char step;
  ASerSeries *series;
  
  ev.biathlon.pulse32 = ev.biathlon.pulse32 + (0x1180U - ev.biathlon.pulse32 >> 5);
  if (ev.biathlon.sectionType != BT_SHOOTING_RANGE) {
    series = *player.anim.aser;
    if ((player.anim.flags & 0x80) == 0) {
      step = '\x01';
    }
    else {
      step = '\x02';
    }
    player.anim.cursor = step + player.anim.cursor;
    if (series->last < (int)(uint)player.anim.cursor) {
      player.anim.cursor = '\0';
    }
    if (series->data[(int)(uint)player.anim.cursor] < 0) {
      player.anim.cursor = player.anim.cursor + '\x01';
      player.x.vel = player.x.vel + (ulong)(uint)ev.biathlon.pushPower;
      jt_PlaySound(SND400_SKI_PUSH);
    }
    if (series->last < (int)(uint)player.anim.cursor) {
      player.anim.cursor = '\0';
    }
    ev.biathlon.pushPower = 0;
  }
  return;
}


// ===== BiathlonSkiSection @ 000f0b0e (CODE 15:0xb0e) size=338 purge=0 storage=custom callers=[BiathlonMain]
// proto: void BiathlonSkiSection(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BiathlonSkiSection(void)

{
  int pulseRedrawCount;
  bool bVar2;
  Boolean BVar3;
  ulong uVar1;
  long playerOff;
  MouseStickDir stick;
  
  pulseRedrawCount = 0;
  do {
    uVar1 = MacTraps::TickCount();
    BVar3 = eventDone;
    bVar2 = jt_GetOSEvent(EVMASK_MOUSE_DOWN,&theEvent);
    if ((bVar2) && (ev.biathlon.sectionType == BT_SHOOTING_RANGE)) {
      BVar3 = BiathlonFireShot();
    }
    bVar2 = true;
    if (BVar3 != '\x01') {
      bVar2 = BiathlonStepFrame(uVar1);
      jt_StepAnimation(&player.anim,uVar1);
      jt_StepAnimation(&ev.biathlon.heartAnim,uVar1);
      if ((0x17c < player.x.pos._0_2_) && (ev.biathlon.screenIndex == (*ev.biathlon.sect)->last)) {
        bVar2 = true;
      }
      if (nextFrameTick <= (long)uVar1) {
        playerOff = (long)((char)curPlayer * 0x24);
        nextFrameTick = nextFrameTick + 6;
        players[0].rec.name[playerOff + -1] = players[0].rec.name[playerOff + -1] + '\x01';
        if ('\t' < (char)players[0].rec.name[playerOff + -1]) {
          players[0].rec.name[playerOff + -1] = '\0';
          players[0].rec.name[playerOff + -2] = players[0].rec.name[playerOff + -2] + '\x01';
          if (';' < (char)players[0].rec.name[playerOff + -2]) {
            players[0].rec.name[playerOff + -2] = players[0].rec.name[playerOff + -2] + 0xc4;
            players[0].rec.name[playerOff + -3] = players[0].rec.name[playerOff + -3] + '\x01';
          }
          if (ev.biathlon.sectionType != BT_SHOOTING_RANGE) {
            BiathlonDrawSpeedBar();
          }
        }
        BiathlonDrawElapsedTime();
        pulseRedrawCount = pulseRedrawCount + 1;
        if (7 < pulseRedrawCount) {
          pulseRedrawCount = 0;
          BiathlonDrawPulse();
        }
      }
    }
    if (ev.biathlon.sectionType == BT_SHOOTING_RANGE) {
      uVar1 = jt__I_MUL4(CONCAT31(CONCAT21(ev.biathlon.pulse32 >> 0xf,
                                           (char)((uint)ev.biathlon.pulse32 >> 8)),
                                  (char)ev.biathlon.pulse32),(long)ev.biathlon.pulse32);
      player.y.vel = (uVar1 >> 7) + (uVar1 >> 8) + (uVar1 >> 9);
    }
    else {
      stick = jt_ReadMouseStick();
      if (stick != STICK_NONE) {
        BiathlonSkiStroke();
      }
    }
  } while ((eventDone == '\0') && (bVar2 == false));
  return;
}


// ===== BiathlonScore @ 000f0c60 (CODE 15:0xc60) size=454 purge=0 storage=custom callers=[BiathlonMain]
// proto: void BiathlonScore(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BiathlonScore(void)

{
  undefined2 unaff_D7w;
  Str255 *pauVar1;
  Rect box;
  undefined4 local_c;
  long playerOff;
  
  flipRequest = '\0';
  jt_ShowMainPage();
  if (eventDone == '\0') {
    MacTraps::SetPort(&screenPort);
    MacTraps::SetRect(&box,0x24,0x32,0xe6,0x96);
    MacTraps::InsetRect(&box,-4,-4);
    MacTraps::FillRect(&box,&qd.white);
    MacTraps::FrameRect(&box);
    MacTraps::InsetRect(&box,2,2);
    MacTraps::PenSize(2,2);
    MacTraps::FrameRect(&box);
    MacTraps::PenSize(1,1);
    local_c = 0;
    MacTraps::MoveTo(0x4b,0x49);
    MacTraps::DrawString((ConstStringPtr)"\x0eBiathlon Score");
    local_c = CONCAT22(local_c._0_2_,unaff_D7w);
    MacTraps::MoveTo(0x2e,0x62);
    MacTraps::DrawString((ConstStringPtr)"\vTotal Time:");
    MacTraps::MoveTo(0xaa,0x62);
    pauVar1 = jt_FormatScore(*(sdword *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -4),
                             ST_BIATHLON);
    MacTraps::DrawString(*pauVar1);
    local_c = CONCAT31(local_c._0_3_,ev.biathlon.misses._1_1_);
    MacTraps::MoveTo(0x2e,0x76);
    pauVar1 = jt_FormatScore(local_c,ST_FINAL_STANDINGS);
    MacTraps::DrawString(*pauVar1);
    MacTraps::DrawString((ConstStringPtr)"\v Missed x 5");
    MacTraps::MoveTo(0xb6,0x76);
    local_c = CONCAT22(local_c._0_2_,ev.biathlon.misses * 0x32);
    pauVar1 = jt_FormatScore(local_c,ST_SKI_JUMP);
    MacTraps::DrawString(*pauVar1);
    MacTraps::MoveTo(0x96,0x7b);
    MacTraps::LineTo(0xdc,0x7b);
    playerOff = (long)((char)curPlayer * 0x24);
    while (0 < ev.biathlon.misses) {
      players[0].rec.name[playerOff + -2] = players[0].rec.name[playerOff + -2] + '\x05';
      ev.biathlon.misses = ev.biathlon.misses + -1;
      if (';' < (char)players[0].rec.name[playerOff + -2]) {
        players[0].rec.name[playerOff + -2] = players[0].rec.name[playerOff + -2] + 0xc4;
        players[0].rec.name[playerOff + -3] = players[0].rec.name[playerOff + -3] + '\x01';
      }
    }
    MacTraps::MoveTo(0x2e,0x8f);
    MacTraps::DrawString((ConstStringPtr)"\x05Total");
    MacTraps::MoveTo(0xaa,0x8f);
    pauVar1 = jt_FormatScore(*(sdword *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -4),
                             ST_BIATHLON);
    MacTraps::DrawString(*pauVar1);
  }
  return;
}


// ===== BiathlonMain @ 000f0e54 (CODE 15:0xe54) size=100 purge=0 storage=custom callers=[RunState]
// proto: void BiathlonMain(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void BiathlonMain(void)

{
  dword now;
  
  eventDone = '\0';
  do {
    jt_BeginTurn();
    ev.biathlon.screenIndex = 0;
    do {
      BiathlonLoadSection();
      now = MacTraps::TickCount();
      nextFrameTick = now + 6;
      BiathlonSkiSection();
      jt_ReleaseLIMT();
      ev.biathlon.screenIndex = ev.biathlon.screenIndex + 1;
      if (eventDone != '\0') break;
    } while (ev.biathlon.screenIndex <= (*ev.biathlon.sect)->last);
    BiathlonScore();
    jt_EndOfTurn();
    if (eventDone != '\0') {
      BiathlonCleanup();
      return;
    }
  } while( true );
}


