// ===== EnterVolumeDialog @ 000d0000 (CODE 13:0x0) size=26 purge=0 storage=custom callers=[SetState]
// proto: void EnterVolumeDialog(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void EnterVolumeDialog(void)

{
  gameState = ST_SOUND_VOLUME;
  jt_OpenGameDialog(DLG_SOUND_VOLUME,true);
  return;
}


// ===== UpdateVolumeRadios @ 000d001a (CODE 13:0x1a) size=114 purge=4 storage=custom callers=[RunVolumeDialog]
// proto: void UpdateVolumeRadios(Ptr parentFrame)  ret@<VOID>  params@[parentFrame=Stack[0x4]:4]

/* Lisa Pascal: callee pops 4 arg bytes */

void UpdateVolumeRadios(Ptr parentFrame)

{
  if (*(int *)(parentFrame + -2) != 1) {
    jt_SetSoundVol(*(int *)(parentFrame + -2) + -2);
    MacTraps::GetDialogItem
              (curDialog,*(short *)(parentFrame + -2),(short *)(parentFrame + -8),
               (Handle *)(parentFrame + -6),(Rect *)(parentFrame + -0x10));
    MacTraps::SetControlValue(*(ControlHandle *)(parentFrame + -6),1);
    if (*(int *)(parentFrame + -0x12) != 0) {
      MacTraps::GetDialogItem
                (curDialog,*(short *)(parentFrame + -0x12),(short *)(parentFrame + -8),
                 (Handle *)(parentFrame + -6),(Rect *)(parentFrame + -0x10));
      MacTraps::SetControlValue(*(ControlHandle *)(parentFrame + -6),0);
    }
    *(undefined2 *)(parentFrame + -0x12) = *(undefined2 *)(parentFrame + -2);
  }
  return;
}


// ===== RunVolumeDialog @ 000d008c (CODE 13:0x8c) size=64 purge=0 storage=custom callers=[RunState]
// proto: void RunVolumeDialog(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void RunVolumeDialog(void)

{
  DlgVolumeItem itemHit;
  
  jt_GetSoundVol((sword *)&itemHit);
  itemHit = itemHit + VOL_LEVEL_0;
  UpdateVolumeRadios((Ptr)((long)register_SP + -4));
  do {
    MacTraps::ModalDialog((ModalFilterUPP)0x0,(short *)&itemHit);
    UpdateVolumeRadios((Ptr)((long)register_SP + -4));
  } while (itemHit != VOL_OK);
  MacTraps::DisposeDialog(curDialog);
  jt_SetState(ST_MAIN_MENU);
  return;
}


