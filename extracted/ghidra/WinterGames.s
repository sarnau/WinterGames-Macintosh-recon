	.file "WinterGames"
	.section .code1,"ax",@progbits
code1_start:
	.incbin "CODE_1.bin"
	.section .code2,"ax",@progbits
code2_start:
	.incbin "CODE_2.bin"
	.section .code3,"ax",@progbits
code3_start:
	.incbin "CODE_3.bin"
	.section .code4,"ax",@progbits
code4_start:
	.incbin "CODE_4.bin"
	.section .code5,"ax",@progbits
code5_start:
	.incbin "CODE_5.bin"
	.section .code6,"ax",@progbits
code6_start:
	.incbin "CODE_6.bin"
	.section .code7,"ax",@progbits
code7_start:
	.incbin "CODE_7.bin"
	.section .code8,"ax",@progbits
code8_start:
	.incbin "CODE_8.bin"
	.section .code9,"ax",@progbits
code9_start:
	.incbin "CODE_9.bin"
	.section .code10,"ax",@progbits
code10_start:
	.incbin "CODE_10.bin"
	.section .code12,"ax",@progbits
code12_start:
	.incbin "CODE_12.bin"
	.section .code13,"ax",@progbits
code13_start:
	.incbin "CODE_13.bin"
	.section .code14,"ax",@progbits
code14_start:
	.incbin "CODE_14.bin"
	.section .code15,"ax",@progbits
code15_start:
	.incbin "CODE_15.bin"
	.section .code16,"ax",@progbits
code16_start:
	.incbin "CODE_16.bin"
	.section .code17,"ax",@progbits
code17_start:
	.incbin "CODE_17.bin"
	.section .code18,"ax",@progbits
code18_start:
	.incbin "CODE_18.bin"
	.section .code19,"ax",@progbits
code19_start:
	.incbin "CODE_19.bin"
	.section .code20,"ax",@progbits
code20_start:
	.incbin "CODE_20.bin"
	.section .code21,"ax",@progbits
code21_start:
	.incbin "CODE_21.bin"
	.section .code22,"ax",@progbits
code22_start:
	.incbin "CODE_22.bin"
	.section .a5below,"aw",@nobits
a5_globals:
	.space 1202
	.section .a5above,"aw",@progbits
	.globl A5_world
A5_world:
	.space 32
	.short 1
jt___BEGIN_main:
	jmp 0x10000:l
	.short 1
jt_GetAltScreenBase:
	jmp 0x10684:l
	.short 1
jt_LoadPicFile:
	jmp 0x1081c:l
	.short 1
jt_BlockMove:
	jmp 0x10136:l
	.short 1
jt_WaitTicksOrInput:
	jmp 0x107a2:l
	.short 1
jt_CopyAltPageToScreen:
	jmp 0x107fe:l
	.short 1
jt_Create:
	jmp 0x10280:l
	.short 1
jt_Delay:
	jmp 0x10146:l
	.short 1
jt_DisposHandle:
	jmp 0x100fe:l
	.short 1
jt_ClearBothPages:
	jmp 0x108fa:l
	.short 1
jt_FlushVol:
	jmp 0x1025e:l
	.short 1
jt_FSClose:
	jmp 0x10198:l
	.short 1
jt_FSDelete:
	jmp 0x102c4:l
	.short 1
jt_FSOpen:
	jmp 0x1015e:l
	.short 1
jt_FSRead:
	jmp 0x101b4:l
	.short 1
jt_FSWrite:
	jmp 0x101b8:l
	.short 1
jt_GetFInfo:
	jmp 0x10200:l
	.short 1
jt_GetCrsrPin:
	jmp 0x10940:l
	.short 1
jt_GetOSEvent:
	jmp 0x1032e:l
	.short 1
jt_GetSoundVol:
	jmp 0x103c6:l
	.short 1
jt_HLock:
	jmp 0x10108:l
	.short 1
jt_HNoPurge:
	jmp 0x10126:l
	.short 1
jt_HPurge:
	jmp 0x1011c:l
	.short 1
jt_HUnlock:
	jmp 0x10112:l
	.short 1
jt_MaxMem:
	jmp 0x100e2:l
	.short 1
jt_NewHandle:
	jmp 0x100f2:l
	.short 1
jt_NumToString:
	jmp 0x103d2:l
	.short 1
jt_OSEventAvail:
	jmp 0x10312:l
	.short 1
jt_SetFillPattern:
	jmp 0x10772:l
	.short 1
jt_SetFPos:
	jmp 0x102ea:l
	.short 1
