// ===== SkiJumpInit @ 00110000 (CODE 17:0x0) size=80 purge=0 storage=custom callers=[SetState]
// proto: void SkiJumpInit(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpInit(void)

{
  int page;
  Ptr buf;
  long lVar1;
  int offset;
  
  jt_SetFillPattern(&qd.white);
  jt_OpenEventOverlay(OVL_SKI_JUMP,true,(Str255 *)"\aSkiJump");
  for (page = 0; page < 2; page = page + 1) {
    offset = page << 2;
    lVar1 = 0x1ffe4a;
    buf = jt_NewPtrGapFirst(10);
    *(Ptr *)(lVar1 + offset) = buf;
  }
  return;
}


// ===== SkiJumpCleanup @ 00110058 (CODE 17:0x58) size=48 purge=0 storage=custom callers=[SkiJumpMain]
// proto: void SkiJumpCleanup(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpCleanup(void)

{
  int page;
  
  jt_CloseEventOverlay(OVL_SKI_JUMP);
  for (page = 0; page < 2; page = page + 1) {
    jt_DisposPtrAnyZone(*(Ptr *)((long)iconObject.saveUnder + (long)(page << 2)));
  }
  return;
}


// ===== SkiJumpDrawFrame @ 00110088 (CODE 17:0x88) size=502 purge=0 storage=custom callers=[SkiJumpMain, SkiJumpPlay]
// proto: bool SkiJumpDrawFrame(void)  ret@Stack[0x4]:1

/* Per frame: draws the jumper on the back page, requests a flip and moves it (X then Y, with the
   LIMT floor lookup in between); returns MoveActor result bit 0x20: the jumper reached X pmax (512
   on the in-run: switch to the flight view; 420 in the flight view: attempt over)
   Lisa Pascal: callee pops 0 arg bytes, result slot (1 bytes) at A6+8 */

