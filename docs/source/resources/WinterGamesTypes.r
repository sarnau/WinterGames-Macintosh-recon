/*
 *  WinterGamesTypes.r - Rez templates for the resources of Winter Games (Epyx, Macintosh, 1985)
 *  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon
 *
 *  Every resource of the game's files apart from the code is written in Rez in this folder,
 *  one source per file. tools/rez_game.py compiles them with Apple's Rez and lays out each
 *  resource fork as the game's disk holds it (tools/link/rsrc_layout.json); all eight come out
 *  byte for byte. The formats are described in docs/animation_formats.md, docs/sound.md and
 *  docs/disk_and_files.md; the code that reads each type is named there.
 */

#define DLOG_RezTemplateVersion 0       /* the 1985 DLOG: no window-position word at the end */
#include <Carbon/Carbon.r>              /* Apple's DLOG, DITL, BNDL, FREF and ICN# */


/* epyx 0: the application's signature resource; its text is the build date and the programmer. */
type 'epyx' {
    pstring;
};


/* SndT: a sound bank, played by the sound driver in CODE 3 (docs/sound.md). A table of entry
   words, then the byte-code streams. Play(n) starts entry n & 31. An entry is MUSIC + offset,
   four-tone music (records n1 n2 n3 duration), or EFFECT + offset, one voice of the game's own
   synthesizer. Offsets count from the start of the resource; CALL takes one too. */
#define MUSIC   0x8000
#define EFFECT  0x0000

type 'SndT' {
    array Entries {
        unsigned hex integer;
    };
    hex string;                         /* the streams */
};


/* SPIN: a sprite list. The index in the list is the frame number the animations use
   (GetSprite, CODE 4:0x206). */
type 'SPIN' {
    integer = $$CountOf(Sprites);
    array Sprites {
        integer;                        /* SPat id */
    };
};

/* ANIN: an animation list. The index in the list is the animation number SetAnimation takes
   (CODE 6:0x3a). */
type 'ANIN' {
    integer = $$CountOf(Series);
    array Series {
        integer;                        /* ASer id */
    };
};


/* ASer: an animation series, stepped by StepAnimation (CODE 6:0x84). The steps are frame
   numbers (SPIN indexes), or with 'pairs' (frame, ticks) pairs. A negative step is a jump: the
   cursor moves back by that many bytes; -1 (-2 with pairs) holds the previous step. */
type 'ASer' {
    bitstring[1] frames, pairs;         /* 0x80: (frame, ticks) pairs, else the delay below */
    bitstring[3] = 0;
    bitstring[1] noPingPong, pingPong;  /* 0x08: reverse at either end */
    bitstring[1] noWrap, wrap;          /* 0x04: go round at either end */
    bitstring[1] noBackward, backward;  /* 0x02 */
    bitstring[1] noForward, forward;    /* 0x01; with neither, the event code sets the cursor */
    unsigned byte;                      /* delay in ticks, without pairs */
    integer = $$CountOf(Steps) - 1;     /* index of the last step */
    array Steps {
        byte;
    };
};


/* VEIN: a motion record, copied into an object by LoadVEIN (CODE 4:0x2aa) and moved by
   MoveActor (CODE 4:0x886). The X axis, then the Y axis, each seven 16.16 Fixed values, each
   written as its integer part and its fraction in 1/65536. pos's integer part is the pixel
   coordinate; for Y, pmax is replaced every frame by the LIMT floor. */
type 'VEIN' {
    integer; unsigned hex integer;      /* x.accel: added to x.vel every frame */
    integer; unsigned hex integer;      /* x.vel: kept within vmin..vmax */
    integer; unsigned hex integer;      /* x.vmin */
    integer; unsigned hex integer;      /* x.vmax */
    integer; unsigned hex integer;      /* x.pos: x.vel added every frame, kept within pmin..pmax */
    integer; unsigned hex integer;      /* x.pmin */
    integer; unsigned hex integer;      /* x.pmax */
    integer; unsigned hex integer;      /* y.accel */
    integer; unsigned hex integer;      /* y.vel */
    integer; unsigned hex integer;      /* y.vmin */
    integer; unsigned hex integer;      /* y.vmax */
    integer; unsigned hex integer;      /* y.pos */
    integer; unsigned hex integer;      /* y.pmin */
    integer; unsigned hex integer;      /* y.pmax */
};


