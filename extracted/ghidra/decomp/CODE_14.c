// ===== HotDogInit @ 000e0000 (CODE 14:0x0) size=40 purge=0 storage=custom callers=[SetState]
// proto: void HotDogInit(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void HotDogInit(void)

{
  jt_OpenEventOverlay(OVL_HOT_DOG,true,(Str255 *)"\x06HotDog");
  jt_LoadPicFile((Str255 *)"\nHotDog.pic");
  MacTraps::UnloadSeg(jt_OpenEventOverlay);
  return;
}


// ===== HotDogCleanup @ 000e003c (CODE 14:0x3c) size=24 purge=0 storage=custom callers=[HotDogMain]
// proto: void HotDogCleanup(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void HotDogCleanup(void)

{
  MacTraps::UnloadSeg(jt_ShowJudgesScores);
  jt_CloseEventOverlay(OVL_HOT_DOG);
  return;
}


// ===== HotDogDrawFrame @ 000e0054 (CODE 14:0x54) size=448 purge=6 storage=custom callers=[HotDogPlayRun]
// proto: bool HotDogDrawFrame(sdword tick, bool doMove)  ret@Stack[0xa]:1  params@[tick=Stack[0x6]:4, doMove=Stack[0x4]:1]

/* Per frame: once the last flip is done, draws the skier on the back page, requests a flip and
   moves it (X then Y); returns MoveActor result bit 0x20: the skier is held at X pmax = 470 (right
   screen edge). HotDogPlayRun ends the jump after 7 such frames
   Lisa Pascal: callee pops 6 arg bytes, result slot (1 bytes) at A6+14 */

bool HotDogDrawFrame(sdword tick,bool doMove)

{
  undefined4 uVar1;
  char animIdx;
  bool bVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  sword h;
  undefined1 uVar5;
  undefined1 uVar6;
  GrafPtr savedPort;
  MoveActorFlags moveFlags [2];
  bool atRightLimit;
  SpatFrame **frame;
  
  atRightLimit = false;
  if ((flipRequest == '\0') && (nextFrameTick <= tick)) {
    nextFrameTick = tick + 1;
    MacTraps::GetPort(&savedPort);
    bVar2 = shownPage == '\0';
    if (bVar2) {
      backPort = &altPort;
      frontPort = &screenPort;
    }
    else {
      backPort = &screenPort;
      frontPort = &altPort;
    }
    MacTraps::SetPort(backPort);
    jt_RestoreSpriteBackgrounds
              (*(SpriteSaveRec **)((long)player.saveUnder + (long)(int)((uint)bVar2 << 2)));
    uVar5 = (undefined1)((uint)player.y.pos._0_2_ >> 8);
    uVar6 = (undefined1)player.y.pos._0_2_;
    uVar1 = *(undefined4 *)((long)player.saveUnder + (long)(int)((uint)bVar2 << 2));
    uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar4 = (undefined2)uVar1;
    h = player.x.pos._0_2_;
    frame = jt_CurrentAnimFrame(&player.anim);
    jt_DrawSpriteSaveUnder
              (CONCAT11(uVar5,uVar6),h,(SpriteSaveRec *)CONCAT22(uVar3,uVar4),*frame,
               (BitMap *)&backPort->field_0x2);
    flipRequest = '\x01';
    MacTraps::SetPort(savedPort);
    if (doMove) {
      moveFlags[0] = MV_X_ONLY;
      jt_MoveActor(&player,moveFlags);
      atRightLimit = (moveFlags[0] & MV_X_AT_MAX) != 0;
      bVar2 = jt_GroundHeightAt(&player);
      if (((bVar2) && ((char)ev.hotdog.phase < '\x04')) &&
         (ev.hotdog.phase = ev.hotdog.phase + HDP_IN_RUN, ev.hotdog.phase == HDP_LAUNCH)) {
        player.y.vel._2_2_ = 0;
        player.y.vel._0_2_ = 0xfffb;
      }
      moveFlags[0] = MV_Y_ONLY;
      jt_MoveActor(&player,moveFlags);
      if ((ev.hotdog.phase == HDP_AIRBORNE) && ((moveFlags[0] & MV_Y_AT_MAX) != 0)) {
        if ((*player.anim.aser)->data[(int)(uint)player.anim.cursor] == 0) {
          ev.hotdog.phase = HDP_LANDED;
          jt_PlaySound(7);
          animIdx = '\n';
        }
        else {
          ev.hotdog.phase = HDP_CRASHED;
          jt_PlaySound(9);
          if ((char)ev.hotdog.curStunt < '\a') {
            animIdx = '\x01';
          }
          else {
            animIdx = '\x02';
          }
        }
        ev.hotdog.releaseState = HDR_HELD;
        jt_SetAnimation(&player.anim,(int)animIdx,animSet,spriteSet);
      }
    }
  }
  return atRightLimit;
}