bool SkiJumpDrawFrame(void)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  bool bVar4;
  bool inFlight;
  SpatFrame **ppSVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int h;
  sword sVar8;
  GrafPtr savedPort;
  MoveActorFlags moveFlags [3];
  bool reachedScreenEnd;
  SpatFrame **frame;
  dword now;
  undefined1 temp_203f57c7a09d;
  undefined1 temp_203f9c9b7338;
  
  reachedScreenEnd = false;
  do {
  } while (flipRequest != '\0');
  MacTraps::GetPort(&savedPort);
  bVar4 = shownPage == '\0';
  if (bVar4) {
    backPort = &altPort;
    frontPort = &screenPort;
  }
  else {
    backPort = &screenPort;
    frontPort = &altPort;
  }
  MacTraps::SetPort(backPort);
  iVar3 = 0;
  inFlight = ev.skijump.phase == SJP_FLIGHT;
  if (inFlight) {
    iVar3 = 7;
  }
  jt_RestoreSpriteBackgrounds
            (*(SpriteSaveRec **)((long)player.saveUnder + (long)(int)((uint)bVar4 << 2)));
  iVar3 = player.y.pos._0_2_ - iVar3;
  h = player.x.pos._0_2_ + (uint)inFlight;
  uVar1 = *(undefined4 *)((long)player.saveUnder + (long)(int)((uint)bVar4 << 2));
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  uVar7 = (undefined2)uVar1;
  frame = jt_CurrentAnimFrame(&player.anim);
  jt_DrawSpriteSaveUnder
            (iVar3,h,(SpriteSaveRec *)CONCAT22(uVar6,uVar7),*frame,(BitMap *)&backPort->field_0x2);
  if (ev.skijump.screen == '\x01') {
    temp_203f57c7a09d = 1;
    temp_203f9c9b7338 = 0;
    sVar8 = 0x160;
    uVar6 = 0x1f;
    uVar7 = 0xfc6e;
    ppSVar5 = jt_GetSpriteFrame(spriteSet,0x30);
    jt_DrawSpriteSaveUnder
              (CONCAT11(temp_203f57c7a09d,temp_203f9c9b7338),sVar8,
               (SpriteSaveRec *)CONCAT22(uVar6,uVar7),*ppSVar5,(BitMap *)&backPort->field_0x2);
    if (ev.skijump.iconDirty[(int)(uint)bVar4] != '\0') {
      ev.skijump.iconDirty[(int)(uint)bVar4] = '\0';
      jt_FillPatternBlock(*(SpriteRectRec **)
                           ((long)iconObject.saveUnder + (long)(int)((uint)bVar4 << 2)));
      temp_203f57c7a09d = 0;
      temp_203f9c9b7338 = 0x26;
      sVar8 = 0x180;
      uVar1 = *(undefined4 *)((long)iconObject.saveUnder + (long)(int)((uint)bVar4 << 2));
      uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
      uVar7 = (undefined2)uVar1;
      ppSVar5 = jt_CurrentAnimFrame(&iconObject.anim);
      jt_DrawSprite(CONCAT11(temp_203f57c7a09d,temp_203f9c9b7338),sVar8,
                    (SpriteRectRec *)CONCAT22(uVar6,uVar7),*ppSVar5,(BitMap *)&backPort->field_0x2);
    }
    temp_203f57c7a09d = 0;
    temp_203f9c9b7338 = 0x79;
    sVar8 = 0x180;
    uVar6 = 0x1f;
    uVar7 = 0xfc6e;
    ppSVar5 = jt_GetSpriteFrame(spriteSet,(char)ev.skijump.latchedDir + 0x31);
    jt_DrawSprite(CONCAT11(temp_203f57c7a09d,temp_203f9c9b7338),sVar8,
                  (SpriteRectRec *)CONCAT22(uVar6,uVar7),*ppSVar5,(BitMap *)&backPort->field_0x2);
  }
  flipRequest = '\x01';
  MacTraps::SetPort(savedPort);
  cVar2 = -(ev.skijump.phase != SJP_FLIGHT);
  if ((ev.skijump.phase != SJP_FLIGHT) ||
     (now = MacTraps::TickCount(), ev.skijump.flightMoveTick < (long)now || cVar2 != '\0')) {
    moveFlags[0] = MV_X_ONLY;
    jt_MoveActor(&player,moveFlags);
    reachedScreenEnd = (moveFlags[0] & MV_X_AT_MAX) != 0;
    bVar4 = jt_GroundHeightAt(&player);
    if (bVar4) {
      ev.skijump.floorSegChanged = '\x01';
    }
    moveFlags[0] = MV_Y_ONLY;
    jt_MoveActor(&player,moveFlags);
  }
  ev.skijump.onFloor = (moveFlags[0] & MV_Y_AT_MAX) != 0;
  return reachedScreenEnd;
}


// ===== SkiJumpRestoreSprites @ 0011027e (CODE 17:0x27e) size=24 purge=0 storage=custom callers=[SkiJumpFlightView]
// proto: void SkiJumpRestoreSprites(void)  ret@<VOID>

