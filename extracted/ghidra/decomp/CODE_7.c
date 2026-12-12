// ===== SkateResolveMoveOffset @ 00070000 (CODE 7:0x0) size=30 purge=8 storage=custom callers=[SkateApplyTransition, SkateEnterMove]
// proto: void SkateResolveMoveOffset(sword * offsetPtr, void * dest)  ret@<VOID>  params@[offsetPtr=Stack[0x8]:4, dest=Stack[0x4]:4]

/* Turns a 16-bit move-graph offset into a pointer (skateMoveGraph + offset) and stores it at dest;
   used for every record, frame-list and transition link (original MacsBug name UNOFFS)
   Lisa Pascal: callee pops 8 arg bytes */

void SkateResolveMoveOffset(sword *offsetPtr,void *dest)

{
  *(byte **)dest = skateMoveGraph + *offsetPtr;
  return;
}


// ===== SkateInit @ 0007059e (CODE 7:0x59e) size=142 purge=0 storage=custom callers=[SetState]
// proto: void SkateInit(void)  ret@<VOID>

/* Event Enter for Figure/Free Skating: opens the overlay, loads SndT 601 for Free Skating, loads
   Skate.pic, StuffHexes the jump landing thresholds and preloads VEIN 600-612 (original MacsBug
   name ISKATE)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateInit(void)

{
  int veinIdx;
  
  jt_OpenEventOverlay(OVL_SKATE,false,(Str255 *)"\x05Skate");
  if (gameState == ST_FREE_SKATING) {
    MacTraps::ReleaseResource((Handle)sndTable);
    sndTable = (SndTBank **)MacTraps::GetResource(ResType_00070656,0x259);
    jt_SetSoundTable(sndTable);
  }
  jt_LoadPicFile((Str255 *)"\tSkate.pic");
  jt_SetFillPattern(&qd.white);
  MacTraps::StuffHex((Ptr)ev.skating.landThreshold,(ConstStringPtr)"\x100000005C7A507400");
  for (veinIdx = 0; veinIdx < 5; veinIdx = veinIdx + 1) {
    MacTraps::GetResource(ResType_00070636,veinIdx * 3 + 600);
  }
  ev.skating.lastSprite[0] = -1;
  ev.skating.lastSprite[1] = -1;
  return;
}


// ===== SkateDrawClock @ 00070660 (CODE 7:0x660) size=104 purge=0 storage=custom callers=[SkateSetupRun, SkateUpdateClock]
// proto: void SkateDrawClock(void)  ret@<VOID>

/* Redraws the countdown clock box (min:sec.tenths) on the back page and copies it to the front page
   (original MacsBug name SHOWTIME)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateDrawClock(void)

{
  Rect clockRect;
  
  MacTraps::SetPort(backPort);
  MacTraps::SetRect(&clockRect,0x15e,0x12d,0x19e,0x136);
  MacTraps::FillRect(&clockRect,&qd.white);
  jt_DrawScore((sdword)ev.skating.clock,ST_BIATHLON,350,310);
  MacTraps::CopyBits((BitMap *)&backPort->field_0x2,(BitMap *)&frontPort->field_0x2,&clockRect,
                     &clockRect,0,(RgnHandle)0x0);
  return;
}


// ===== SkateSetupRun @ 000706d2 (CODE 7:0x6d2) size=226 purge=0 storage=custom callers=[SkateMain]
// proto: void SkateSetupRun(void)  ret@<VOID>

/* Per-performance setup: restores the save-under areas, clears the element list and counters,
   enters the standing record, sets the clock to 1:00.0 (Figure) or 2:00.0 (Free), draws the first
   frame, waits for start (original MacsBug name PREACTION)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateSetupRun(void)

{
  int elemIdx;
  ulong now;
  
  if (ev.skating.lastSprite[0] != -1) {
    jt_FillPatternBlock((SpriteRectRec *)player.saveUnder[0]);
    jt_FillPatternBlock((SpriteRectRec *)player.saveUnder[1]);
  }
  jt_CopyAltPageToScreen();
  for (elemIdx = 0; elemIdx < 0x28; elemIdx = elemIdx + 1) {
    ev.skating.elements[elemIdx] = SKC_NONE;
  }
  ev.skating.lastSprite[0] = -1;
  ev.skating.lastSprite[1] = -1;
  jt_GetVEIN(&player,600);
  players[0].tmp.frame = 0;
  ev.skating.scrollSpeed = 0;
  ev.skating.curCategory = SKC_NONE;
  ev.skating.elemCount = '\0';
  ev.skating.falls = '\0';
  ev.skating.stumbles = '\0';
  ev.skating.keyCur = ~SKD_END_OF_LIST;
  ev.skating.keyPrev = ~SKD_END_OF_LIST;
  now = MacTraps::TickCount();
  nextFrameTick = now + 0x14;
  ev.skating.curMove = (SkateMove *)skateMoveGraph;
  SkateEnterMove();
  ev.skating.clock[2] = '\0';
  ev.skating.clock[3] = '\0';
  if (gameState == ST_FREE_SKATING) {
    ev.skating.clock[1] = '\x02';
  }
  else {
    ev.skating.clock[1] = '\x01';
  }
  ev.skating.timeUp = '\0';
  SkateDrawClock();
  SkateDrawFrame();
  jt_WaitForStart();
  jt_PlaySound(SND600_ROUTINE_MUSIC);
  ev.skating.lastMotionTick = MacTraps::TickCount();
  ev.skating.nextClockTick = ev.skating.lastMotionTick + 6;
  return;
}


// ===== SkateCleanup @ 000707be (CODE 7:0x7be) size=70 purge=0 storage=custom callers=[SkateMain]
// proto: void SkateCleanup(void)  ret@<VOID>

/* Event exit: closes the overlay, unloads the judges segment and releases VEIN 600-612 (original
   MacsBug name FINSKATE)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateCleanup(void)

{
  int veinIdx;
  Handle res;
  
  jt_CloseEventOverlay(OVL_BIATHLON);
  MacTraps::UnloadSeg(jt_ShowJudgesScores);
  for (veinIdx = 0; veinIdx < 5; veinIdx = veinIdx + 1) {
    res = MacTraps::GetResource(ResType_0007080e,veinIdx * 3 + 600);
    MacTraps::ReleaseResource(res);
  }
  return;
}


// ===== SkateDrawFrame @ 00070812 (CODE 7:0x812) size=668 purge=0 storage=custom callers=[SkatePlayRun, SkateSetupRun]
// proto: void SkateDrawFrame(void)  ret@<VOID>

/* Per-frame display: ramps the rink scroll speed and CopyBits-shifts the background strips, draws
   the skater sprite (plus jump shadow) on the back page, requests a page flip and steps the VEIN
   jump-arc motion while counting air ticks (original MacsBug name SHOWMAN)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateDrawFrame(void)

{
  sbyte sprite;
  bool pageIdx;
  bool local_ZF_402;
  SpatFrame **ppSVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  sword h;
  undefined4 uVar4;
  int v;
  Rect srcRectA;
  Rect dstRectA;
  Rect srcRectB;
  Rect dstRectB;
  char airborne;
  MoveActorFlags moveFlags;
  GrafPtr savedPort;
  short screenLeft;
  SpatFrame **frame;
  dword now;
  byte slowing;
  
  slowing = 0;
  if (ev.skating.targetSpeed == 0) {
    if (0 < ev.skating.scrollSpeed) {
      ev.skating.scrollSpeed = (byte)ev.skating.scrollSpeed >> 1;
      slowing = 1;
    }
  }
  else {
    if (ev.skating.scrollSpeed < ev.skating.targetSpeed) {
      ev.skating.scrollSpeed = ev.skating.scrollSpeed * '\x02';
    }
    if (ev.skating.targetSpeed < ev.skating.scrollSpeed) {
      ev.skating.scrollSpeed = ev.skating.targetSpeed;
    }
    if (ev.skating.scrollSpeed == 0) {
      ev.skating.scrollSpeed = 1;
    }
  }
  if ((0 < ev.skating.scrollSpeed) || ((bool)(slowing | 0 < ev.skating.scrollSpeed))) {
    srcRectA.left = qd.screenBits.bounds.left;
    srcRectA.right = qd.screenBits.bounds.right;
    srcRectA.bottom = 0x29;
    dstRectA.top = 0;
    dstRectA.left = srcRectA.left;
    srcRectB.top = 0;
    srcRectB.left = srcRectA.left;
    dstRectB.bottom = 0x29;
    dstRectB.right = srcRectA.right;
    srcRectA.left = qd.screenBits.bounds.left;
    screenLeft = srcRectA.left;
    srcRectA.top = 0;
    srcRectA.left = srcRectA.left + ev.skating.scrollSpeed;
    dstRectA.bottom = 0x29;
    dstRectA.right = srcRectA.right - ev.skating.scrollSpeed;
    srcRectB.bottom = 0x29;
    srcRectB.right = screenLeft + ev.skating.scrollSpeed;
    dstRectB.top = 0;
    dstRectB.left = srcRectA.right - ev.skating.scrollSpeed;
  }
  sprite = (&(ev.skating.frameList)->sprite)[(int)players[0].tmp.frame << 1];
  do {
  } while (flipRequest != '\0');
  now = MacTraps::TickCount();
  MacTraps::GetPort(&savedPort);
  pageIdx = shownPage == '\0';
  if (pageIdx) {
    backPort = &altPort;
    frontPort = &screenPort;
  }
  else {
    backPort = &screenPort;
    frontPort = &altPort;
  }
  MacTraps::SetPort(backPort);
  if ((0 < ev.skating.scrollSpeed) || ((bool)(slowing | 0 < ev.skating.scrollSpeed))) {
    MacTraps::CopyBits((BitMap *)&frontPort->field_0x2,(BitMap *)&backPort->field_0x2,&srcRectA,
                       &dstRectA,0,(RgnHandle)0x0);
    MacTraps::CopyBits((BitMap *)&frontPort->field_0x2,(BitMap *)&backPort->field_0x2,&srcRectB,
                       &dstRectB,0,(RgnHandle)0x0);
  }
  if (sprite != ev.skating.lastSprite[(int)(uint)pageIdx]) {
    local_ZF_402 = player.y.accel != 0;
    if (local_ZF_402) {
      uVar4 = 0xff00c8;
      uVar2 = 0x1f;
      uVar3 = 0xfcb2;
      frame = jt_GetSpriteFrame(spriteSet,0x3c);
      jt_DrawSprite((sword)uVar4,(sword)((ulong)uVar4 >> 0x10),
                    (SpriteRectRec *)CONCAT22(uVar2,uVar3),*frame,(BitMap *)&backPort->field_0x2);
    }
    jt_FillPatternBlock(*(SpriteRectRec **)
                         ((long)player.saveUnder + (long)(int)((uint)pageIdx << 2)));
    v = player.y.pos._0_2_ + 200;
    h = 0xff;
    uVar4 = *(undefined4 *)((long)player.saveUnder + (long)(int)((uint)pageIdx << 2));
    uVar2 = (undefined2)((ulong)uVar4 >> 0x10);
    uVar3 = (undefined2)uVar4;
    ppSVar1 = jt_GetSpriteFrame(spriteSet,(int)sprite);
    jt_DrawSprite(v,h,(SpriteRectRec *)CONCAT22(uVar2,uVar3),*ppSVar1,(BitMap *)&backPort->field_0x2
                 );
    if (local_ZF_402) {
      sprite = -1;
    }
    ev.skating.lastSprite[(int)(uint)pageIdx] = sprite;
  }
  flipRequest = '\x01';
  MacTraps::SetPort(savedPort);
  if (player.y.accel != 0) {
    do {
      if ((long)now <= ev.skating.lastMotionTick) {
        ev.skating.lastMotionTick = now;
        return;
      }
      moveFlags = MV_Y_ONLY;
      jt_MoveActor(&player,&moveFlags);
      ev.skating.lastMotionTick = ev.skating.lastMotionTick + 1;
      ev.skating.airTicks = ev.skating.airTicks + '\x01';
    } while ((moveFlags & MV_Y_AT_MAX) != MV_Y_AT_MAX);
    jt_GetVEIN(&player,600);
  }
  ev.skating.lastMotionTick = now;
  return;
}


// ===== SkateChooseJumpLanding @ 00070ab8 (CODE 7:0xab8) size=138 purge=0 storage=custom callers=[SkateAdvanceFrame]
// proto: void SkateChooseJumpLanding(void)  ret@<VOID>

/* When a jump's air frames end, selects the landing record from the land-key press time: no press =
   fall, before the category threshold = stumble, otherwise clean landing (original MacsBug name
   CALCJEND)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateChooseJumpLanding(void)

{
  players[0].tmp.frame = 0;
  if (ev.skating.landPressTime == '\0') {
    ev.skating.curMove = (SkateMove *)(skateMoveGraph + 0x500);
  }
  else if (ev.skating.landPressTime < ev.skating.landThreshold[(int)(char)ev.skating.curCategory]) {
    if ((ev.skating.curCategory & SKC_SPIN_UP) == SKC_NONE) {
      ev.skating.curMove = (SkateMove *)(skateMoveGraph + 0x562);
    }
    else {
      ev.skating.curMove = (SkateMove *)(skateMoveGraph + 0x512);
    }
  }
  else if ((ev.skating.curCategory & SKC_SPIN_UP) == SKC_NONE) {
    ev.skating.curMove = (SkateMove *)(skateMoveGraph + 0x554);
  }
  else {
    ev.skating.curMove = (SkateMove *)(skateMoveGraph + 0x526);
  }
  return;
}


// ===== SkateLatchLandPress @ 00070b4c (CODE 7:0xb4c) size=74 purge=0 storage=custom callers=[SkateHandleInput]
// proto: void SkateLatchLandPress(void)  ret@<VOID>

/* While airborne, stores the air-tick count of the first new key press as the landing press time
   (original MacsBug name PROCJUMP)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateLatchLandPress(void)

{
  byte prevReleased;
  
  if (ev.skating.revCount != 0) {
    if (((ev.skating.landPressTime == '\0') &&
        (prevReleased = -((ev.skating.keyPrev & SKD_PRESSED) == ~SKD_END_OF_LIST), prevReleased != 0
        )) && ((-((ev.skating.keyCur & SKD_PRESSED) != ~SKD_END_OF_LIST) & prevReleased) != 0)) {
      ev.skating.landPressTime = ev.skating.airTicks;
    }
  }
  ev.skating.keyPrev = ev.skating.keyCur;
  return;
}


// ===== SkateApplyTransition @ 00070ba0 (CODE 7:0xba0) size=162 purge=2 storage=custom callers=[SkateAdvanceFrame, SkateHandleInput]
// proto: void SkateApplyTransition(sword keyState)  ret@<VOID>  params@[keyState=Stack[0x4]:2]

/* Looks up an input direction in the current move's transition list (matching the frame window) and
   switches to the target record at once or queues it for a later frame (original MacsBug name
   CHECKJ0)
   Lisa Pascal: callee pops 2 arg bytes */

