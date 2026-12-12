// ===== SetSoundTable @ 00030000 (CODE 3:0x0) size=24 purge=4 storage=custom callers=[CheckWorldRecords, ComputeMedalStandings, EnterRegistration, EnterWorldRecords, OpenEventOverlay, SkateInit]
// proto: void SetSoundTable(SndTBank * * sndBank)  ret@<VOID>  params@[sndBank=Stack[0x4]:4]

/* Assembly, Pascal stack convention: pops 4 (SndT resource handle) */

void SetSoundTable(SndTBank **sndBank)

{
  MacTraps::HLock((Handle)sndBank);
  soundChannelState.bank = *sndBank;
  return;
}


// ===== StopSound @ 00030018 (CODE 3:0x18) size=52 purge=0 storage=custom callers=[BobsledMain, CheckWorldRecords, CloseEventOverlay, Main, RegistrationUnhighlight, RunRegistration, RunResultsDialog, RunWorldRecords, WaitForStart]
// proto: void StopSound(void)  ret@<VOID>

/* Assembly: no arguments (stops the current sound) */

void StopSound(void)

{
  soundDriverState.ft.duration = 0;
  SoundActive = 0;
  soundChannelState.music = '\0';
  soundChannelState.synth = (Ptr)SynthWaveTone;
  soundChannelState.stream = sndEmptyCmdList;
  soundChannelState.ticks = '\x01';
  return;
}


// ===== PlaySound @ 0003004e (CODE 3:0x4e) size=124 purge=2 storage=custom callers=[BiathlonFireShot, BiathlonSkiStroke, BiathlonStepFrame, BobsledDrawFrame, BobsledLoadSegment, BobsledRun, CheckWorldRecords, HotDogDrawFrame, HotDogPlayRun, HotDogScore, HotDogStepStunt, OpeningMain, RegistrationHighlightItem, RunResultsDialog, RunWorldRecords, ShowJudgesScores, SkateSetupRun, SkiJumpFlight, SkiJumpInRun, SkiJumpMissedTakeOff, SkiJumpPlay, SkiJumpScore, WaitForStart]
// proto: void PlaySound(short p1)  ret@<VOID>  params@[p1=Stack[0x4]:2]

/* Assembly, Pascal stack convention: pops 2 (SndT entry number, & 31) */

void PlaySound(short p1)

{
  uint streamOffset;
  bool isEffect;
  
  if ((SdVolume & 7) != 0) {
    DAT_00efe1fe = DAT_00efe1fe & 0x7f;
    soundChannelState.wave = soundWaveforms[0];
    soundChannelState.synth = (Ptr)SynthWaveTone;
    streamOffset = *(uint *)((long)(soundChannelState.bank)->entry + (long)(int)((p1 & 0x1fU) << 1))
    ;
    isEffect = -1 < (int)streamOffset;
    if (isEffect) {
      soundChannelState.volMask = 0xff;
      soundChannelState.rateSlide = 0;
      soundChannelState.volSlide = 0;
      soundChannelState.transpose = 0;
    }
    else {
      streamOffset = streamOffset & 0x7fff;
      soundChannelState.synth = soundChannelState.romFourTone;
    }
    soundChannelState.music = !isEffect;
    soundChannelState.stream =
         (uchar *)((long)(soundChannelState.bank)->entry + (long)(int)streamOffset);
    soundChannelState.ticks = '\x01';
  }
  return;
}


// ===== StartSoundDriver @ 000300ca (CODE 3:0xca) size=98 purge=0 storage=custom callers=[Setup]
// proto: void StartSoundDriver(void)  ret@<VOID>

/* Assembly: no arguments (installs the sound VBL task) */

void StartSoundDriver(void)