jt_SetSoundVol:
	jmp 0x1034a:l
	.short 1
jt_InstallFlipVBL:
	jmp 0x106ea:l
	.short 1
jt_IDIVMOD:
	jmp 0x104b6:l
	.short 1
jt__I_MUL4:
	jmp 0x10470:l
	.short 1
jt___SetPop:
	jmp 0x10626:l
	.short 1
jt___CAT:
	jmp 0x1040c:l
	.short 1
jt___SetDiff:
	jmp 0x105e2:l
	.short 1
jt___SetSingleton:
	jmp 0x10550:l
	.short 1
jt___SetUnion:
	jmp 0x10592:l
	.short 2
jt_Setup:
	jmp 0x2003e:l
	.short 3
jt_StartSoundDriver:
	jmp 0x300ca:l
	.short 3
jt_StopSoundDriver:
	jmp 0x3012c:l
	.short 3
jt_SetSoundTable:
	jmp 0x30000:l
	.short 3
jt_PlaySound:
	jmp 0x3004e:l
	.short 3
jt_StopSound:
	jmp 0x30018:l
	.short 4
jt_ShowAltPage:
	jmp 0x4001e:l
	.short 4
jt_DisposHandleAnyZone:
	jmp 0x400e2:l
	.short 4
jt_DisposPtrAnyZone:
	jmp 0x40100:l
	.short 4
jt_EndOfTurn:
	jmp 0x40956:l
	.short 4
jt_FillPatternBlock:
	jmp 0x40810:l
	.short 4
jt_CloseEventOverlay:
	jmp 0x40d34:l
	.short 4
jt_RunState:
	jmp 0x40c3a:l
	.short 4
jt_GetDetachedResource:
	jmp 0x40130:l
	.short 4
jt_InitActor:
	jmp 0x40dec:l
	.short 4
jt_OpenGameDialog:
	jmp 0x4090e:l
	.short 4
jt_SetState:
	jmp 0x40a46:l
	.short 4
jt_InitGapZone:
	jmp 0x40036:l
	.short 4
jt_GetVEIN:
	jmp 0x402aa:l
	.short 4
jt_BeginTurn:
	jmp 0x40e48:l
	.short 4
jt_ShowMainPage:
	jmp 0x4002a:l
	.short 4
jt_NewHandleGapFirst:
	jmp 0x40078:l
	.short 4
jt_NewPtrGapFirst:
	jmp 0x400a8:l
	.short 4
jt_MemFullDeath:
	jmp 0x4011e:l
	.short 4
jt_RestoreSpriteBackgrounds:
	jmp 0x406aa:l
	.short 4
jt_FormatScore:
	jmp 0x403ee:l
	.short 4
jt_SetMousePos:
	jmp 0x4086c:l
	.short 4
jt_SetCrsrPin:
	jmp 0x4085a:l
	.short 4
jt_DrawScore:
	jmp 0x40532:l
	.short 4
jt_GetSpriteFrame:
	jmp 0x40206:l
	.short 4
jt_WaitForStart:
	jmp 0x40fc6:l
	.short 4
jt_STOPINT:
	jmp 0x40000:l
	.short 4
jt_DisposeSpriteSet:
	jmp 0x40264:l
	.short 4
jt_MoveActor:
	jmp 0x40886:l
	.short 4
jt_DrawSprite:
	jmp 0x406de:l
	.short 4
jt_DrawSpriteSaveUnder:
	jmp 0x4056e:l
	.short 5
jt_OpenEventOverlay:
	jmp 0x501a6:l
	.short 5
jt_LoadSpriteSet:
	jmp 0x5009c:l
	.short 5
jt_SpriteSetHelper:
	jmp 0x500cc:l
	.short 6
jt_StepAnimation:
	jmp 0x60084:l
	.short 6
jt_CurrentAnimFrame:
	jmp 0x601dc:l
	.short 6
jt_LoadLIMT:
	jmp 0x60254:l
	.short 6
jt_SelectLIMTSegment:
	jmp 0x60218:l
	.short 6
jt_GroundHeightAt:
	jmp 0x6029e:l
	.short 6
jt_SetAnimation:
	jmp 0x6003a:l
	.short 6
jt_ReleaseLIMT:
	jmp 0x60288:l
	.short 7
jt_ISKATE:
	jmp 0x7059e:l
	.short 7
jt_TSKATE:
	jmp 0x712dc:l
	.short 8
jt_BobsledMain:
	jmp 0x80abe:l
	.short 9