// ===== HotDogReadKeys @ 000e0214 (CODE 14:0x214) size=282 purge=0 storage=custom callers=[HotDogPlayRun]
// proto: void HotDogReadKeys(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void HotDogReadKeys(void)

{
  uint keyCode;
  bool isReleaseKey;
  bool gotEvent;
  
  if ((ev.hotdog.phase == HDP_AIRBORNE) &&
     (gotEvent = jt_GetOSEvent(EVMASK_KEY_UP|EVMASK_KEY_DOWN|EVMASK_MOUSE_DOWN,&theEvent), gotEvent)
     ) {
    if (((theEvent.modifiers & 0x100U) != 0) && ((theEvent.message & 0xffU) == 0x2e)) {
      eventDone = '\x01';
    }
    if (eventDone == '\0') {
      keyCode = (uint)theEvent.message & 0x5f;
      if (theEvent.what == 3) {
        if (keyCode == 0x41) {
          ev.hotdog.queuedStunt = HDS_SOMERSAULT_A;
        }
        else if (keyCode == 0x43) {
          ev.hotdog.queuedStunt = HDS_POSE_C;
        }
        else if (keyCode == 0x44) {
          ev.hotdog.queuedStunt = HDS_SOMERSAULT_D;
        }
        else if (keyCode == 0x45) {
          ev.hotdog.queuedStunt = HDS_POSE_E;
        }
        else if (keyCode == 0x51) {
          ev.hotdog.queuedStunt = HDS_POSE_Q;
        }
        else if (keyCode == 0x5a) {
          ev.hotdog.queuedStunt = HDS_POSE_Z;
        }
        else {
          ev.hotdog.queuedStunt = HDS_NONE;
        }
      }
      else if (theEvent.what == 4) {
        isReleaseKey = keyCode == 0x5f;
        if (keyCode < 0x60) {
          isReleaseKey = (hotDogKeyTable[(long)(int)-(keyCode >> 3) + 0xb] &
                         '\x01' << (theEvent.message & 7U)) != 0;
        }
        if (isReleaseKey) {
          if ((ev.hotdog.releaseState == HDR_HELD) && (ev.hotdog.atMarker != '\0')) {
            ev.hotdog.releaseState = HDR_CLEAN_RELEASE;
          }
          else {
            ev.hotdog.releaseState = HDR_BAD_RELEASE;
            ev.hotdog.points = ev.hotdog.points + -0xe;
          }
        }
      }
    }
  }
  return;
}


// ===== HotDogStepStunt @ 000e033a (CODE 14:0x33a) size=502 purge=4 storage=custom callers=[HotDogPlayRun, HotDogReadKeys]
// proto: void HotDogStepStunt(sdword tick)  ret@<VOID>  params@[tick=Stack[0x4]:4]

/* Per tick: advances the skier animation; at the end of a sequence starts the queued stunt (sound,
   stunt count) and handles the release state at markers (was misnamed HotDogPhysics)
   Lisa Pascal: callee pops 4 arg bytes */

void HotDogStepStunt(sdword tick)