void SkateApplyTransition(sword keyState)

{
  byte pastMinFrame;
  undefined4 trans;
  
  while( true ) {
    trans = ev._8_4_;
    if ((ev.skating.transPtr)->dir == SKD_END_OF_LIST) {
      return;
    }
    if ((((int)(char)(ev.skating.transPtr)->dir == (keyState & 0xfU)) &&
        (pastMinFrame = -((ev.skating.transPtr)->minFrame <= players[0].tmp.frame),
        pastMinFrame != 0)) &&
       ((-(players[0].tmp.frame < (ev.skating.transPtr)->maxFrame) & pastMinFrame) != 0)) break;
    ev.skating.transPtr = ev.skating.transPtr + 1;
  }
  if ((ev.skating.transPtr)->queueFrame == -1) {
    SkateResolveMoveOffset(&(ev.skating.transPtr)->target,&ev.skating.curMove);
    players[0].tmp.frame = ((SkateTransition *)trans)->startFrame;
    SkateEnterMove();
    return;
  }
  SkateResolveMoveOffset(&(ev.skating.transPtr)->target,&ev.skating.nextMove);
  ev.skating.nextStartFrame = ((SkateTransition *)trans)->startFrame;
  ev.skating.queueFrame = ((SkateTransition *)trans)->queueFrame;
  return;
}