{
  soundDriverState.vbl.vblAddr = (Ptr)SoundVBLTask;
  soundDriverState.vbl.qLink = (Ptr)DAT_00000162;
  DAT_00000162 = &soundDriverState;
  soundDriverState.ft.soundWave[0] = (Ptr)soundWaveforms;
  soundDriverState.ft.soundWave[1] = (Ptr)soundWaveforms;
  soundDriverState.ft.soundWave[2] = (Ptr)soundWaveforms;
  soundDriverState.ft.soundWave[3] = (Ptr)soundWaveforms;
  soundDriverState.synth.sndRec = &soundDriverState.ft;
  soundDriverState.pb.ioBuffer = (Ptr)&soundDriverState.synth;
  MacTraps::PBWriteSync((ParmBlkPtr)&soundDriverState.pb);
  soundChannelState.romFourTone = DAT_00000270;
  SoundActive = 0xff;
  return;
}


// ===== StopSoundDriver @ 0003012c (CODE 3:0x12c) size=34 purge=0 storage=custom callers=[Main]
// proto: void StopSoundDriver(void)  ret@<VOID>

/* Assembly: no arguments (removes the sound VBL task, KillIO on the Sound Driver) */

void StopSoundDriver(void)

{
  undefined1 paramBlock [12];
  undefined4 ioCompletion;
  undefined2 ioRefNum;
  
  MacTraps::VRemove((VBLTaskPtr)&soundDriverState);
  ioCompletion = 0;
  ioRefNum = 0xfffc;
  MacTraps::PBKillIOSync((ParmBlkPtr)paramBlock);
  return;
}


// ===== SoundVBLTask @ 00030258 (CODE 3:0x258) size=446 purge=0 storage=custom callers=[StartSoundDriver]
// proto: void SoundVBLTask(void)  ret@<VOID>

/* Sound VBL task: per tick steps the current SndT command list (notes via NoteToRate, commands via
   soundOpTable), then calls the channel's synth routine (chan+32)
   asm: VBL task (Vertical Retrace Manager calls it with A0 = task); saves D0-A4; returns by RTS */

void SoundVBLTask(void)