jt_ShowJudgesScores:
	jmp 0x9002c:l
	.short 10
jt_ResetMouseStick:
	jmp 0xa0040:l
	.short 10
jt_ReadMouseStick:
	jmp 0xa0064:l
	.short 10
jt_PinMouseAroundCenter:
	jmp 0xa0000:l
	.short 12
jt_RunEventSelect:
	jmp 0xc008c:l
	.short 12
jt_EnterEventSelect:
	jmp 0xc0000:l
	.short 12
jt_StartCompetition:
	jmp 0xc001a:l
	.short 13
jt_EnterVolumeDialog:
	jmp 0xd0000:l
	.short 13
jt_RunVolumeDialog:
	jmp 0xd008c:l
	.short 14
jt_HotDogInit:
	jmp 0xe0000:l
	.short 14
jt_HotDogMain:
	jmp 0xe075c:l
	.short 15
jt_BiathlonInit:
	jmp 0xf0000:l
	.short 15
jt_BiathlonMain:
	jmp 0xf0e54:l
	.short 16
jt_BobsledInit:
	jmp 0x100000:l
	.short 17
jt_SkiJumpInit:
	jmp 0x110000:l
	.short 17
jt_SkiJumpMain:
	jmp 0x110b2c:l
	.short 18
jt_OpeningInit:
	jmp 0x120000:l
	.short 18
jt_OpeningMain:
	jmp 0x1206f4:l
	.short 19
jt_EnterRegistration:
	jmp 0x130000:l
	.short 19
jt_RunRegistration:
	jmp 0x130186:l
	.short 20
jt_CloseRecordsFile:
	jmp 0x140000:l
	.short 20
jt_OpenRecordsFile:
	jmp 0x140062:l
	.short 20
jt_DrawRecordLine:
	jmp 0x140172:l
	.short 21
jt_CheckWorldRecords:
	jmp 0x150000:l
	.short 21
jt_ComputeMedalStandings:
	jmp 0x1501bc:l
	.short 21
jt_RunResultsDialog:
	jmp 0x15026c:l
	.short 22
jt_EnterWorldRecords:
	jmp 0x160000:l
	.short 22
