// ===== PinMouseAroundCenter @ 000a0000 (CODE 10:0x0) size=64 purge=4 storage=custom callers=[BobsledRun, ResetMouseStick]
// proto: void PinMouseAroundCenter(sword halfWidth, sword halfHeight)  ret@<VOID>  params@[halfWidth=Stack[0x6]:2, halfHeight=Stack[0x4]:2]

/* Lisa Pascal: callee pops 4 arg bytes */

void PinMouseAroundCenter(sword halfWidth,sword halfHeight)

{
  Rect pinRect;
  
  MacTraps::SetRect(&pinRect,0x100 - halfWidth,0xaa - halfHeight,halfWidth + 0x100,halfHeight + 0xaa
                   );
  jt_SetCrsrPin(&pinRect);
  return;
}


// ===== ResetMouseStick @ 000a0040 (CODE 10:0x40) size=36 purge=0 storage=custom callers=[BiathlonLoadSection, BobsledRun, SkiJumpFlightView, SkiJumpLatchStickDir]
// proto: void ResetMouseStick(void)  ret@<VOID>

/* Lisa Pascal: callee pops 0 arg bytes */

void ResetMouseStick(void)

{
  PinMouseAroundCenter(0x28,0x28);
  jt_SetMousePos((Point)0xaa0100);
  lastStickDir = STICK_NONE;
  return;
}


// ===== ReadMouseStick @ 000a0064 (CODE 10:0x64) size=242 purge=0 storage=custom callers=[BiathlonSkiSection, SkiJumpStepPhase]
// proto: MouseStickDir ReadMouseStick(void)  ret@Stack[0x4]:1

/* Lisa Pascal: callee pops 0 arg bytes, result slot (1 bytes) at A6+8 */

MouseStickDir ReadMouseStick(void)

{
  int absDy;
  int absDx;
  MouseStickDir dir;
  MouseStickDir in_stack_00000004;
  bool bVar1;
  undefined1 uVar2;
  Point mouse;
  char buttonDown;
  int dx;
  int dy;
  
  bVar1 = jt_GetOSEvent(EVMASK_EVERY,&theEvent);
  if (((bVar1) && ((theEvent.modifiers & 0x100U) != 0)) && ((theEvent.message & 0xffU) == 0x2e)) {
    eventDone = '\x01';
  }
  bVar1 = false;
  MacTraps::GetMouse(&mouse);
  dx = mouse.h + -0x100;
  dy = mouse.v + -0xaa;
  absDx = dx;
  if (dx < 0) {
    absDx = -dx;
  }
  absDy = dy;
  if (dy < 0) {
    absDy = -dy;
  }
  if ((absDx < 0x21) && (absDy < 0x21 && absDx < 0x21)) {
    in_stack_00000004 = STICK_NONE;
  }
  else {
    bVar1 = true;
    if (absDy < absDx) {
      if (dx < 1) {
        dir = STICK_LEFT;
      }
      else {
        dir = STICK_RIGHT;
      }
    }
    else if (dy < 1) {
      dir = STICK_UP;
    }
    else {
      dir = STICK_DOWN;
    }
    if (dir != lastStickDir) {
      lastStickDir = dir;
      in_stack_00000004 = dir;
    }
  }
  uVar2 = 0;
  MacTraps::Button();
  buttonDown = __pascal_result(uVar2);
  if (buttonDown != '\0') {
    in_stack_00000004 = STICK_NONE;
    bVar1 = true;
  }
  if (bVar1) {
    jt_SetMousePos((Point)0xaa0100);
  }
  return in_stack_00000004;
}