/* LIMT: a floor line (CODE 6:0x29e): points, x ascending. There is no count; the code moves on
   to the next point while the actor is past it. A step is two points 1 pixel apart. */
type 'LIMT' {
    array Points {
        integer;                        /* y */
        integer;                        /* x */
    };
};


/* ManT: the Opening flag bearer's step, by animation cursor (CODE 18:0x3b2): signed pixels the
   runner moves left when the cursor leaves that step. Only the first 24 bytes are read. */
type 'ManT' {
    array Steps {
        byte;
    };
};


/* Sect: the Biathlon course (CODE 15:0x864), one terrain type per screen. */
type 'Sect' {
    integer = $$CountOf(Sections) - 1;  /* index of the last section */
    array Sections {
        integer flat, uphill, downhill, shootingRange;
    };
};


/* Trak: the Bobsled course (CODE 8:0x66e): parts in order, each repeated. The part type picks
   Part 500 + type. */
type 'Trak' {
    array Course {
        byte finish, straight, bridgeStraight, curvePos, curveNeg;
        byte;                           /* repeat count */
    };
};

/* Part: one Bobsled part type, a series of frames of the chute view. */
type 'Part' {
    array Frames {
        byte;                           /* picA: index into SPIN 501 */
        byte;                           /* picB: index into SPIN 502 */
        byte;                           /* severity of the curve, -2..+2 */
        fill byte;
    };
};

/* Sled: the sled's positions across the chute (CODE 8). Column 4 is also the steering gain. */
type 'Sled' {
    integer;                            /* centre index */
    integer;                            /* maximum index */
    array Positions {
        byte;                           /* dx */
        byte;                           /* dy */
        byte;                           /* frame */
        byte;                           /* steering gain */
    };
};


/* SPat: a sprite (GetSprite, CODE 4:0x206). An image plane, then a mask plane, each
   rowBytes x height, rowBytes = 2 x the width in words. 'packed': both planes are one PackBits
   stream, unpacked before each draw. Some sprites hold only the image plane. In the pictures
   beside the data, # is black, . white and a blank is transparent (only the image plane: # is
   black, . white). */
type 'SPat' {
    integer;                            /* hot spot x: added to the object's position */
    integer;                            /* hot spot y */
    bitstring[1] raw, packed;
    bitstring[15];                      /* width in 16-bit words */
    integer;                            /* height in rows */
    hex string;                         /* the planes */
};


/* PICT 301..318: the flags, QuickDraw pictures of version 1, here with their opcodes by name.
   Each PackBits row is a pstring: the count byte, then the packed bytes. */
type 'PICT' (301:318) {
    unsigned integer = picEnd >> 3;     /* picSize */
    rect;                               /* picFrame */
    array OpCodes {
        switch {
        case Version:
            key byte = $11;
            byte;
        case ShortComment:
            key byte = $A0;
            integer picDwgBeg = 130, picDwgEnd = 131, picBitBeg = 142, picBitEnd = 143;
        case ClipRgn:
            key byte = $01;
            integer = 10;               /* a rectangular region */
            rect;
        case PackBitsRect:
            key byte = $98;
            unsigned integer;           /* rowBytes */
            rect;                       /* bounds */
            rect;                       /* srcRect */
            rect;                       /* dstRect */
            integer srcCopy, srcOr, srcXor, srcBic;
            array Rows {
                pstring;
            };
        case EndOfPicture:
            key byte = $FF;
        };
    };
    picEnd:
};