// ===== SkateReadKeys @ 00070c4c (CODE 7:0xc4c) size=256 purge=0 storage=custom callers=[SkateHandleInput]
// proto: void SkateReadKeys(void)  ret@<VOID>

/* Polls GetNextEvent for keys: Cmd-. aborts, keyUp clears the pressed bit, keyDown maps QWEASDZXC
   to a 4-bit joystick direction ORed with 0x10 (original MacsBug name GETJOY)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateReadKeys(void)

{
  uint keyChar;
  byte unaff_D7b;
  Boolean local_12;
  char gotEvent;
  
  local_12 = MacTraps::GetNextEvent(0x1e,&theEvent);
  gotEvent = __pascal_result(local_12);
  if (gotEvent != '\x01') {
    return;
  }
  keyChar = (uint)theEvent.message & 0xff;
  if (((theEvent.modifiers & 0x100U) != 0) && (keyChar == 0x2e)) {
    eventDone = '\x01';
  }
  if (eventDone != '\0') {
    return;
  }
  if (theEvent.what != 3) {
    if (theEvent.what == 4) {
      ev.skating.keyCur = ev.skating.keyCur & SKD_TIME_UP;
      return;
    }
    return;
  }
  if (keyChar == 0x41) {
LAB_00070d20:
    unaff_D7b = 4;
  }
  else {
    if (keyChar == 0x43) {
LAB_00070d34:
      unaff_D7b = 10;
      goto LAB_00070d36;
    }
    if (keyChar == 0x44) {
LAB_00070d28:
      unaff_D7b = 8;
      goto LAB_00070d36;
    }
    if (keyChar == 0x45) {
LAB_00070d1c:
      unaff_D7b = 9;
      goto LAB_00070d36;
    }
    if (keyChar == 0x51) {
LAB_00070d14:
      unaff_D7b = 5;
      goto LAB_00070d36;
    }
    if (keyChar == 0x53) {
LAB_00070d24:
      unaff_D7b = 4;
      goto LAB_00070d36;
    }
    if (keyChar == 0x57) {
LAB_00070d18:
      unaff_D7b = 1;
      goto LAB_00070d36;
    }
    if (keyChar == 0x58) {
LAB_00070d30:
      unaff_D7b = 2;
      goto LAB_00070d36;
    }
    if (keyChar != 0x5a) {
      if (keyChar == 0x61) goto LAB_00070d20;
      if (keyChar == 99) goto LAB_00070d34;
      if (keyChar == 100) goto LAB_00070d28;
      if (keyChar == 0x65) goto LAB_00070d1c;
      if (keyChar == 0x71) goto LAB_00070d14;
      if (keyChar == 0x73) goto LAB_00070d24;
      if (keyChar == 0x77) goto LAB_00070d18;
      if (keyChar == 0x78) goto LAB_00070d30;
      if (keyChar != 0x7a) goto LAB_00070d36;
    }
    unaff_D7b = 6;
  }
LAB_00070d36:
  ev._90_1_ = unaff_D7b | 0x10;
  return;
}


// ===== SkateHandleInput @ 00070d56 (CODE 7:0xd56) size=112 purge=0 storage=custom callers=[SkatePlayRun]
// proto: void SkateHandleInput(void)  ret@<VOID>

/* Per-frame input dispatch: reads keys, sends new presses to the transition lookup, sends presses
   during jumps (categories 3-6) to the land-press latch, and feeds pseudo-input 15 after time is up
   (original MacsBug name CHECKJOY)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateHandleInput(void)

{
  SkateReadKeys();
  if (((char)ev.skating.curCategory < '\x03') ||
     ((byte)(-((char)ev.skating.curCategory < '\a') & -('\x02' < (char)ev.skating.curCategory)) == 0
     )) {
    if (ev.skating.timeUp == '\0') {
      if (((ev.skating.keyPrev & SKD_PRESSED) == ~SKD_END_OF_LIST) &&
         ((ev.skating.keyCur & SKD_PRESSED) != ~SKD_END_OF_LIST)) {
        SkateApplyTransition((int)(char)ev.skating.keyCur);
      }
      ev.skating.keyPrev = ev.skating.keyCur;
    }
    else {
      SkateApplyTransition(0xf);
    }
  }
  else {
    SkateLatchLandPress();
  }
  return;
}


// ===== SkateEnterMove @ 00070dd0 (CODE 7:0xdd0) size=408 purge=0 storage=custom callers=[SkateAdvanceFrame, SkateApplyTransition, SkateSetupRun]
// proto: void SkateEnterMove(void)  ret@<VOID>

/* Enters a move-graph record: starts its VEIN arc, sets the target speed, element category and
   penalty counters, runs its action (spin count, element complete/cancel, combination, final pose)
   and loads the frame list, transitions and queued next record (original MacsBug name SETPTRS)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateEnterMove(void)

{
  undefined4 offsetPtr;
  ulong now;
  
LAB_00070dd8:
  offsetPtr = ev._16_4_;
  if ((player.y.accel == 0) && ((ev.skating.curMove)->vein != '\0')) {
    jt_GetVEIN(&player,(char)(ev.skating.curMove)->vein + 600);
  }
  ev.skating.targetSpeed = ((SkateMove *)offsetPtr)->targetSpeed;
  if (((SkateMove *)offsetPtr)->category != SKC_NONE) {
    ev.skating.curCategory = ((SkateMove *)offsetPtr)->category;
    ev.skating.elemCount = ev.skating.elemCount + '\x01';
  }
  if (((SkateMove *)offsetPtr)->penalty != SKP_NONE) {
    if (((SkateMove *)offsetPtr)->penalty == SKP_FALL) {
      ev.skating.falls = ev.skating.falls + '\x01';
    }
    else {
      ev.skating.stumbles = ev.skating.stumbles + '\x01';
    }
  }
  switch(((SkateMove *)offsetPtr)->action) {
  case SKA_RESET_COUNTERS:
    ev.skating.revCount = 0;
    ev.skating.airTicks = '\0';
    ev.skating.landPressTime = '\0';
    goto LAB_00070f34;
  case SKA_COUNT_REV:
    ev.skating.revCount = ev.skating.revCount + 1;
    goto LAB_00070f34;
  case SKA_ELEMENT_DONE:
    break;
  case SKA_ELEMENT_CANCEL:
    if (ev.skating.curCategory != SKC_NONE) {
      ev.skating.elemCount = ev.skating.elemCount + 0xff;
      ev.skating.curCategory = SKC_NONE;
    }
    goto LAB_00070f34;
  case SKA_SPIN_COMBO:
    ev.skating.curCategory = SKC_SPIN_COMBO;
    ev.skating.revCount = 1;
    goto LAB_00070f34;
  case SKA_FINAL_POSE:
    now = MacTraps::TickCount();
    players[0].tmp.deadlineTick = now + 0x1e;
  default:
    goto LAB_00070f34;
  }
  ev.skating.elements[(char)ev.skating.elemCount + -1] = ev.skating.curCategory;
  if ((((ev.skating.curCategory != SKC_SPIN_UP) && (ev.skating.curCategory != SKC_SPIN_DOWN)) &&
      (ev.skating.curCategory != SKC_SPIN_COMBO)) || (ev.skating.revCount == 7)) {
    ev.skating.curCategory = SKC_NONE;
LAB_00070f34:
    SkateResolveMoveOffset((sword *)offsetPtr,&ev.skating.frameList);
    SkateResolveMoveOffset(&((SkateMove *)offsetPtr)->transListOff,&ev.skating.transPtr);
    SkateResolveMoveOffset(&((SkateMove *)offsetPtr)->nextMoveOff,&ev.skating.nextMove);
    ev.skating.reqRevs = ((SkateMove *)offsetPtr)->reqRevs;
    ev.skating.nextStartFrame = ((SkateMove *)offsetPtr)->nextStartFrame;
    ev.skating.queueFrame = -1;
    return;
  }
  if ((ev.skating.curCategory & SKC_SPIN_UP) == SKC_NONE) {
    ev.skating.curMove = (SkateMove *)(skateMoveGraph + 0x3c6);
  }
  else {
    ev.skating.curMove = (SkateMove *)(skateMoveGraph + 0x48a);
  }
  ev.skating.curCategory = SKC_NONE;
  goto LAB_00070dd8;
}


// ===== SkateAdvanceFrame @ 00070f7e (CODE 7:0xf7e) size=220 purge=0 storage=custom callers=[SkatePlayRun]
// proto: void SkateAdvanceFrame(void)  ret@<VOID>

/* Frame sequencer: when the frame duration expires it advances the sprite frame and, at the end of
   the list or queue frame, forces a spin exit or enters the queued or next record (choosing the
   jump landing if needed) (original MacsBug name SEQUENCE)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateAdvanceFrame(void)

{
  undefined1 uVar1;
  sbyte newFrame;
  ulong now;
  
  now = MacTraps::TickCount();
  if (nextFrameTick <= (long)now) {
    newFrame = players[0].tmp.frame + 1;
    uVar1 = players[0]._35_1_;
    while ((players[0].tmp.frame = newFrame, ev.skating.queueFrame == uVar1 ||
           ((&(ev.skating.frameList)->sprite)[(int)players[0].tmp.frame << 1] == -1))) {
      if (ev.skating.revCount == ev.skating.reqRevs) {
        if (((ev.skating.curCategory == SKC_SPIN_UP) || (ev.skating.curCategory == SKC_SPIN_DOWN))
           || (ev.skating.curCategory == SKC_SPIN_COMBO)) {
          players[0].tmp.frame = 1;
          uVar1 = 1;
          SkateApplyTransition(5);
          newFrame = players[0]._35_1_;
        }
        else {
          ev.skating.revCount = 0;
          newFrame = players[0].tmp.frame;
        }
      }
      else {
        ev.skating.curMove = ev.skating.nextMove;
        players[0].tmp.frame = ev.skating.nextStartFrame;
        uVar1 = ev._31_1_;
        if (ev.skating.nextStartFrame < 0) {
          SkateChooseJumpLanding();
          uVar1 = 99;
        }
        SkateEnterMove();
        newFrame = players[0]._35_1_;
      }
    }
    nextFrameTick =
         now + (long)(int)(&(ev.skating.frameList)->ticks)[(int)players[0].tmp.frame << 1];
  }
  return;
}


// ===== SkateScore @ 00071064 (CODE 7:0x1064) size=360 purge=0 storage=custom callers=[SkateMain]
// proto: void SkateScore(void)  ret@<VOID>

/* After a performance, computes the base score from completed element categories (Figure: distinct
   elements, -2 stumble/-7 fall, cap 60; Free: up to 3x each, -2/-5, reduced cap), then calls
   ShowJudgesScores and stores the player's result (original MacsBug name SCORING)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateScore(void)

{
  int *piVar1;
  int iVar2;
  int category;
  int minScore;
  int points;
  int maxScore;
  char freePoints [8];
  char figurePoints [8];
  int categoryCount [9];
  undefined2 local_6;
  short finalScore;
  
  if (eventDone == '\0') {
    MacTraps::StuffHex(figurePoints,(ConstStringPtr)"\x1000070706060B0B0C");
    MacTraps::StuffHex(freePoints,(ConstStringPtr)"\x100003030202040405");
    points = 0;
    for (local_6 = 0; local_6 < 8; local_6 = local_6 + 1) {
      *(undefined2 *)((long)categoryCount + (long)(local_6 << 1)) = 0;
    }
    iVar2 = (int)(char)ev.skating.elemCount;
    minScore = iVar2;
    if (iVar2 < 0) {
      minScore = 0;
    }
    if (gameState == ST_FIGURE_SKATING) {
      minScore = minScore << 2;
      while (iVar2 = iVar2 + -1, -1 < iVar2) {
        category = (int)(char)ev.skating.elements[iVar2];
        if (*(int *)((long)categoryCount + (long)(category << 1)) == 0) {
          *(undefined2 *)((long)categoryCount + (long)(category << 1)) = 1;
          points = figurePoints[category] + points;
        }
      }
      points = points + (char)ev.skating.stumbles * -2 + (char)ev.skating.falls * -7;
      maxScore = 0x3c;
    }
    else {
      minScore = minScore << 1;
      while (iVar2 = iVar2 + -1, -1 < iVar2) {
        category = (int)(char)ev.skating.elements[iVar2];
        if (*(int *)((long)categoryCount + (long)(category << 1)) < 3) {
          piVar1 = (int *)((long)categoryCount + (long)(category << 1));
          *piVar1 = *piVar1 + 1;
          points = freePoints[category] + points;
        }
      }
      points = points + (char)ev.skating.stumbles * -2 + (char)ev.skating.falls * -5;
      maxScore = (0x3c - (uint)(ev.skating.stumbles >> 1)) + (uint)ev.skating.falls * -2;
      if (maxScore < 0) {
        maxScore = 0;
      }
    }
    if (maxScore < points) {
      points = maxScore;
    }
    if (points < minScore) {
      points = minScore;
    }
    finalScore = jt_ShowJudgesScores(points,0x11e,0x3a);
    local_6._1_1_ = (uchar)finalScore;
    players[0].rec.name[(long)((char)curPlayer * 0x24) + -1] = (uchar)local_6;
  }
  return;
}


// ===== SkateUpdateClock @ 000711fa (CODE 7:0x11fa) size=142 purge=0 storage=custom callers=[SkatePlayRun]
// proto: void SkateUpdateClock(void)  ret@<VOID>

/* Counts the clock down one tenth every 6 ticks and redraws it; at 0:00.0 sets time-up and a
   10-second grace deadline (original MacsBug name DOTIMER)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateUpdateClock(void)

{
  undefined4 uVar1;
  uchar tenths;
  ulong now;
  
  if (ev.skating.timeUp == '\0') {
    now = MacTraps::TickCount();
    uVar1 = ev._24_4_;
    if (ev.skating.nextClockTick <= (long)now) {
      ev.skating.nextClockTick = ev.skating.nextClockTick + 6;
      tenths = ev.skating.clock[3] + 0xff;
      ev.skating.clock[3] = tenths;
      if ((char)tenths < '\0') {
        ev.skating.clock[2] = SUB41(uVar1,1);
        ev.skating.clock[2] = ev.skating.clock[2] + 0xff;
        ev.skating.clock._0_2_ = SUB42(uVar1,2);
        ev.skating.clock[3] = '\t';
        if ((char)ev.skating.clock[2] < '\0') {
          ev.skating.clock[1] = SUB41(uVar1,2);
          ev.skating.clock[1] = ev.skating.clock[1] + 0xff;
          ev.skating.clock[0] = SUB41(uVar1,3);
          ev.skating.clock[2] = ';';
          ev.skating.clock[3] = '\t';
          if ((char)ev.skating.clock[1] < '\0') {
            ev.skating.clock[0] = '\0';
            ev.skating.clock[1] = '\0';
            ev.skating.clock[2] = '\0';
            ev.skating.clock[3] = '\0';
            ev.skating.timeUp = '\x01';
            now = MacTraps::TickCount();
            players[0].tmp.deadlineTick = now + 600;
          }
        }
      }
    }
    SkateDrawClock();
  }
  return;
}


// ===== SkatePlayRun @ 00071292 (CODE 7:0x1292) size=64 purge=0 storage=custom callers=[SkateMain]
// proto: void SkatePlayRun(void)  ret@<VOID>

/* Main performance loop: draw frame, update clock, handle input, advance frame, until the
   post-time-up deadline passes or abort (original MacsBug name ACTIONLOOP)
   Lisa Pascal: callee pops 0 arg bytes */