{
  uint oldCursor;
  int step;
  ASerSeries *series;
  
  series = *player.anim.aser;
  if (player.anim.nextTick <= tick) {
    if ((player.anim.flags & 0x80) == 0) {
      step = 1;
    }
    else {
      step = 2;
    }
    oldCursor = (uint)player.anim.cursor;
    player.anim.cursor = (uchar)(step + oldCursor);
    if (series->last < (int)(step + oldCursor & 0xff)) {
      if (ev.hotdog.phase == HDP_AIRBORNE) {
        ev.hotdog.curStunt = ev.hotdog.queuedStunt;
        jt_SetAnimation(&player.anim,(int)(char)ev.hotdog.queuedStunt,animSet,spriteSet);
        switch(ev.hotdog.curStunt) {
        case HDS_POSE_Q:
        case HDS_POSE_C:
          jt_PlaySound(SND300_STUNT_POSE_QC);
          break;
        case HDS_POSE_Z:
        case HDS_POSE_E:
          jt_PlaySound(SND300_STUNT_POSE_ZE);
          break;
        case HDS_SOMERSAULT_D:
        case HDS_SOMERSAULT_A:
          jt_PlaySound(SND300_STUNT_SOMERSAULT);
        }
        ev.hotdog.atMarker = '\0';
        if (ev.hotdog.curStunt != HDS_NONE) {
          ev.hotdog.stuntCount[(long)(int)(char)ev.hotdog.curStunt + -3] =
               ev.hotdog.stuntCount[(long)(int)(char)ev.hotdog.curStunt + -3] + '\x01';
        }
        ev.hotdog.queuedStunt = HDS_NONE;
      }
      else {
        player.anim.cursor = (uchar)series->last;
      }
    }
    if (ev.hotdog.atMarker != '\0') {
      if ((ev.hotdog.releaseState == HDR_HELD) || (ev.hotdog.releaseState == HDR_OVER_HELD)) {
        player.anim.cursor = player.anim.cursor + series->data[(int)(uint)player.anim.cursor];
        if ((char)ev.hotdog.curStunt < '\a') {
          ev.hotdog.releaseState = HDR_OVER_HELD;
        }
        else {
          ev.hotdog.stuntCount[(long)(int)(char)ev.hotdog.curStunt + -3] =
               ev.hotdog.stuntCount[(long)(int)(char)ev.hotdog.curStunt + -3] + '\x01';
        }
      }
      else {
        player.anim.cursor = player.anim.cursor + '\x01';
        if (ev.hotdog.releaseState == HDR_CLEAN_RELEASE) {
          player.anim.cursor = (char)step + player.anim.cursor;
        }
        else {
          jt_PlaySound(SND300_BAD_RELEASE);
        }
        ev.hotdog.releaseState = HDR_HELD;
      }
    }
    ev.hotdog.atMarker = '\0';
    if (((int)(step + (uint)player.anim.cursor) < series->last) &&
       (series->data[(int)(step + (uint)player.anim.cursor)] < 0)) {
      ev.hotdog.atMarker = '\x01';
    }
    if (step == 2) {
      player.anim.nextTick = tick + (int)series->data[(int)(player.anim.cursor + 1)];
    }
    else {
      player.anim.nextTick = tick + (ulong)(*player.anim.aser)->delay;
    }
  }
  return;
}


// ===== HotDogSetupRun @ 000e053c (CODE 14:0x53c) size=108 purge=0 storage=custom callers=[HotDogMain]
// proto: void HotDogSetupRun(void)  ret@<VOID>

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Lisa Pascal: callee pops 0 arg bytes */

void HotDogSetupRun(void)

{
  char stunt;
  
  jt_RestoreSpriteBackgrounds(player.saveUnder[1]);
  jt_RestoreSpriteBackgrounds(player.saveUnder[0]);
  jt_CopyAltPageToScreen();
  jt_InitActor(300,300,9);
  ev.hotdog.releaseState = HDR_HELD;
  ev.hotdog.phase = HDP_WAIT_START;
  ev.hotdog.curStunt = HDS_NONE;
  ev.hotdog.queuedStunt = HDS_NONE;
  ev.hotdog.points = 0;
  for (stunt = '\x03'; stunt < '\t'; stunt = stunt + '\x01') {
    ev.hotdog.stuntCount[(long)(int)stunt + -3] = '\0';
  }
  MacTraps::FlushEvents(-1,0);
  _SysEvtMask = 0x1a;
  return;
}


// ===== HotDogPlayRun @ 000e05a8 (CODE 14:0x5a8) size=108 purge=0 storage=custom callers=[HotDogMain]
// proto: void HotDogPlayRun(void)  ret@<VOID>

/* Run loop: DrawFrame, ReadKeys and StepStunt until the event ends or the skier has been held at
   the right screen edge for 7 frames
   Lisa Pascal: callee pops 0 arg bytes */