{
  uchar note;
  byte note_00;
  dword noteRate;
  uchar *streamPtr;
  uchar *extraout_A0;
  uchar *extraout_A0_00;
  uchar *extraout_A0_01;
  ulong *cmdPtr;
  uint *argPtr;
  uchar *extraout_A0_02;
  long extraout_A1;
  undefined2 *extraout_A1_00;
  
  soundDriverState.vbl.vblCount = 1;
  if (soundChannelState.ticks == 0xff) {
    soundDriverState.vbl.vblCount = 1;
    return;
  }
  if (soundChannelState.music == '\x01') {
    soundChannelState.ticks = soundChannelState.ticks + 0xff;
    if (soundChannelState.ticks != '\0') {
      if (soundChannelState.ticks == '\x02') {
        soundDriverState.ft.sound1Rate = 0;
        soundDriverState.ft.sound2Rate = 0;
        soundDriverState.ft.sound3Rate = 0;
        soundDriverState.ft.sound4Rate = 0;
      }
      goto LAB_000303c4;
    }
    streamPtr = soundChannelState.stream;
    while( true ) {
      note = *streamPtr;
      if (note == 0xff) {
        SoundActive = 0;
        soundDriverState.vbl.vblCount = 1;
        soundDriverState.ft.duration = 0;
        soundChannelState.ticks = 0xff;
        soundChannelState.music = '\0';
        soundChannelState.synth = (Ptr)SynthWaveTone;
        return;
      }
      if (note != 0x85) break;
      streamPtr = streamPtr + (ulong)streamPtr[1] * -2;
    }
    soundDriverState.ft.sound1Rate = NoteToRate(note,&soundChannelState);
    noteRate = NoteToRate(*extraout_A0,&soundChannelState);
    *(dword *)(extraout_A1 + 10) = noteRate;
    noteRate = NoteToRate(*extraout_A0_00,&soundChannelState);
    *(dword *)(extraout_A1_00 + 9) = noteRate;
    *(dword *)(extraout_A1_00 + 0xd) = noteRate;
    *extraout_A1_00 = 0xffff;
    streamPtr = extraout_A0_01;
LAB_000302ae:
    soundChannelState.stream = streamPtr + 1;
    soundChannelState.ticks = *streamPtr;
  }
  else {
    soundChannelState.ticks = soundChannelState.ticks + 0xff;
    if (soundChannelState.ticks == '\0') {
      cmdPtr = (ulong *)soundChannelState.stream;
      while( true ) {
        argPtr = (uint *)((long)cmdPtr + 1);
        note_00 = *(byte *)cmdPtr;
        if (-1 < (char)note_00) break;
        if (note_00 == 0xff) {
override_jmp_000302f8_case_6:
          soundChannelState.ticks = 0xff;
          soundChannelState.rate = 0;
          soundChannelState.rateSlide = 0;
          goto LAB_000303ac;
        }
                    /* WARNING: Switch is manually overridden */
        switch(note_00 & 0xf) {
        case 0:
          soundChannelState.rateSlide = *cmdPtr & 0xffffff;
          cmdPtr = cmdPtr + 1;
          break;
        case 1:
          soundChannelState.rate = (ulong)*argPtr;
          soundChannelState.stream = (uchar *)(cmdPtr + 1);
          soundChannelState.ticks = (uchar)*cmdPtr;
          goto LAB_000303ac;
        case 2:
          soundChannelState.rateSlide = 0;
          cmdPtr = (ulong *)((long)cmdPtr + 2);
          break;
        case 3:
          soundChannelState.volMask = *(uchar *)argPtr;
          cmdPtr = (ulong *)((long)cmdPtr + 2);
          break;
        case 4:
          soundChannelState.volSlide = *(sbyte *)argPtr;
          cmdPtr = (ulong *)((long)cmdPtr + 2);
          break;
        case 5:
          cmdPtr = (ulong *)((long)cmdPtr + (ulong)*(byte *)argPtr * -2);
          break;
        case 6:
          goto override_jmp_000302f8_case_6;
        case 7:
          if (*(byte *)argPtr == 0) {
            soundChannelState.synth = (Ptr)SynthWaveTone;
            cmdPtr = (ulong *)((long)cmdPtr + 2);
          }
          else {
            soundChannelState.synth = (Ptr)SynthNoise;
            soundChannelState.phaseInt = 0x57a8;
            cmdPtr = (ulong *)((long)cmdPtr + 2);
          }
          break;
        case 8:
          soundChannelState.callReturn = (uchar *)(cmdPtr + 1);
          cmdPtr = (ulong *)((long)(soundChannelState.bank)->entry + (ulong)(uint)*cmdPtr);
          break;
        case 9:
          cmdPtr = (ulong *)soundChannelState.callReturn;
          break;
        case 10:
          soundChannelState.transpose = *(sbyte *)argPtr;
          cmdPtr = (ulong *)((long)cmdPtr + 2);
        }
      }
      soundChannelState.rate = NoteToRate(note_00,&soundChannelState);
      streamPtr = extraout_A0_02;
      goto LAB_000302ae;
    }
  }
LAB_000303ac:
  soundChannelState.rate = soundChannelState.rateSlide + soundChannelState.rate;
  soundChannelState.volMask = soundChannelState.volSlide + soundChannelState.volMask;
LAB_000303c4:
  (*(code *)soundChannelState.synth)();
  return;
}


// ===== NoteToRate @ 000302ba (CODE 3:0x2ba) size=46 purge=0 storage=custom callers=[SoundVBLTask]
// proto: dword NoteToRate(uchar note, SoundChannel * chan)  ret@D0:4  params@[note=D0b:1, chan=A2:4]

/* asm: bsr from the sound VBL task (3:0x258): note byte (high nibble octave, low nibble note, 12 =
   rest -> 0) plus transpose at chan+27 -> rate from soundFreqTable (3:0x560) >> (7-octave);
   clobbers D1, D4, A3 */

dword NoteToRate(uchar note,SoundChannel *chan)

{
  undefined3 in_register_00000000;
  ulong uVar1;
  ulong freqRate;
  
  uVar1 = CONCAT22((int)((uint3)in_register_00000000 >> 8),(int)CONCAT31(in_register_00000000,note))
          & 0xffff00ff;
  if ((note & 0xf) == 0xc) {
    return 0;
  }
  freqRate = *(ulong *)((long)soundFreqTable +
                       (long)(int)((uint)(byte)(chan->transpose + (note & 0xf)) << 2));
  uVar1 = 7 - CONCAT22((int)(uVar1 >> 0x10),(uint)uVar1 >> 4);
  if (uVar1 != 0) {
    freqRate = freqRate >> (uVar1 & 0x3f);
  }
  return freqRate;
}