void SkatePlayRun(void)

{
  undefined1 uVar1;
  byte finished;
  dword now;
  
  do {
    SkateDrawFrame();
    SkateUpdateClock();
    SkateHandleInput();
    SkateAdvanceFrame();
    uVar1 = ev._95_1_;
    finished = 0;
    if (ev.skating.timeUp != '\0') {
      now = MacTraps::TickCount();
      finished = -(players[0].tmp.deadlineTick < (long)now) & uVar1;
    }
  } while ((finished == 0) && (eventDone == '\0'));
  return;
}


// ===== SkateMain @ 000712dc (CODE 7:0x12dc) size=50 purge=0 storage=custom callers=[RunState]
// proto: void SkateMain(void)  ret@<VOID>

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Event Run for Figure/Free Skating: enables key-up events, then for each player runs BeginTurn,
   setup, play loop, scoring and EndOfTurn until done, then cleans up (original MacsBug name TSKATE)
   Lisa Pascal: callee pops 0 arg bytes */

void SkateMain(void)

{
  eventDone = '\0';
  do {
    _SysEvtMask = 0x1e;
    jt_BeginTurn();
    SkateSetupRun();
    SkatePlayRun();
    SkateScore();
    jt_EndOfTurn();
  } while (eventDone == '\0');
  SkateCleanup();
  return;
}