jt_RunWorldRecords:
	jmp 0x160078:l
	.section .lowmem,"aw",@nobits
	.space 0x1000
	.globl __BEGIN_main
	.type __BEGIN_main,@function
	.set __BEGIN_main, 0x10000
	.globl Main
	.type Main,@function
	.set Main, 0x10004
	.globl MaxMem
	.type MaxMem,@function
	.set MaxMem, 0x100e2
	.globl NewHandle
	.type NewHandle,@function
	.set NewHandle, 0x100f2
	.globl DisposHandle
	.type DisposHandle,@function
	.set DisposHandle, 0x100fe
	.globl HLock
	.type HLock,@function
	.set HLock, 0x10108
	.globl HUnlock
	.type HUnlock,@function
	.set HUnlock, 0x10112
	.globl HPurge
	.type HPurge,@function
	.set HPurge, 0x1011c
	.globl HNoPurge
	.type HNoPurge,@function
	.set HNoPurge, 0x10126
	.globl MoreMasters
	.type MoreMasters,@function
	.set MoreMasters, 0x10130
	.globl BlockMove
	.type BlockMove,@function
	.set BlockMove, 0x10136
	.globl Delay
	.type Delay,@function
	.set Delay, 0x10146
	.globl RebootViaROM
	.type RebootViaROM,@function
	.set RebootViaROM, 0x10154
	.globl FSOpen
	.type FSOpen,@function
	.set FSOpen, 0x1015e
	.globl FSClose
	.type FSClose,@function
	.set FSClose, 0x10198
	.globl FSRead
	.type FSRead,@function
	.set FSRead, 0x101b4
	.globl FSWrite
	.type FSWrite,@function
	.set FSWrite, 0x101b8
	.globl GetFInfo
	.type GetFInfo,@function
	.set GetFInfo, 0x10200
	.globl Eject
	.type Eject,@function
	.set Eject, 0x1023c
	.globl FlushVol
	.type FlushVol,@function
	.set FlushVol, 0x1025e
	.globl Create
	.type Create,@function
	.set Create, 0x10280
	.globl FSDelete
	.type FSDelete,@function
	.set FSDelete, 0x102c4
	.globl SetFPos
	.type SetFPos,@function
	.set SetFPos, 0x102ea
	.globl OSEventAvail
	.type OSEventAvail,@function
	.set OSEventAvail, 0x10312
	.globl GetOSEvent
	.type GetOSEvent,@function
	.set GetOSEvent, 0x1032e
	.globl SetSoundVol
	.type SetSoundVol,@function
	.set SetSoundVol, 0x1034a
	.globl GetSoundVol
	.type GetSoundVol,@function
	.set GetSoundVol, 0x103c6
	.globl NumToString
	.type NumToString,@function
	.set NumToString, 0x103d2
	.globl __CAT
	.type __CAT,@function
	.set __CAT, 0x1040c
	.globl _I_MUL4
	.type _I_MUL4,@function
	.set _I_MUL4, 0x10470
	.globl IDIVMOD
	.type IDIVMOD,@function
	.set IDIVMOD, 0x104b6
	.globl __SetSingleton
	.type __SetSingleton,@function
	.set __SetSingleton, 0x10550
	.globl __SetUnion
	.type __SetUnion,@function
	.set __SetUnion, 0x10592
	.globl __SetDiff
	.type __SetDiff,@function
	.set __SetDiff, 0x105e2
	.globl __SetPop
	.type __SetPop,@function
	.set __SetPop, 0x10626
	.globl _INITHEAP
	.type _INITHEAP,@function
	.set _INITHEAP, 0x1065a
	.globl GetAltScreenBase
	.type GetAltScreenBase,@function
	.set GetAltScreenBase, 0x10684
	.globl EnsureAltScreen
	.type EnsureAltScreen,@function
	.set EnsureAltScreen, 0x10692
	.globl InstallFlipVBL
	.type InstallFlipVBL,@function
	.set InstallFlipVBL, 0x106ea
	.globl SetFillPattern
	.type SetFillPattern,@function
	.set SetFillPattern, 0x10772
	.globl GetPicBytesProc
	.type GetPicBytesProc,@function
	.set GetPicBytesProc, 0x10782
	.globl WaitTicksOrInput
	.type WaitTicksOrInput,@function
	.set WaitTicksOrInput, 0x107a2
	.globl CopyAltPageToScreen
	.type CopyAltPageToScreen,@function
	.set CopyAltPageToScreen, 0x107fe
	.globl LoadPicFile
	.type LoadPicFile,@function
	.set LoadPicFile, 0x1081c
	.globl ClearBothPages
	.type ClearBothPages,@function
	.set ClearBothPages, 0x108fa
	.globl GetCrsrPin
	.type GetCrsrPin,@function
	.set GetCrsrPin, 0x10940
	.globl SETUPINT
	.type SETUPINT,@function
	.set SETUPINT, 0x20000
	.globl Setup
	.type Setup,@function
	.set Setup, 0x2003e
	.globl StartPageFlipper
	.type StartPageFlipper,@function
	.set StartPageFlipper, 0x200ca
	.globl ResetWMgrPort
	.type ResetWMgrPort,@function
	.set ResetWMgrPort, 0x200f4
	.globl SetSoundTable
	.type SetSoundTable,@function
	.set SetSoundTable, 0x30000
	.globl StopSound
	.type StopSound,@function
	.set StopSound, 0x30018
	.globl PlaySound
	.type PlaySound,@function
	.set PlaySound, 0x3004e
	.globl StartSoundDriver
	.type StartSoundDriver,@function
	.set StartSoundDriver, 0x300ca
	.globl StopSoundDriver
	.type StopSoundDriver,@function
	.set StopSoundDriver, 0x3012c
	.globl SoundVBLEngine
	.type SoundVBLEngine,@function
	.set SoundVBLEngine, 0x302ba
	.globl STOPINT
	.type STOPINT,@function
	.set STOPINT, 0x40000
	.globl ShowAltPage
	.type ShowAltPage,@function
	.set ShowAltPage, 0x4001e
	.globl ShowMainPage
	.type ShowMainPage,@function
	.set ShowMainPage, 0x4002a
	.globl InitGapZone
	.type InitGapZone,@function
	.set InitGapZone, 0x40036
	.globl NewHandleGapFirst
	.type NewHandleGapFirst,@function
	.set NewHandleGapFirst, 0x40078
	.globl NewPtrGapFirst
	.type NewPtrGapFirst,@function
	.set NewPtrGapFirst, 0x400a8
	.globl DisposHandleAnyZone
	.type DisposHandleAnyZone,@function
	.set DisposHandleAnyZone, 0x400e2
	.globl DisposPtrAnyZone
	.type DisposPtrAnyZone,@function
	.set DisposPtrAnyZone, 0x40100
	.globl MemFullDeath
	.type MemFullDeath,@function
	.set MemFullDeath, 0x4011e
	.globl GetDetachedResource
	.type GetDetachedResource,@function
	.set GetDetachedResource, 0x40130
	.globl UnpackSpriteFrame
	.type UnpackSpriteFrame,@function
	.set UnpackSpriteFrame, 0x40172
	.globl GetSpriteFrame
	.type GetSpriteFrame,@function
	.set GetSpriteFrame, 0x40206
	.globl DisposeSpriteSet
	.type DisposeSpriteSet,@function
	.set DisposeSpriteSet, 0x40264
	.globl GetVEIN
	.type GetVEIN,@function
	.set GetVEIN, 0x402aa
	.globl ReleaseAllVEIN
	.type ReleaseAllVEIN,@function
	.set ReleaseAllVEIN, 0x402dc
	.globl AppendChar
	.type AppendChar,@function
	.set AppendChar, 0x4032e
	.globl AppendDigit
	.type AppendDigit,@function
	.set AppendDigit, 0x40378
	.globl Append2Digits
	.type Append2Digits,@function
	.set Append2Digits, 0x40396
	.globl FormatScore
	.type FormatScore,@function
	.set FormatScore, 0x403ee
	.globl DrawScore
	.type DrawScore,@function
	.set DrawScore, 0x40532
	.globl DrawSpriteSaveUnder
	.type DrawSpriteSaveUnder,@function
	.set DrawSpriteSaveUnder, 0x4056e
	.globl RestoreSpriteBackgrounds
	.type RestoreSpriteBackgrounds,@function
	.set RestoreSpriteBackgrounds, 0x406aa
	.globl DrawSprite
	.type DrawSprite,@function
	.set DrawSprite, 0x406de
	.globl FillPatternBlock
	.type FillPatternBlock,@function
	.set FillPatternBlock, 0x40810
	.globl SetCrsrPin
	.type SetCrsrPin,@function
	.set SetCrsrPin, 0x4085a
	.globl SetMousePos
	.type SetMousePos,@function
	.set SetMousePos, 0x4086c
	.globl MoveActor
	.type MoveActor,@function
	.set MoveActor, 0x40886
	.globl OpenGameDialog
	.type OpenGameDialog,@function
	.set OpenGameDialog, 0x4090e
	.globl EndOfTurn
	.type EndOfTurn,@function
	.set EndOfTurn, 0x40956
	.globl EnterMainMenu
	.type EnterMainMenu,@function
	.set EnterMainMenu, 0x40a2e
	.globl SetState
	.type SetState,@function
	.set SetState, 0x40a46
	.globl RunMainMenu
	.type RunMainMenu,@function
	.set RunMainMenu, 0x40b16
	.globl RunSequencer
	.type RunSequencer,@function
	.set RunSequencer, 0x40bb4
	.globl RunState
	.type RunState,@function
	.set RunState, 0x40c3a
	.globl CloseEventOverlay
	.type CloseEventOverlay,@function
	.set CloseEventOverlay, 0x40d34
	.globl InitActor
	.type InitActor,@function
	.set InitActor, 0x40dec
	.globl BeginTurn
	.type BeginTurn,@function
	.set BeginTurn, 0x40e48
	.globl WaitForStart
	.type WaitForStart,@function
	.set WaitForStart, 0x40fc6
	.globl LoadIndexedResSet
	.type LoadIndexedResSet,@function
	.set LoadIndexedResSet, 0x50000
	.globl LoadSpriteSet
	.type LoadSpriteSet,@function
	.set LoadSpriteSet, 0x5009c
	.globl SpriteSetHelper
	.type SpriteSetHelper,@function
	.set SpriteSetHelper, 0x500cc
	.globl CountSpriteFrames
	.type CountSpriteFrames,@function
	.set CountSpriteFrames, 0x50118
	.globl SpriteSetHelper2
	.type SpriteSetHelper2,@function
	.set SpriteSetHelper2, 0x5013c
	.globl LoadAnimSet
	.type LoadAnimSet,@function
	.set LoadAnimSet, 0x5017c
	.globl OpenEventOverlay
	.type OpenEventOverlay,@function
	.set OpenEventOverlay, 0x501a6
	.globl SetAnimation
	.type SetAnimation,@function
	.set SetAnimation, 0x6003a
	.globl StepAnimation
	.type StepAnimation,@function
	.set StepAnimation, 0x60084
	.globl CurrentAnimFrame
	.type CurrentAnimFrame,@function
	.set CurrentAnimFrame, 0x601dc
	.globl SelectLIMTSegment
	.type SelectLIMTSegment,@function
	.set SelectLIMTSegment, 0x60218
	.globl LoadLIMT
	.type LoadLIMT,@function
	.set LoadLIMT, 0x60254
	.globl ReleaseLIMT
	.type ReleaseLIMT,@function
	.set ReleaseLIMT, 0x60288
	.globl GroundHeightAt
	.type GroundHeightAt,@function
	.set GroundHeightAt, 0x6029e
	.globl UNOFFS
	.type UNOFFS,@function
	.set UNOFFS, 0x70000
	.globl ISKATE
	.type ISKATE,@function
	.set ISKATE, 0x7059e
	.globl SHOWTIME
	.type SHOWTIME,@function
	.set SHOWTIME, 0x70660
	.globl PREACTION
	.type PREACTION,@function
	.set PREACTION, 0x706d2
	.globl FINSKATE
	.type FINSKATE,@function
	.set FINSKATE, 0x707be
	.globl SHOWMAN
	.type SHOWMAN,@function
	.set SHOWMAN, 0x70812
	.globl CALCJEND
	.type CALCJEND,@function
	.set CALCJEND, 0x70ab8
	.globl PROCJUMP
	.type PROCJUMP,@function
	.set PROCJUMP, 0x70b4c
	.globl CHECKJ0
	.type CHECKJ0,@function
	.set CHECKJ0, 0x70ba0
	.globl GETJOY
	.type GETJOY,@function
	.set GETJOY, 0x70c4c
	.globl CHECKJOY
	.type CHECKJOY,@function
	.set CHECKJOY, 0x70d56
	.globl SETPTRS
	.type SETPTRS,@function
	.set SETPTRS, 0x70dd0
	.globl SEQUENCE
	.type SEQUENCE,@function
	.set SEQUENCE, 0x70f7e
	.globl SCORING
	.type SCORING,@function
	.set SCORING, 0x71064
	.globl DOTIMER
	.type DOTIMER,@function
	.set DOTIMER, 0x711fa
	.globl ACTIONLOOP
	.type ACTIONLOOP,@function
	.set ACTIONLOOP, 0x71292
	.globl TSKATE
	.type TSKATE,@function
	.set TSKATE, 0x712dc
	.globl BobsledCleanup
	.type BobsledCleanup,@function
	.set BobsledCleanup, 0x80196
	.globl BobsledDrawHUD
	.type BobsledDrawHUD,@function
	.set BobsledDrawHUD, 0x80220
	.globl BobsledDrawFrame
	.type BobsledDrawFrame,@function
	.set BobsledDrawFrame, 0x80296
	.globl BobsledReadInput
	.type BobsledReadInput,@function
	.set BobsledReadInput, 0x8050c
	.globl BobsledTrackSection
	.type BobsledTrackSection,@function
	.set BobsledTrackSection, 0x80760
	.globl BobsledPlayRun
	.type BobsledPlayRun,@function
	.set BobsledPlayRun, 0x808da
	.globl BobsledRun
	.type BobsledRun,@function
	.set BobsledRun, 0x80a2c
	.globl BobsledMain
	.type BobsledMain,@function
	.set BobsledMain, 0x80abe
	.globl DrawStringAt
	.type DrawStringAt,@function
	.set DrawStringAt, 0x90000
	.globl ShowJudgesScores
	.type ShowJudgesScores,@function
	.set ShowJudgesScores, 0x9002c
	.globl PinMouseAroundCenter
	.type PinMouseAroundCenter,@function
	.set PinMouseAroundCenter, 0xa0000
	.globl ResetMouseStick
	.type ResetMouseStick,@function
	.set ResetMouseStick, 0xa0040
	.globl ReadMouseStick
	.type ReadMouseStick,@function
	.set ReadMouseStick, 0xa0064
	.globl EnterEventSelect
	.type EnterEventSelect,@function
	.set EnterEventSelect, 0xc0000
	.globl StartCompetition
	.type StartCompetition,@function
	.set StartCompetition, 0xc001a
	.globl RunEventSelect
	.type RunEventSelect,@function
	.set RunEventSelect, 0xc008c
	.globl EnterVolumeDialog
	.type EnterVolumeDialog,@function
	.set EnterVolumeDialog, 0xd0000
	.globl UpdateVolumeRadios
	.type UpdateVolumeRadios,@function
	.set UpdateVolumeRadios, 0xd001a
	.globl RunVolumeDialog
	.type RunVolumeDialog,@function
	.set RunVolumeDialog, 0xd008c
	.globl HotDogInit
	.type HotDogInit,@function
	.set HotDogInit, 0xe0000
	.globl HotDogCleanup
	.type HotDogCleanup,@function
	.set HotDogCleanup, 0xe003c
	.globl HotDogDrawFrame
	.type HotDogDrawFrame,@function
	.set HotDogDrawFrame, 0xe0054
	.globl HotDogReadKeys
	.type HotDogReadKeys,@function
	.set HotDogReadKeys, 0xe0214
	.globl HotDogPhysics
	.type HotDogPhysics,@function
	.set HotDogPhysics, 0xe033a
	.globl HotDogSetupRun
	.type HotDogSetupRun,@function
	.set HotDogSetupRun, 0xe053c
	.globl HotDogPlayRun
	.type HotDogPlayRun,@function
	.set HotDogPlayRun, 0xe05a8
	.globl HotDogScore
	.type HotDogScore,@function
	.set HotDogScore, 0xe0614
	.globl HotDogMain
	.type HotDogMain,@function
	.set HotDogMain, 0xe075c
	.globl BiathlonInit
	.type BiathlonInit,@function
	.set BiathlonInit, 0xf0000
	.globl BiathlonCleanup
	.type BiathlonCleanup,@function
	.set BiathlonCleanup, 0xf004a
	.globl BiathlonDrawHUD
	.type BiathlonDrawHUD,@function
	.set BiathlonDrawHUD, 0xf031a
	.globl BiathlonShooting
	.type BiathlonShooting,@function
	.set BiathlonShooting, 0xf05d2
	.globl BiathlonLoadSection
	.type BiathlonLoadSection,@function
	.set BiathlonLoadSection, 0xf0840
	.globl BiathlonSkiSection
	.type BiathlonSkiSection,@function
	.set BiathlonSkiSection, 0xf0b0e
	.globl BiathlonScore
	.type BiathlonScore,@function
	.set BiathlonScore, 0xf0c60
	.globl BiathlonMain
	.type BiathlonMain,@function
	.set BiathlonMain, 0xf0e54
	.globl BobsledInit
	.type BobsledInit,@function
	.set BobsledInit, 0x100000
	.globl SkiJumpInit
	.type SkiJumpInit,@function
	.set SkiJumpInit, 0x110000
	.globl SkiJumpCleanup
	.type SkiJumpCleanup,@function
	.set SkiJumpCleanup, 0x110058
	.globl SkiJumpDrawFrame
	.type SkiJumpDrawFrame,@function
	.set SkiJumpDrawFrame, 0x110088
	.globl SkiJumpShowHill
	.type SkiJumpShowHill,@function
	.set SkiJumpShowHill, 0x110296
	.globl SkiJumpFlightView
	.type SkiJumpFlightView,@function
	.set SkiJumpFlightView, 0x11030e
	.globl SkiJumpPlay
	.type SkiJumpPlay,@function
	.set SkiJumpPlay, 0x1108fa
	.globl SkiJumpScore
	.type SkiJumpScore,@function
	.set SkiJumpScore, 0x110936
	.globl SkiJumpMain
	.type SkiJumpMain,@function
	.set SkiJumpMain, 0x110b2c
	.globl OpeningInit
	.type OpeningInit,@function
	.set OpeningInit, 0x120000
	.globl OpeningCleanup
	.type OpeningCleanup,@function
	.set OpeningCleanup, 0x1201f2
	.globl OpeningParade
	.type OpeningParade,@function
	.set OpeningParade, 0x120246
	.globl OpeningMain
	.type OpeningMain,@function
	.set OpeningMain, 0x1206f4
	.globl EnterRegistration
	.type EnterRegistration,@function
	.set EnterRegistration, 0x130000
	.globl RunRegistration
	.type RunRegistration,@function
	.set RunRegistration, 0x130186
	.globl CloseRecordsFile
	.type CloseRecordsFile,@function
	.set CloseRecordsFile, 0x140000
	.globl OpenRecordsFile
	.type OpenRecordsFile,@function
	.set OpenRecordsFile, 0x140062
	.globl DrawStringInField
	.type DrawStringInField,@function
	.set DrawStringInField, 0x140136
	.globl DrawRecordLine
	.type DrawRecordLine,@function
	.set DrawRecordLine, 0x140172
	.globl CheckWorldRecords
	.type CheckWorldRecords,@function
	.set CheckWorldRecords, 0x150000
	.globl ComputeMedalStandings
	.type ComputeMedalStandings,@function
	.set ComputeMedalStandings, 0x1501bc
	.globl RunResultsDialog
	.type RunResultsDialog,@function
	.set RunResultsDialog, 0x15026c
	.globl EnterWorldRecords
	.type EnterWorldRecords,@function
	.set EnterWorldRecords, 0x160000
	.globl RunWorldRecords
	.type RunWorldRecords,@function
	.set RunWorldRecords, 0x160078
	.globl Ticks
	.set Ticks, 0x16a
	.globl MemTop
	.set MemTop, 0x108
	.globl BufPtr
	.set BufPtr, 0x10c
	.globl HeapEnd
	.set HeapEnd, 0x114
	.globl TheZone
	.set TheZone, 0x118
	.globl ApplLimit
	.set ApplLimit, 0x130
	.globl SysZone
	.set SysZone, 0x2a6
	.globl ApplZone
	.set ApplZone, 0x2aa
	.globl ROMBase
	.set ROMBase, 0x2ae
	.globl RAMBase
	.set RAMBase, 0x2b2
	.globl SoundPtr
	.set SoundPtr, 0x262
	.globl SoundBase
	.set SoundBase, 0x266
	.globl SdVolume
	.set SdVolume, 0x260
	.globl SoundActive
	.set SoundActive, 0x27e
	.globl SoundLevel
	.set SoundLevel, 0x27f
	.globl CurPitch
	.set CurPitch, 0x280
	.globl ScrnBase
	.set ScrnBase, 0x824
	.globl MBState
	.set MBState, 0x172
	.globl KeyMap
	.set KeyMap, 0x174
	.globl Time
	.set Time, 0x20c
	.globl VIA
	.set VIA, 0x1d4
	.globl SCCRd
	.set SCCRd, 0x1d8
	.globl SCCWr
	.set SCCWr, 0x1dc
	.globl IWM
	.set IWM, 0x1e0
	.globl SysEvtMask
	.set SysEvtMask, 0x144
	.globl EventQueue
	.set EventQueue, 0x14a
	.globl VBLQueue
	.set VBLQueue, 0x160
	.globl DrvQHdr
	.set DrvQHdr, 0x308
	.globl VCBQHdr
	.set VCBQHdr, 0x356
	.globl DefVCBPtr
	.set DefVCBPtr, 0x352
	.globl FSQHdr
	.set FSQHdr, 0x360
	.globl WWExist
	.set WWExist, 0x8f2
	.globl QDExist
	.set QDExist, 0x8f3
	.globl CurrentA5
	.set CurrentA5, 0x904
	.globl CurStackBase
	.set CurStackBase, 0x908
	.globl CurApName
	.set CurApName, 0x910
	.globl CurApRefNum
	.set CurApRefNum, 0x900
	.globl CurPageOption
	.set CurPageOption, 0x936
	.globl CurJTOffset
	.set CurJTOffset, 0x934
	.globl TopMapHndl
	.set TopMapHndl, 0xa50
	.globl CurMap
	.set CurMap, 0xa5a
	.globl ResLoad
	.set ResLoad, 0xa5e
	.globl ResErr
	.set ResErr, 0xa60
	.globl AppParmHandle
	.set AppParmHandle, 0xaec
	.globl WindowList
	.set WindowList, 0x9d6
	.globl WMgrPort
	.set WMgrPort, 0x9de
	.globl GrayRgn
	.set GrayRgn, 0x9ee
	.globl MenuList
	.set MenuList, 0xa1c
	.globl DragHook
	.set DragHook, 0x9f6
	.globl JIODone
	.set JIODone, 0x8fc
	.globl Lo3Bytes
	.set Lo3Bytes, 0x31a
	.globl MinusOne
	.set MinusOne, 0xa06
	.globl OneOne
	.set OneOne, 0xa02
	.globl ScrHRes
	.set ScrHRes, 0x104
	.globl ScrVRes
	.set ScrVRes, 0x102
	.globl ScreenRow
	.set ScreenRow, 0x106
	.globl MouseMask
	.set MouseMask, 0x8d6
	.globl MTemp
	.set MTemp, 0x828
	.globl RawMouse
	.set RawMouse, 0x82c
	.globl Mouse
	.set Mouse, 0x830
	.globl CrsrRect
	.set CrsrRect, 0x83c
	.globl TheCrsr
	.set TheCrsr, 0x844
	.globl CrsrVis
	.set CrsrVis, 0x8cc
	.globl CrsrBusy
	.set CrsrBusy, 0x8cd
	.globl SPVolCtl
	.set SPVolCtl, 0x208