// ===== SynthWaveTone @ 000303d0 (CODE 3:0x3d0) size=74 purge=0 storage=custom callers=[PlaySound, SoundVBLTask, StopSound]
// proto: void SynthWaveTone(SoundChannel * chan, dword rate, uchar volMask)  ret@<VOID>  params@[chan=A2:4, rate=D1:4, volMask=D6b:1]

/* Sound engine: renders one VBL's worth of a channel into the sound buffer (SoundBase+80, 370
   bytes, every other byte) from its 64-byte waveform, phase-accumulating by D1; volume mask D6b
   asm: jsr (chan+32) from SoundVBLTask; phase in chan+4/+6, waveform ptr chan+16; writes 370
   samples to SoundBase+80; clobbers D0, D2-D5, D7, A0, A1 */

void SynthWaveTone(SoundChannel *chan,dword rate,uchar volMask)

{
  uint curPhaseFrac;
  int samplesLeft;
  int passesLeft;
  byte *outPtr;
  bool carry;
  uint curPhaseInt;
  uchar *wavePtr;
  
  curPhaseFrac = chan->phaseFrac;
  curPhaseInt = chan->phaseInt & 0xff;
  wavePtr = chan->wave;
  samplesLeft = 0x149;
  passesLeft = 1;
  outPtr = SoundBase + 0x50;
  do {
    do {
      carry = CARRY2((uint)rate,curPhaseFrac);
      curPhaseFrac = (uint)rate + curPhaseFrac;
      curPhaseInt = (uint)(byte)((char)(rate >> 0x10) + (char)curPhaseInt + carry);
      *outPtr = volMask & wavePtr[(int)curPhaseInt];
      samplesLeft = samplesLeft + -1;
      outPtr = outPtr + 2;
    } while (samplesLeft != -1);
    samplesLeft = 0x27;
    passesLeft = passesLeft + -1;
    outPtr = SoundBase;
  } while (passesLeft != -1);
  chan->phaseFrac = curPhaseFrac;
  chan->phaseInt = curPhaseInt;
  return;
}


// ===== SynthNoise @ 0003041a (CODE 3:0x41a) size=70 purge=0 storage=custom callers=[SoundVBLTask]
// proto: void SynthNoise(SoundChannel * chan, dword rate, uchar volMask, word phase)  ret@<VOID>  params@[chan=A2:4, rate=D1:4, volMask=D6b:1, phase=D0w:2]

/* Sound engine: like SynthWaveTone but a 16-bit LFSR noise generator (feedback 0x1D87)
   asm: jsr (chan+32) from SoundVBLTask; LFSR state chan+4, last sample chan+6; phase accumulator
   arrives in D0w (left by the caller, not reloaded); clobbers D0, D2-D5, D7, A1 */

void SynthNoise(SoundChannel *chan,dword rate,uchar volMask,word phase)

{
  uint lfsr;
  int samplesLeft;
  int passesLeft;
  undefined1 *outPtr;
  bool carry;
  ushort curSample;
  
  lfsr = chan->phaseInt;
  curSample = chan->phaseFrac;
  samplesLeft = 0x149;
  passesLeft = 1;
  outPtr = SoundBase + 0x50;
  do {
    do {
      carry = CARRY2((uint)rate,phase);
      phase = (uint)rate + phase;
      if (carry) {
        carry = CARRY2(lfsr,lfsr);
        lfsr = lfsr * 2;
        if (carry) {
          lfsr = lfsr ^ 0x1d87;
        }
        curSample = CONCAT11((char)(lfsr >> 8),volMask & (byte)lfsr);
      }
      *outPtr = (char)curSample;
      samplesLeft = samplesLeft + -1;
      outPtr = outPtr + 2;
    } while (samplesLeft != -1);
    samplesLeft = 0x27;
    passesLeft = passesLeft + -1;
    outPtr = SoundBase;
  } while (passesLeft != -1);
  chan->phaseInt = lfsr;
  chan->phaseFrac = curSample;
  return;
}