/* Restores the background under both player save-under buffers; first step of SkiJumpFlightView
   before it loads SkiJump2.pic
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpRestoreSprites(void)

{
  jt_RestoreSpriteBackgrounds(player.saveUnder[1]);
  jt_RestoreSpriteBackgrounds(player.saveUnder[0]);
  return;
}


// ===== SkiJumpShowHill @ 00110296 (CODE 17:0x296) size=108 purge=0 storage=custom callers=[SkiJumpMain]
// proto: void SkiJumpShowHill(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpShowHill(void)

{
  int page;
  
  jt_LoadPicFile((Str255 *)"\vSkiJump.pic");
  for (page = 0; page < 2; page = page + 1) {
    **(undefined1 **)((long)iconObject.saveUnder + (long)(page << 2)) = 0xff;
  }
  jt_InitActor(700,700,0);
  ev.skijump.screen = '\0';
  ev.skijump.phase = SJP_IN_RUN;
  ev.skijump.distAccum = 0;
  ev.skijump.flightSpeed._0_1_ = 0x3c;
  ev.skijump.flightSpeed._1_1_ = 0;
  ev.skijump.wobbleDir = WOB_NONE;
  ev.skijump.wobbleAmount = 0;
  ev.skijump.wobblePenalty = 0;
  ev.skijump.style = 0x14;
  ev.skijump.floorSegChanged = '\0';
  return;
}


// ===== SkiJumpFlightView @ 0011030e (CODE 17:0x30e) size=158 purge=0 storage=custom callers=[SkiJumpPlay]
// proto: void SkiJumpFlightView(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpFlightView(void)

{
  int page;
  ulong now;
  
  SkiJumpRestoreSprites();
  jt_LoadPicFile((Str255 *)"\fSkiJump2.pic");
  jt_InitActor(0x2bd,0x2bd,1);
  for (page = 0; page < 2; page = page + 1) {
    **(undefined1 **)((long)iconObject.saveUnder + (long)(page << 2)) = 0xff;
    ev.skijump.iconDirty[page] = '\x01';
  }
  jt_SetAnimation(&iconObject.anim,2,animSet,spriteSet);
  ev.skijump.screen = '\x01';
  ev.skijump.phase = SJP_FLIGHT;
  now = MacTraps::TickCount();
  players[0].tmp.deadlineTick = now + 0xb4;
  ev.skijump.flightMoveTick = now + 0xaa;
  ev.skijump.hudNextTick = 0;
  players[0].tmp.frame = 0;
  ev.skijump.floorSegChanged = '\0';
  ev.skijump.latchedDir = STICK_NONE;
  jt_ResetMouseStick();
  return;
}


// ===== SkiJumpInRun @ 001103ba (CODE 17:0x3ba) size=108 purge=0 storage=custom callers=[SkiJumpStepPhase]
// proto: void SkiJumpInRun(void)  ret@<VOID>

/* Phase 0: button between x 379..425 takes off (phase 2); past 425 it is a missed take-off (phase
   1)
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpInRun(void)

{
  Boolean BVar1;
  char pressed;
  
  if (ev.skijump.floorSegChanged != '\0') {
    jt_StepAnimation(&player.anim,0x7fffffff);
  }
  ev.skijump.floorSegChanged = '\0';
  if (0x17a < player.x.pos._0_2_) {
    if (player.x.pos._0_2_ < 0x1aa) {
      BVar1 = MacTraps::Button();
      pressed = __pascal_result(BVar1);
      if (pressed != '\0') {
        ev.skijump.phase = SJP_TAKE_OFF;
        jt_PlaySound(2);
        player.y.accel = 0x1e00;
        player.y.vel = -0x1c000;
      }
    }
    else {
      ev.skijump.phase = SJP_MISSED_TAKE_OFF;
      player.x.accel = -0x2000;
    }
  }
  return;
}


// ===== SkiJumpTakeOffAir @ 00110426 (CODE 17:0x426) size=34 purge=0 storage=custom callers=[SkiJumpStepPhase]
// proto: void SkiJumpTakeOffAir(void)  ret@<VOID>

/* Phase 2 (after the launch): at the top of the arc (vertical velocity >= 0) switches to the
   airborne animation 1
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpTakeOffAir(void)

{
  if (-1 < player.y.vel._0_2_) {
    jt_SetAnimation(&player.anim,1,animSet,spriteSet);
  }
  return;
}


// ===== SkiJumpMissedTakeOff @ 00110448 (CODE 17:0x448) size=28 purge=0 storage=custom callers=[SkiJumpStepPhase]
// proto: void SkiJumpMissedTakeOff(void)  ret@<VOID>

/* Phase 1: on hitting the floor, ends the attempt with sound 5
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpMissedTakeOff(void)

{
  if (ev.skijump.onFloor != '\0') {
    ev.skijump.attemptDone = '\x01';
    jt_PlaySound(SND700_MISSED_TAKE_OFF);
  }
  return;
}


// ===== SkiJumpLatchStickDir @ 00110464 (CODE 17:0x464) size=92 purge=0 storage=custom callers=[SkiJumpCorrectWobble]
// proto: void SkiJumpLatchStickDir(void)  ret@<VOID>

/* Latches the mouse-stick direction; an opposite flick clears it and re-centres the mouse
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpLatchStickDir(void)

{
  if (ev.skijump.stickDir != STICK_NONE) {
    if (ev.skijump.latchedDir == STICK_NONE) {
      ev.skijump.latchedDir = ev.skijump.stickDir;
    }
    else if (((int)(char)ev.skijump.stickDir - 1U ^ (int)(char)ev.skijump.latchedDir - 1U) == 1) {
      ev.skijump.latchedDir = STICK_NONE;
      jt_ResetMouseStick();
    }
    else {
      ev.skijump.latchedDir = ev.skijump.stickDir;
    }
  }
  return;
}


// ===== SkiJumpCorrectWobble @ 001104c0 (CODE 17:0x4c0) size=134 purge=0 storage=custom callers=[SkiJumpFlight]
// proto: void SkiJumpCorrectWobble(void)  ret@<VOID>

/* Latched direction changes the wobble: -3 opposite, +2 same; clamp 0..120
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpCorrectWobble(void)

{
  char delta;
  uint relDir;
  
  SkiJumpLatchStickDir();
  if ((ev.skijump.wobbleDir != WOB_NONE) && (ev.skijump.latchedDir != STICK_NONE)) {
    relDir = (int)(char)ev.skijump.wobbleDir ^ (int)(char)ev.skijump.latchedDir - 1U;
    if (relDir == 0) {
      delta = '\x02';
    }
    else if (relDir == 1) {
      delta = -3;
    }
    else {
      delta = '\0';
    }
    ev.skijump.wobbleAmount = delta + ev.skijump.wobbleAmount;
    if (ev.skijump.wobbleAmount < 0) {
      ev.skijump.wobbleAmount = 0;
      ev.skijump.wobbleDir = WOB_NONE;
    }
    if (0x7b < ev.skijump.wobbleAmount) {
      ev.skijump.wobbleAmount = 0x78;
    }
  }
  return;
}


// ===== SkiJumpMarkIconsDirty @ 00110546 (CODE 17:0x546) size=20 purge=0 storage=custom callers=[SkiJumpRunOut, SkiJumpUpdatePosture]
// proto: void SkiJumpMarkIconsDirty(void)  ret@<VOID>

/* Marks the posture icon dirty on both pages
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpMarkIconsDirty(void)

{
  ev.skijump.iconDirty[0] = '\x01';
  ev.skijump.iconDirty[1] = '\x01';
  return;
}


// ===== SkiJumpUpdatePosture @ 0011055a (CODE 17:0x55a) size=134 purge=0 storage=custom callers=[SkiJumpFlight]
// proto: void SkiJumpUpdatePosture(void)  ret@<VOID>

/* Posture level 0..4 from the wobble amount; sets jumper and icon frames
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpUpdatePosture(void)

{
  uint oldCursor;
  int dirOffset;
  uint newCursor;
  
  players[0].tmp.frame = 0;
  if (0xe < ev.skijump.wobbleAmount) {
    players[0].tmp.frame = (char)((ev.skijump.wobbleAmount + -0xf) / 0x1c) + 1;
  }
  if (players[0].tmp.frame == 0) {
    newCursor = 0;
  }
  else {
    if (ev.skijump.wobbleDir == WOB_UP) {
      dirOffset = 0;
    }
    else if (ev.skijump.wobbleDir == WOB_DOWN) {
      dirOffset = 8;
    }
    else if (ev.skijump.wobbleDir == WOB_RIGHT) {
      dirOffset = 4;
    }
    else if (ev.skijump.wobbleDir == WOB_LEFT) {
      dirOffset = 0xc;
    }
    else {
      dirOffset = 0;
    }
    newCursor = players[0].tmp.frame + dirOffset;
  }
  oldCursor = (uint)player.anim.cursor;
  iconObject.anim.cursor = (uchar)newCursor;
  player.anim.cursor = iconObject.anim.cursor;
  if (oldCursor != newCursor) {
    SkiJumpMarkIconsDirty();
  }
  return;
}


// ===== SkiJumpUpdateDistance @ 001105e0 (CODE 17:0x5e0) size=322 purge=0 storage=custom callers=[SkiJumpFlight, SkiJumpScore]
// proto: void SkiJumpUpdateDistance(void)  ret@<VOID>

/* Adds speed to distance, applies drag and the wobble style penalty, redraws the HUD every 10 ticks
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpUpdateDistance(void)

{
  int dragAmount;
  int penaltyLevel;
  Rect distRect;
  ulong now;
  
  if ('\x1c' < (char)ev.skijump.flightSpeed._0_1_) {
    ev.skijump.distAccum = ev.skijump.distAccum + ev.skijump.flightSpeed;
    penaltyLevel = players[0].tmp.frame + -1;
    if (penaltyLevel < 0) {
      penaltyLevel = 0;
      if (0 < ev.skijump.wobblePenalty) {
        ev.skijump.style = ev.skijump.style - ev.skijump.wobblePenalty;
        if (ev.skijump.style < 0) {
          ev.skijump.style = 0;
        }
        ev.skijump.wobblePenalty = 0;
        ev.skijump.wobbleDir = WOB_NONE;
        ev.skijump.wobbleAmount = 0;
      }
    }
    else if (ev.skijump.wobblePenalty < penaltyLevel) {
      ev.skijump.wobblePenalty = (sbyte)penaltyLevel;
    }
    dragAmount = 0xe;
    if (0 < players[0].tmp.frame) {
      dragAmount = penaltyLevel * 2 + 0xf;
    }
    ev.skijump.flightSpeed = ev.skijump.flightSpeed - dragAmount;
  }
  now = MacTraps::TickCount();
  if (ev.skijump.hudNextTick < (long)now) {
    now = MacTraps::TickCount();
    ev.skijump.hudNextTick = now + 10;
    *(int *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -2) =
         (int)((ulong)ev.skijump.distAccum >> 8) / 0x1a;
    MacTraps::SetPort(backPort);
    MacTraps::SetRect(&distRect,0x1a8,0x7f,0x1e8,0x88);
    MacTraps::FillRect(&distRect,&qd.black);
    MacTraps::TextMode(0xb);
    jt_DrawScore(*(sdword *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -4),ST_SKI_JUMP,
                 0x1a8,0x88);
    MacTraps::CopyBits((BitMap *)&backPort->field_0x2,(BitMap *)&frontPort->field_0x2,&distRect,
                       &distRect,0,(RgnHandle)0x0);
    MacTraps::TextMode(9);
  }
  return;
}


// ===== SkiJumpApplyWobble @ 00110722 (CODE 17:0x722) size=58 purge=0 storage=custom callers=[SkiJumpFlight]
// proto: void SkiJumpApplyWobble(void)  ret@<VOID>

/* While speed > 44: picks a random wobble direction if none and grows the wobble up to 124
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpApplyWobble(void)

{
  ulong now;
  
  if (',' < (char)ev.skijump.flightSpeed._0_1_) {
    if (ev.skijump.wobbleDir == WOB_NONE) {
      now = MacTraps::TickCount();
      ev.skijump.wobbleDir = (SkiJumpWobbleDir)now & WOB_LEFT;
    }
    if (ev.skijump.wobbleAmount < 0x7c) {
      ev.skijump.wobbleAmount = ev.skijump.wobbleAmount + 1;
    }
  }
  return;
}


// ===== SkiJumpFlight @ 0011075c (CODE 17:0x75c) size=220 purge=0 storage=custom callers=[SkiJumpStepPhase]
// proto: void SkiJumpFlight(void)  ret@<VOID>

/* Phase 3: balance and distance until 3 s or speed <= 40, then landing (phase 4) or crash (phase 6,
   style -18)
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpFlight(void)

{
  ulong now;
  
  now = MacTraps::TickCount();
  if (((long)now < players[0].tmp.deadlineTick) || ('(' < (char)ev.skijump.flightSpeed._0_1_)) {
    SkiJumpCorrectWobble();
    SkiJumpUpdatePosture();
    SkiJumpUpdateDistance();
    SkiJumpApplyWobble();
  }
  else if (player.anim.cursor == '\0') {
    ev.skijump.phase = SJP_LANDED;
    jt_SetAnimation(&player.anim,5,animSet,spriteSet);
    jt_SetAnimation(&iconObject.anim,6,animSet,spriteSet);
    jt_PlaySound(SND700_LANDING);
    player.x.accel = 0x2000;
    player.x.vmax = 0x20000;
  }
  else {
    ev.skijump.phase = SJP_CRASHED;
    jt_SetAnimation(&player.anim,3,animSet,spriteSet);
    jt_SetAnimation(&iconObject.anim,4,animSet,spriteSet);
    jt_PlaySound(SND700_CRASH);
    ev.skijump.style = ev.skijump.style + -0x12;
    if (ev.skijump.style < 0) {
      ev.skijump.style = 0;
    }
    player.x.accel = -0x280;
  }
  return;
}


// ===== SkiJumpRunOut @ 00110838 (CODE 17:0x838) size=110 purge=0 storage=custom callers=[SkiJumpStepPhase]
// proto: void SkiJumpRunOut(void)  ret@<VOID>

/* Phases 4/6: landing animation; a crash ends the attempt when x velocity reaches 0
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpRunOut(void)

{
  ulong ticks;
  uchar oldIconCursor;
  
  ticks = MacTraps::TickCount();
  jt_StepAnimation(&player.anim,ticks);
  oldIconCursor = iconObject.anim.cursor;
  if (ev.skijump.floorSegChanged != '\0') {
    player.anim.cursor = (uchar)(*player.anim.aser)->last;
  }
  jt_StepAnimation(&iconObject.anim,ticks);
  if (iconObject.anim.cursor != oldIconCursor) {
    SkiJumpMarkIconsDirty();
  }
  if ((ev.skijump.phase == SJP_CRASHED) && (player.x.vel == 0)) {
    ev.skijump.attemptDone = '\x01';
  }
  return;
}


// ===== SkiJumpStepPhase @ 001108a6 (CODE 17:0x8a6) size=70 purge=0 storage=custom callers=[SkiJumpPlay]
// proto: void SkiJumpStepPhase(void)  ret@<VOID>

/* Per frame: reads the mouse stick and dispatches to the phase handler
   Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpStepPhase(void)

{
  MouseStickDir MStack_6;
  
  MStack_6 = jt_ReadMouseStick();
                    /* stickDir := ReadMouseStick(). The JSR A5@(754) at 0x1108ac carries a
                       CALL_OVERRIDE_UNCONDITIONAL reference to jt_ReadMouseStick: without it Ghidra
                       12.3 drops the stack-slot result of this indirect call and shows "stickDir =
                       0" (minimal case in extracted/ghidra/repro). */
  ev.skijump.stickDir = MStack_6;
  switch(ev.skijump.phase) {
  case SJP_IN_RUN:
    SkiJumpInRun();
    break;
  case SJP_MISSED_TAKE_OFF:
    SkiJumpMissedTakeOff();
    break;
  case SJP_TAKE_OFF:
    SkiJumpTakeOffAir();
    break;
  case SJP_FLIGHT:
    SkiJumpFlight();
    break;
  case SJP_LANDED:
  case SJP_CRASHED:
    SkiJumpRunOut();
  }
  return;
}