void HotDogPlayRun(void)

{
  ulong unaff_D6;
  int framesAtRightEdge;
  bool atRightEdge;
  
  framesAtRightEdge = 0;
  shownPage = '\x01';
  do {
    atRightEdge = HotDogDrawFrame(unaff_D6,ev.hotdog.phase != HDP_WAIT_START);
    if (atRightEdge) {
      framesAtRightEdge = framesAtRightEdge + 1;
    }
    if (ev.hotdog.phase == HDP_WAIT_START) {
      jt_WaitForStart();
      ev.hotdog.phase = HDP_IN_RUN;
      jt_PlaySound(8);
    }
    HotDogReadKeys();
    unaff_D6 = MacTraps::TickCount();
    HotDogStepStunt(unaff_D6);
  } while ((eventDone == '\0') && (framesAtRightEdge < 7));
  return;
}


// ===== HotDogScore @ 000e0614 (CODE 14:0x614) size=328 purge=0 storage=custom callers=[HotDogMain]
// proto: void HotDogScore(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void HotDogScore(void)

{
  long playerOff;
  int iVar1;
  char stunt;
  int flipCount;
  short judgeScore;
  undefined2 uVar2;
  undefined2 uVar3;
  sdword asStack_16 [2];
  int poseCount;
  int extraKinds;
  int count;
  
  if (eventDone == '\0') {
    if (ev.hotdog.phase == HDP_CRASHED) {
      ev.hotdog.points = 0;
    }
    else {
      jt_PlaySound(SND300_CHEER);
      poseCount = 0;
      flipCount = 0;
      extraKinds = 0;
      iVar1 = 0;
      for (stunt = '\x03'; stunt < '\t'; stunt = stunt + '\x01') {
        count = (int)(char)ev.hotdog.stuntCount[(long)(int)stunt + -3];
        if (0 < count) {
          if (0 < iVar1) {
            extraKinds = extraKinds + 1;
          }
          iVar1 = (char)ev.hotdog.stuntCount[(long)(int)stunt + -3] + iVar1;
          if (stunt < '\a') {
            poseCount = count + poseCount;
          }
          else {
            flipCount = count + flipCount;
          }
        }
      }
      if (iVar1 == 1) {
        if (flipCount == 0) {
          iVar1 = 0x3e;
        }
        else {
          iVar1 = 0x48;
        }
      }
      else if (iVar1 < 2) {
        iVar1 = 0;
      }
      else if ((poseCount < 1) || ((byte)(-(0 < flipCount) & -(0 < poseCount)) == 0)) {
        if (extraKinds < 1) {
          if (flipCount < 2) {
            iVar1 = 0x57;
          }
          else {
            iVar1 = 0x5c;
          }
        }
        else if (flipCount < 2) {
          iVar1 = 0x60;
        }
        else {
          iVar1 = 100;
        }
      }
      else {
        iVar1 = 100;
      }
      ev.hotdog.points = ev.hotdog.points + iVar1;
      if (100 < ev.hotdog.points) {
        ev.hotdog.points = 100;
      }
      if (ev.hotdog.points < 0) {
        ev.hotdog.points = 0;
      }
      jt_Delay(0x2d,asStack_16);
    }
    playerOff = (long)(int)(char)curPlayer * 0x24;
    uVar2 = 0x1f;
    uVar3 = 0xfcb6;
    judgeScore = jt_ShowJudgesScores(ev.hotdog.points,0x14,100);
    *(char *)(CONCAT22(uVar2,uVar3) + 7 + (long)(int)playerOff) = (char)judgeScore;
    if (0x59 < ev.hotdog.points) {
      jt_PlaySound(SND300_CHEER);
    }
  }
  return;
}


// ===== HotDogMain @ 000e075c (CODE 14:0x75c) size=42 purge=0 storage=custom callers=[RunState]
// proto: void HotDogMain(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void HotDogMain(void)

{
  eventDone = '\0';
  do {
    jt_BeginTurn();
    HotDogSetupRun();
    HotDogPlayRun();
    HotDogScore();
    jt_EndOfTurn();
  } while (eventDone == '\0');
  HotDogCleanup();
  return;
}