// ===== SkiJumpPlay @ 001108fa (CODE 17:0x8fa) size=60 purge=0 storage=custom callers=[SkiJumpMain]
// proto: void SkiJumpPlay(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpPlay(void)

{
  bool reachedEdge;
  
  jt_PlaySound(1);
  do {
    ev.skijump.attemptDone = eventDone;
    SkiJumpStepPhase();
    reachedEdge = SkiJumpDrawFrame();
    if (reachedEdge) {
      if (ev.skijump.screen == '\0') {
        SkiJumpFlightView();
      }
      else {
        ev.skijump.attemptDone = '\x01';
      }
    }
  } while (ev.skijump.attemptDone == '\0');
  return;
}


// ===== SkiJumpScore @ 00110936 (CODE 17:0x936) size=420 purge=0 storage=custom callers=[SkiJumpMain]
// proto: void SkiJumpScore(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpScore(void)

{
  int distMeters;
  Str255 *pauVar1;
  Rect box;
  undefined4 local_c;
  
  if ((eventDone == '\0') && (ev.skijump.phase != SJP_MISSED_TAKE_OFF)) {
    ev.skijump.hudNextTick = 0;
    SkiJumpUpdateDistance();
    flipRequest = '\0';
    jt_ShowMainPage();
    MacTraps::SetPort(&screenPort);
    MacTraps::SetRect(&box,0x24,0x32,0xe6,0xaf);
    MacTraps::InsetRect(&box,-4,-4);
    MacTraps::FillRect(&box,&qd.white);
    MacTraps::FrameRect(&box);
    MacTraps::InsetRect(&box,2,2);
    MacTraps::PenSize(2,2);
    MacTraps::FrameRect(&box);
    MacTraps::PenSize(1,1);
    local_c = 0;
    distMeters = (int)((ulong)ev.skijump.distAccum >> 8) / 0x1a;
    if (distMeters < 0x268) {
      jt_PlaySound(SND700_RESULT);
    }
    else {
      jt_PlaySound(SND700_RESULT_LONG_JUMP);
    }
    MacTraps::MoveTo(0x4b,0x49);
    MacTraps::DrawString((ConstStringPtr)"\x0eSki Jump Score");
    local_c._2_2_ = distMeters;
    MacTraps::MoveTo(0x2e,0x62);
    MacTraps::DrawString((ConstStringPtr)"\vDistance - ");
    pauVar1 = jt_FormatScore(CONCAT22(local_c._0_2_,local_c._2_2_),ST_SKI_JUMP);
    MacTraps::DrawString(*pauVar1);
    MacTraps::DrawString((ConstStringPtr)"\a meters");
    local_c._2_2_ = distMeters * 3;
    MacTraps::MoveTo(0x2e,0x76);
    pauVar1 = jt_FormatScore(CONCAT22(local_c._0_2_,local_c._2_2_),ST_SKI_JUMP);
    MacTraps::DrawString(*pauVar1);
    MacTraps::DrawString((ConstStringPtr)"\x10 Distance Points");
    MacTraps::MoveTo(0x32,0x8a);
    local_c._2_2_ = ev.skijump.style * 10;
    pauVar1 = jt_FormatScore(CONCAT22(local_c._0_2_,local_c._2_2_),ST_SKI_JUMP);
    MacTraps::DrawString(*pauVar1);
    MacTraps::DrawString((ConstStringPtr)"\r Style Points");
    MacTraps::MoveTo(0x2e,0x9e);
    local_c._2_2_ = local_c._2_2_ + distMeters * 3;
    pauVar1 = jt_FormatScore(CONCAT22(local_c._0_2_,local_c._2_2_),ST_SKI_JUMP);
    MacTraps::DrawString(*pauVar1);
    MacTraps::DrawString((ConstStringPtr)"\r Total Points");
    *(undefined4 *)(players[0].rec.name + (long)((char)curPlayer * 0x24) + -4) = local_c;
  }
  return;
}


// ===== SkiJumpMain @ 00110b2c (CODE 17:0xb2c) size=70 purge=0 storage=custom callers=[RunState]
// proto: void SkiJumpMain(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void SkiJumpMain(void)

{
  bool done;
  
  eventDone = '\0';
  do {
    jt_BeginTurn();
    SkiJumpShowHill();
    MacTraps::FlushEvents(-1,0);
    done = SkiJumpDrawFrame();
    eventDone = done;
    jt_WaitForStart();
    SkiJumpPlay();
    SkiJumpScore();
    jt_EndOfTurn();
    jt_CopyAltPageToScreen();
  } while (eventDone == '\0');
  SkiJumpCleanup();
  return;
}


