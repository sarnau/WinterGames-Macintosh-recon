/*
 *  WinterGames.r - the resources of the file "WinterGames" on the Winter Games disk
 *  Repository (private): https://github.com/sarnau/WinterGames-Macintosh-recon
 *
 *  The application's resource fork. The CODE resources are the linker's output
 *  (tools/link_game.py writes CODE_n.bin); the rest are the dialogs, the sound banks and the
 *  Finder resources.
 *
 *  Compiled by tools/rez_game.py with Apple's Rez; the templates are in
 *  WinterGamesTypes.r. The fork comes out byte for byte as on the disk.
 */

#include "WinterGamesTypes.r"

/* The code: the linker's output (tools/link_game.py) */
read 'CODE' (0, purgeable) "CODE_0.bin";
read 'CODE' (1, purgeable, locked, preload) "CODE_1.bin";
read 'CODE' (2, purgeable, locked) "CODE_2.bin";
read 'CODE' (3, purgeable, locked) "CODE_3.bin";
read 'CODE' (4, purgeable, locked) "CODE_4.bin";
read 'CODE' (5, purgeable, locked) "CODE_5.bin";
read 'CODE' (6, purgeable, locked) "CODE_6.bin";
read 'CODE' (7, purgeable, locked) "CODE_7.bin";
read 'CODE' (8, purgeable, locked) "CODE_8.bin";
read 'CODE' (9, purgeable, locked) "CODE_9.bin";
read 'CODE' (10, purgeable, locked) "CODE_10.bin";
read 'CODE' (11, purgeable, locked) "CODE_11.bin";
read 'CODE' (12, purgeable, locked) "CODE_12.bin";
read 'CODE' (13, purgeable, locked) "CODE_13.bin";
read 'CODE' (14, purgeable, locked) "CODE_14.bin";
read 'CODE' (15, purgeable, locked) "CODE_15.bin";
read 'CODE' (16, purgeable, locked) "CODE_16.bin";
read 'CODE' (17, purgeable, locked) "CODE_17.bin";
read 'CODE' (18, purgeable, locked) "CODE_18.bin";
read 'CODE' (19, purgeable, locked) "CODE_19.bin";
read 'CODE' (20, purgeable, locked) "CODE_20.bin";
read 'CODE' (21, purgeable, locked) "CODE_21.bin";
read 'CODE' (22, purgeable, locked) "CODE_22.bin";

resource 'DLOG' (300, purgeable) {
    {40, 32, 310, 464},
    dBoxProc,
    visible,
    noGoAway,
    0x0,
    300,
    ""
};

resource 'DLOG' (301, purgeable) {
    {20, 100, 250, 411},
    dBoxProc,
    invisible,
    noGoAway,
    0x0,
    301,
    ""
};

resource 'DLOG' (440) {
    {40, 178, 276, 334},
    dBoxProc,
    visible,
    noGoAway,
    0x0,
    440,
    ""
};

resource 'DLOG' (777, purgeable) {
    {21, 12, 330, 499},
    dBoxProc,
    invisible,
    noGoAway,
    0x0,
    777,
    ""
};

resource 'DLOG' (900, preload) {
    {230, 106, 280, 380},
    altDBoxProc,
    visible,
    noGoAway,
    0x0,
    900,
    ""
};

resource 'DITL' (300, purgeable) {
    {    /* array DITLarray: 9 elements */
        /* [1] */
        {2, 10, 22, 246},
        StaticText {
            disabled,
            "Winter Games"
        },
        /* [2] */
        {30, 10, 50, 412},
        Button {
            enabled,
            "Compete in ALL Events"
        },
        /* [3] */
        {60, 10, 80, 412},
        Button {
            enabled,
            "Compete in SOME Events"
        },
        /* [4] */
        {90, 10, 110, 412},
        Button {
            enabled,
            "Compete in ONE Event"
        },
        /* [5] */
        {120, 10, 140, 412},
        Button {
            enabled,
            "Practice ONE Event"
        },
        /* [6] */
        {150, 10, 170, 412},
        Button {
            enabled,
            "See World Records"
        },
        /* [7] */
        {180, 10, 200, 412},
        Button {
            enabled,
            "Opening Ceremony"
        },
        /* [8] */
        {210, 10, 230, 412},
        Button {
            enabled,
            "Adjust Sound Volume"
        },
        /* [9] */
        {240, 10, 260, 412},
        Button {
            enabled,
            "Leave Winter Games"
        }
    }
};

resource 'DITL' (301, purgeable) {
    {    /* array DITLarray: 9 elements */
        /* [1] */
        {210, 10, 230, 100},
        Button {
            enabled,
            "OK"
        },
        /* [2] */
        {210, 140, 230, 230},
        Button {
            enabled,
            "Cancel"
        },
        /* [3] */
        {30, 10, 50, 300},
        Button {
            enabled,
            "Hot Dog"
        },
        /* [4] */
        {60, 10, 80, 300},
        Button {
            enabled,
            "Biathlon"
        },
        /* [5] */
        {90, 10, 110, 300},
        Button {
            enabled,
            "Figure Skating"
        },
        /* [6] */
        {120, 10, 140, 300},
        Button {
            enabled,
            "Ski Jump"
        },
        /* [7] */
        {150, 10, 170, 300},
        Button {
            enabled,
            "Free Skating"
        },
        /* [8] */
        {180, 10, 200, 300},
        Button {
            enabled,
            "Bobsled"
        },
        /* [9] */
        {2, 10, 22, 246},
        StaticText {
            disabled,
            "Select Event"
        }
    }
};

resource 'DITL' (440) {
    {    /* array DITLarray: 10 elements */
        /* [1] */
        {202, 88, 224, 141},
        Button {
            enabled,
            "OK"
        },
        /* [2] */
        {170, 23, 188, 143},
        RadioButton {
            enabled,
            "0 - Quiet"
        },
        /* [3] */
        {150, 23, 165, 143},
        RadioButton {
            enabled,
            "1"
        },
        /* [4] */
        {130, 23, 145, 132},
        RadioButton {
            enabled,
            "2"
        },
        /* [5] */
        {110, 23, 125, 143},
        RadioButton {
            enabled,
            "3"
        },
        /* [6] */
        {90, 23, 105, 143},
        RadioButton {
            enabled,
            "4"
        },
        /* [7] */
        {70, 23, 85, 143},
        RadioButton {
            enabled,
            "5"
        },
        /* [8] */
        {50, 23, 65, 143},
        RadioButton {
            enabled,
            "6"
        },
        /* [9] */
        {30, 23, 45, 143},
        RadioButton {
            enabled,
            "7 - Full Blast"
        },
        /* [10] */
        {5, 18, 22, 139},
        StaticText {
            disabled,
            "Set Sound Volume"
        }
    }
};

resource 'DITL' (777, purgeable) {
    {    /* array DITLarray: 40 elements */
        /* [1] */
        {280, 455, 300, 480},
        Button {
            enabled,
            "OK"
        },
        /* [2] */
        {167, 8, 184, 51},
        StaticText {
            disabled,
            "Score"
        },
        /* [3] */
        {167, 53, 184, 96},
        StaticText {
            disabled,
            "Name"
        },
        /* [4] */
        {167, 226, 184, 284},
        StaticText {
            disabled,
            "Country"
        },
        /* [5] */
        {167, 294, 184, 470},
        StaticText {
            disabled,
            "Gold Silver Bronze Total"
        },
        /* [6] */
        {5, 173, 95, 313},
        Picture {
            disabled,
            301
        },
        /* [7] */
        {35, 331, 125, 471},
        Picture {
            disabled,
            301
        },
        /* [8] */
        {66, 15, 156, 155},
        Picture {
            disabled,
            301
        },
        /* [9] */
        {185, 5, 200, 55},
        StaticText {
            disabled,
            "1"
        },
        /* [10] */
        {185, 55, 200, 210},
        StaticText {
            disabled,
            ""
        },
        /* [11] */
        {185, 240, 200, 275},
        StaticText {
            disabled,
            ""
        },
        /* [12] */
        {185, 305, 200, 454},
        StaticText {
            disabled,
            ""
        },
        /* [13] */
        {200, 5, 215, 55},
        StaticText {
            disabled,
            "2"
        },
        /* [14] */
        {200, 55, 215, 210},
        StaticText {
            disabled,
            ""
        },
        /* [15] */
        {200, 240, 215, 275},
        StaticText {
            disabled,
            ""
        },
        /* [16] */
        {200, 305, 215, 454},
        StaticText {
            disabled,
            ""
        },
        /* [17] */
        {215, 5, 230, 55},
        StaticText {
            disabled,
            "3"
        },
        /* [18] */
        {215, 55, 230, 210},
        StaticText {
            disabled,
            ""
        },
        /* [19] */
        {215, 240, 230, 275},
        StaticText {
            disabled,
            ""
        },
        /* [20] */
        {215, 305, 230, 454},
        StaticText {
            disabled,
            ""
        },
        /* [21] */
        {230, 5, 245, 55},
        StaticText {
            disabled,
            "4"
        },
        /* [22] */
        {230, 55, 245, 210},
        StaticText {
            disabled,
            ""
        },
        /* [23] */
        {230, 240, 245, 275},
        StaticText {
            disabled,
            ""
        },
        /* [24] */
        {230, 305, 245, 454},
        StaticText {
            disabled,
            ""
        },
        /* [25] */
        {245, 5, 260, 55},
        StaticText {
            disabled,
            "5"
        },
        /* [26] */
        {245, 55, 260, 210},
        StaticText {
            disabled,
            ""
        },
        /* [27] */
        {245, 240, 260, 275},
        StaticText {
            disabled,
            ""
        },
        /* [28] */
        {245, 305, 260, 454},
        StaticText {
            disabled,
            ""
        },
        /* [29] */
        {260, 5, 275, 55},
        StaticText {
            disabled,
            "6"
        },
        /* [30] */
        {260, 55, 275, 210},
        StaticText {
            disabled,
            ""
        },
        /* [31] */
        {260, 240, 275, 275},
        StaticText {
            disabled,
            ""
        },
        /* [32] */
        {260, 305, 275, 454},
        StaticText {
            disabled,
            ""
        },
        /* [33] */
        {275, 5, 290, 55},
        StaticText {
            disabled,
            "7"
        },
        /* [34] */
        {275, 55, 290, 210},
        StaticText {
            disabled,
            ""
        },
        /* [35] */
        {275, 240, 290, 275},
        StaticText {
            disabled,
            ""
        },
        /* [36] */
        {275, 305, 290, 454},
        StaticText {
            disabled,
            ""
        },
        /* [37] */
        {290, 5, 305, 55},
        StaticText {
            disabled,
            "8"
        },
        /* [38] */
        {290, 55, 305, 210},
        StaticText {
            disabled,
            ""
        },
        /* [39] */
        {290, 240, 305, 275},
        StaticText {
            disabled,
            ""
        },
        /* [40] */
        {290, 305, 305, 454},
        StaticText {
            disabled,
            ""
        }
    }
};

resource 'DITL' (900, preload) {
    {    /* array DITLarray: 3 elements */
        /* [1] */
        {25, 10, 45, 60},
        Button {
            enabled,
            "Yes"
        },
        /* [2] */
        {25, 190, 45, 240},
        Button {
            enabled,
            "No"
        },
        /* [3] */
        {2, 10, 22, 246},
        StaticText {
            disabled,
            "Do you want to practice again?"
        }
    }
};

/* sound bank: anthems and ceremonies (CODE 18, 19, 21, 22) */
resource 'SndT' (100) {
    {   /* entries: Play(n) starts entry n */
        MUSIC + 0x013E;         /* #0: United States anthem */
        MUSIC + 0x00ED;         /* #1: France anthem */
        MUSIC + 0x01A7;         /* #2: Great Britain anthem */
        MUSIC + 0x076E;         /* #3: CCCP anthem */
        MUSIC + 0x07DF;         /* #4: Canada anthem */
        MUSIC + 0x0834;         /* #5: Mexico anthem */
        MUSIC + 0x06CD;         /* #6: Japan anthem */
        MUSIC + 0x08FA;         /* #7: Netherlands anthem */
        MUSIC + 0x03BB;         /* #8: Epyx anthem */
        MUSIC + 0x0627;         /* #9: Germany anthem */
        MUSIC + 0x097B;         /* #10: Austria anthem */
        MUSIC + 0x09D0;         /* #11: Italy anthem */
        MUSIC + 0x01EC;         /* #12: Spain anthem */
        MUSIC + 0x002C;         /* #13: Denmark anthem */
        MUSIC + 0x066C;         /* #14: Australia anthem */
        MUSIC + 0x02B5;         /* #15: Norway anthem */
        MUSIC + 0x0322;         /* #16: Ireland anthem */
        MUSIC + 0x05BE;         /* #17: Brazil anthem */
        MUSIC + 0x0891;         /* #18: New World Record (CODE 21) */
        MUSIC + 0x0464;         /* #19: See World Records (CODE 22) */
        MUSIC + 0x0A51;         /* #20: Opening Ceremony (CODE 18) */
        MUSIC + 0x0AE9          /* #21: final standings (CODE 21) */
    },
    /* Entry #13: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"190C 2918"      /* 002C  v1=A3(220.0Hz) v2=rest v3/4=A4(439.9Hz) dur=24 */
    $"220C 3218"      /* 0030  v1=D4(293.6Hz) v2=rest v3/4=D5(587.2Hz) dur=24 */
    $"120C 2218"      /* 0034  v1=D3(146.8Hz) v2=rest v3/4=D4(293.6Hz) dur=24 */
    $"160C 2618"      /* 0038  v1=F#3(185.0Hz) v2=rest v3/4=F#4(369.9Hz) dur=24 */
    $"190C 290C"      /* 003C  v1=A3(220.0Hz) v2=rest v3/4=A4(439.9Hz) dur=12 */
    $"190C 290C"      /* 0040  v1=A3(220.0Hz) v2=rest v3/4=A4(439.9Hz) dur=12 */
    $"1219 3224"      /* 0044  v1=D3(146.8Hz) v2=A3(220.0Hz) v3/4=D5(587.2Hz) dur=36 */
    $"1921 340C"      /* 0048  v1=A3(220.0Hz) v2=C#4(277.1Hz) v3/4=E5(659.2Hz) dur=12 */
    $"2229 3618"      /* 004C  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"172B 3718"      /* 0050  v1=G3(196.0Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=24 */
    $"1929 3630"      /* 0054  v1=A3(220.0Hz) v2=A4(439.9Hz) v3/4=F#5(739.9Hz) dur=48 */
    $"1927 3430"      /* 0058  v1=A3(220.0Hz) v2=G4(391.9Hz) v3/4=E5(659.2Hz) dur=48 */
    $"1226 3230"      /* 005C  v1=D3(146.8Hz) v2=F#4(369.9Hz) v3/4=D5(587.2Hz) dur=48 */
    $"0C0C 1618"      /* 0060  v1=rest v2=rest v3/4=F#3(185.0Hz) dur=24 */
    $"1229 3618"      /* 0064  v1=D3(146.8Hz) v2=A4(439.9Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"1929 360C"      /* 0068  v1=A3(220.0Hz) v2=A4(439.9Hz) v3/4=F#5(739.9Hz) dur=12 */
    $"0C31 340C"      /* 006C  v1=rest v2=C#5(554.3Hz) v3/4=E5(659.2Hz) dur=12 */
    $"192B 320C"      /* 0070  v1=A3(220.0Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"0C29 310C"      /* 0074  v1=rest v2=A4(439.9Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"1431 340C"      /* 0078  v1=E3(164.8Hz) v2=C#5(554.3Hz) v3/4=E5(659.2Hz) dur=12 */
    $"0C2B 320C"      /* 007C  v1=rest v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2429 310C"      /* 0080  v1=E4(329.6Hz) v2=A4(439.9Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"0C28 2B0C"      /* 0084  v1=rest v2=G#4(415.2Hz) v3/4=B4(493.8Hz) dur=12 */
    $"1929 3124"      /* 0088  v1=A3(220.0Hz) v2=A4(439.9Hz) v3/4=C#5(554.3Hz) dur=36 */
    $"0C2B 320C"      /* 008C  v1=rest v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"1931 3418"      /* 0090  v1=A3(220.0Hz) v2=C#5(554.3Hz) v3/4=E5(659.2Hz) dur=24 */
    $"0C14 3418"      /* 0094  v1=rest v2=E3(164.8Hz) v3/4=E5(659.2Hz) dur=24 */
    $"1929 3918"      /* 0098  v1=A3(220.0Hz) v2=A4(439.9Hz) v3/4=A5(879.9Hz) dur=24 */
    $"1424 3418"      /* 009C  v1=E3(164.8Hz) v2=E4(329.6Hz) v3/4=E5(659.2Hz) dur=24 */
    $"1121 3118"      /* 00A0  v1=C#3(138.6Hz) v2=C#4(277.1Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"0C19 2918"      /* 00A4  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=24 */
    $"1428 3424"      /* 00A8  v1=E3(164.8Hz) v2=G#4(415.2Hz) v3/4=E5(659.2Hz) dur=36 */
    $"0C14 240C"      /* 00AC  v1=rest v2=E3(164.8Hz) v3/4=E4(329.6Hz) dur=12 */
    $"0C14 2418"      /* 00B0  v1=rest v2=E3(164.8Hz) v3/4=E4(329.6Hz) dur=24 */
    $"1931 3918"      /* 00B4  v1=A3(220.0Hz) v2=C#5(554.3Hz) v3/4=A5(879.9Hz) dur=24 */
    $"1931 3918"      /* 00B8  v1=A3(220.0Hz) v2=C#5(554.3Hz) v3/4=A5(879.9Hz) dur=24 */
    $"1934 380C"      /* 00BC  v1=A3(220.0Hz) v2=E5(659.2Hz) v3/4=G#5(830.5Hz) dur=12 */
    $"0C32 360C"      /* 00C0  v1=rest v2=D5(587.2Hz) v3/4=F#5(739.9Hz) dur=12 */
    $"1931 3418"      /* 00C4  v1=A3(220.0Hz) v2=C#5(554.3Hz) v3/4=E5(659.2Hz) dur=24 */
    $"1932 3618"      /* 00C8  v1=A3(220.0Hz) v2=D5(587.2Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"1932 3618"      /* 00CC  v1=A3(220.0Hz) v2=D5(587.2Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"1931 340C"      /* 00D0  v1=A3(220.0Hz) v2=C#5(554.3Hz) v3/4=E5(659.2Hz) dur=12 */
    $"0C2B 320C"      /* 00D4  v1=rest v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"0C29 3118"      /* 00D8  v1=rest v2=A4(439.9Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"122B 3218"      /* 00DC  v1=D3(146.8Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=24 */
    $"1429 3130"      /* 00E0  v1=E3(164.8Hz) v2=A4(439.9Hz) v3/4=C#5(554.3Hz) dur=48 */
    $"1428 2B30"      /* 00E4  v1=E3(164.8Hz) v2=G#4(415.2Hz) v3/4=B4(493.8Hz) dur=48 */
    $"2124 2948"      /* 00E8  v1=C#4(277.1Hz) v2=E4(329.6Hz) v3/4=A4(439.9Hz) dur=72 */
    $"FF"             /* 00EC  END */
    /* Entry #1: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"1828 2806"      /* 00ED  v1=G#3(207.6Hz) v2=G#4(415.2Hz) v3/4=G#4(415.2Hz) dur=6 */
    $"1828 2812"      /* 00F1  v1=G#3(207.6Hz) v2=G#4(415.2Hz) v3/4=G#4(415.2Hz) dur=18 */
    $"1828 2806"      /* 00F5  v1=G#3(207.6Hz) v2=G#4(415.2Hz) v3/4=G#4(415.2Hz) dur=6 */
    $"2125 3118"      /* 00F9  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2125 3118"      /* 00FD  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2028 3318"      /* 0101  v1=C4(261.6Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2028 3318"      /* 0105  v1=C4(261.6Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2128 3824"      /* 0109  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=36 */
    $"2128 350C"      /* 010D  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2125 310C"      /* 0111  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"0C0C 0C06"      /* 0115  v1=rest v2=rest v3/4=rest dur=6 */
    $"2128 3106"      /* 0119  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=6 */
    $"2128 3512"      /* 011D  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=18 */
    $"2128 3106"      /* 0121  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=6 */
    $"2126 2A18"      /* 0125  v1=C#4(277.1Hz) v2=F#4(369.9Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"232A 3630"      /* 0129  v1=D#4(311.1Hz) v2=A#4(466.1Hz) v3/4=F#5(739.9Hz) dur=48 */
    $"232A 3312"      /* 012D  v1=D#4(311.1Hz) v2=A#4(466.1Hz) v3/4=D#5(622.2Hz) dur=18 */
    $"2628 3006"      /* 0131  v1=F#4(369.9Hz) v2=G#4(415.2Hz) v3/4=C5(523.2Hz) dur=6 */
    $"2528 3148"      /* 0135  v1=F4(349.2Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=72 */
    $"0C0C 0C30"      /* 0139  v1=rest v2=rest v3/4=rest dur=48 */
    $"FF"             /* 013D  END */
    /* Entry #0: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C31 310C"      /* 013E  v1=rest v2=C#5(554.3Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"0C2A 2A0C"      /* 0142  v1=rest v2=A#4(466.1Hz) v3/4=A#4(466.1Hz) dur=12 */
    $"0C16 2618"      /* 0146  v1=rest v2=F#3(185.0Hz) v3/4=F#4(369.9Hz) dur=24 */
    $"0C1A 2A18"      /* 014A  v1=rest v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"0C25 3118"      /* 014E  v1=rest v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"0C23 3630"      /* 0152  v1=rest v2=D#4(311.1Hz) v3/4=F#5(739.9Hz) dur=48 */
    $"0C22 3A0C"      /* 0156  v1=rest v2=D4(293.6Hz) v3/4=A#5(932.2Hz) dur=12 */
    $"0C22 380C"      /* 015A  v1=rest v2=D4(293.6Hz) v3/4=G#5(830.5Hz) dur=12 */
    $"0C23 3618"      /* 015E  v1=rest v2=D#4(311.1Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"0C23 2A18"      /* 0162  v1=rest v2=D#4(311.1Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"0C18 3018"      /* 0166  v1=rest v2=G#3(207.6Hz) v3/4=C5(523.2Hz) dur=24 */
    $"2125 3130"      /* 016A  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=48 */
    $"0C31 310C"      /* 016E  v1=rest v2=C#5(554.3Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"0C31 310C"      /* 0172  v1=rest v2=C#5(554.3Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"1621 3A24"      /* 0176  v1=F#3(185.0Hz) v2=C#4(277.1Hz) v3/4=A#5(932.2Hz) dur=36 */
    $"1621 380C"      /* 017A  v1=F#3(185.0Hz) v2=C#4(277.1Hz) v3/4=G#5(830.5Hz) dur=12 */
    $"1621 3618"      /* 017E  v1=F#3(185.0Hz) v2=C#4(277.1Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"1821 3530"      /* 0182  v1=G#3(207.6Hz) v2=C#4(277.1Hz) v3/4=F5(698.4Hz) dur=48 */
    $"1821 330C"      /* 0186  v1=G#3(207.6Hz) v2=C#4(277.1Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"1821 350C"      /* 018A  v1=G#3(207.6Hz) v2=C#4(277.1Hz) v3/4=F5(698.4Hz) dur=12 */
    $"1A21 3618"      /* 018E  v1=A#3(233.0Hz) v2=C#4(277.1Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"1A21 3618"      /* 0192  v1=A#3(233.0Hz) v2=C#4(277.1Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"1A21 3118"      /* 0196  v1=A#3(233.0Hz) v2=C#4(277.1Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"1A21 2A18"      /* 019A  v1=A#3(233.0Hz) v2=C#4(277.1Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"1A21 2624"      /* 019E  v1=A#3(233.0Hz) v2=C#4(277.1Hz) v3/4=F#4(369.9Hz) dur=36 */
    $"0C0C 0C30"      /* 01A2  v1=rest v2=rest v3/4=rest dur=48 */
    $"FF"             /* 01A6  END */
    /* Entry #2: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"2125 3118"      /* 01A7  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2125 3118"      /* 01AB  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2626 3318"      /* 01AF  v1=F#4(369.9Hz) v2=F#4(369.9Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2323 3024"      /* 01B3  v1=D#4(311.1Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=36 */
    $"2525 310C"      /* 01B7  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"2626 3318"      /* 01BB  v1=F#4(369.9Hz) v2=F#4(369.9Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2828 3518"      /* 01BF  v1=G#4(415.2Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2929 3518"      /* 01C3  v1=A4(439.9Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2A2A 3618"      /* 01C7  v1=A#4(466.1Hz) v2=A#4(466.1Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"2828 3524"      /* 01CB  v1=G#4(415.2Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=36 */
    $"2626 330C"      /* 01CF  v1=F#4(369.9Hz) v2=F#4(369.9Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"2525 3118"      /* 01D3  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2626 3318"      /* 01D7  v1=F#4(369.9Hz) v2=F#4(369.9Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2525 3118"      /* 01DB  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2323 3018"      /* 01DF  v1=D#4(311.1Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=24 */
    $"2125 3148"      /* 01E3  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=72 */
    $"0C0C 0C30"      /* 01E7  v1=rest v2=rest v3/4=rest dur=48 */
    $"FF"             /* 01EB  END */
    /* Entry #12: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"1529 3518"      /* 01EC  v1=F3(174.6Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"1529 3018"      /* 01F0  v1=F3(174.6Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1530 3918"      /* 01F4  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=A5(879.9Hz) dur=24 */
    $"0C15 350C"      /* 01F8  v1=rest v2=F3(174.6Hz) v3/4=F5(698.4Hz) dur=12 */
    $"0C15 400C"      /* 01FC  v1=rest v2=F3(174.6Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"1530 3A0C"      /* 0200  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=A#5(932.2Hz) dur=12 */
    $"0C17 390C"      /* 0204  v1=rest v2=G3(196.0Hz) v3/4=A5(879.9Hz) dur=12 */
    $"1930 370C"      /* 0208  v1=A3(220.0Hz) v2=C5(523.2Hz) v3/4=G5(783.9Hz) dur=12 */
    $"0C1A 350C"      /* 020C  v1=rest v2=A#3(233.0Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2030 350C"      /* 0210  v1=C4(261.6Hz) v2=C5(523.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"0C0C 340C"      /* 0214  v1=rest v2=rest v3/4=E5(659.2Hz) dur=12 */
    $"0C0C 320C"      /* 0218  v1=rest v2=rest v3/4=D5(587.2Hz) dur=12 */
    $"0C0C 300C"      /* 021C  v1=rest v2=rest v3/4=C5(523.2Hz) dur=12 */
    $"1530 3518"      /* 0220  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2034 3718"      /* 0224  v1=C4(261.6Hz) v2=E5(659.2Hz) v3/4=G5(783.9Hz) dur=24 */
    $"1530 3918"      /* 0228  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=A5(879.9Hz) dur=24 */
    $"0C0C 140C"      /* 022C  v1=rest v2=rest v3/4=E3(164.8Hz) dur=12 */
    $"0C14 400C"      /* 0230  v1=rest v2=E3(164.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"122A 3A0C"      /* 0234  v1=D3(146.8Hz) v2=A#4(466.1Hz) v3/4=A#5(932.2Hz) dur=12 */
    $"0C12 390C"      /* 0238  v1=rest v2=D3(146.8Hz) v3/4=A5(879.9Hz) dur=12 */
    $"222B 370C"      /* 023C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=12 */
    $"0C21 350C"      /* 0240  v1=rest v2=C#4(277.1Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2034 4018"      /* 0244  v1=C4(261.6Hz) v2=E5(659.2Hz) v3/4=C6(1046.4Hz) dur=24 */
    $"0C0C 0C12"      /* 0248  v1=rest v2=rest v3/4=rest dur=18 */
    $"0C20 3002"      /* 024C  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=2 */
    $"0C22 3202"      /* 0250  v1=rest v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=2 */
    $"0C24 3402"      /* 0254  v1=rest v2=E4(329.6Hz) v3/4=E5(659.2Hz) dur=2 */
    $"1529 3518"      /* 0258  v1=F3(174.6Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"1529 3018"      /* 025C  v1=F3(174.6Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1530 3918"      /* 0260  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=A5(879.9Hz) dur=24 */
    $"0C15 350C"      /* 0264  v1=rest v2=F3(174.6Hz) v3/4=F5(698.4Hz) dur=12 */
    $"0C15 400C"      /* 0268  v1=rest v2=F3(174.6Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"1530 3A0C"      /* 026C  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=A#5(932.2Hz) dur=12 */
    $"0C17 390C"      /* 0270  v1=rest v2=G3(196.0Hz) v3/4=A5(879.9Hz) dur=12 */
    $"1930 370C"      /* 0274  v1=A3(220.0Hz) v2=C5(523.2Hz) v3/4=G5(783.9Hz) dur=12 */
    $"0C1A 350C"      /* 0278  v1=rest v2=A#3(233.0Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2030 350C"      /* 027C  v1=C4(261.6Hz) v2=C5(523.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"0C0C 340C"      /* 0280  v1=rest v2=rest v3/4=E5(659.2Hz) dur=12 */
    $"0C0C 320C"      /* 0284  v1=rest v2=rest v3/4=D5(587.2Hz) dur=12 */
    $"0C0C 300C"      /* 0288  v1=rest v2=rest v3/4=C5(523.2Hz) dur=12 */
    $"1530 3518"      /* 028C  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2034 3718"      /* 0290  v1=C4(261.6Hz) v2=E5(659.2Hz) v3/4=G5(783.9Hz) dur=24 */
    $"1530 3918"      /* 0294  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=A5(879.9Hz) dur=24 */
    $"0C0C 140C"      /* 0298  v1=rest v2=rest v3/4=E3(164.8Hz) dur=12 */
    $"0C14 400C"      /* 029C  v1=rest v2=E3(164.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"122A 3A0C"      /* 02A0  v1=D3(146.8Hz) v2=A#4(466.1Hz) v3/4=A#5(932.2Hz) dur=12 */
    $"0C12 390C"      /* 02A4  v1=rest v2=D3(146.8Hz) v3/4=A5(879.9Hz) dur=12 */
    $"222B 370C"      /* 02A8  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=12 */
    $"0C21 350C"      /* 02AC  v1=rest v2=C#4(277.1Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2034 4030"      /* 02B0  v1=C4(261.6Hz) v2=E5(659.2Hz) v3/4=C6(1046.4Hz) dur=48 */
    $"FF"             /* 02B4  END */
    /* Entry #15: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C22 3224"      /* 02B5  v1=rest v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=36 */
    $"0C20 300C"      /* 02B9  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=12 */
    $"0C1B 2B18"      /* 02BD  v1=rest v2=B3(246.9Hz) v3/4=B4(493.8Hz) dur=24 */
    $"0C19 2918"      /* 02C1  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=24 */
    $"0C17 2718"      /* 02C5  v1=rest v2=G3(196.0Hz) v3/4=G4(391.9Hz) dur=24 */
    $"0C19 2918"      /* 02C9  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=24 */
    $"0C1B 2B18"      /* 02CD  v1=rest v2=B3(246.9Hz) v3/4=B4(493.8Hz) dur=24 */
    $"2427 3018"      /* 02D1  v1=E4(329.6Hz) v2=G4(391.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"2226 3224"      /* 02D5  v1=D4(293.6Hz) v2=F#4(369.9Hz) v3/4=D5(587.2Hz) dur=36 */
    $"1230 340C"      /* 02D9  v1=D3(146.8Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=12 */
    $"142B 3218"      /* 02DD  v1=E3(164.8Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=24 */
    $"1629 3018"      /* 02E1  v1=F#3(185.0Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1727 2B48"      /* 02E5  v1=G3(196.0Hz) v2=G4(391.9Hz) v3/4=B4(493.8Hz) dur=72 */
    $"0C0C 0C18"      /* 02E9  v1=rest v2=rest v3/4=rest dur=24 */
    $"0C24 3424"      /* 02ED  v1=rest v2=E4(329.6Hz) v3/4=E5(659.2Hz) dur=36 */
    $"0C22 320C"      /* 02F1  v1=rest v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=12 */
    $"0C20 3018"      /* 02F5  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=24 */
    $"0C1B 2B18"      /* 02F9  v1=rest v2=B3(246.9Hz) v3/4=B4(493.8Hz) dur=24 */
    $"0C19 2918"      /* 02FD  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=24 */
    $"0C1B 2B18"      /* 0301  v1=rest v2=B3(246.9Hz) v3/4=B4(493.8Hz) dur=24 */
    $"0C20 3018"      /* 0305  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1926 3218"      /* 0309  v1=A3(220.0Hz) v2=F#4(369.9Hz) v3/4=D5(587.2Hz) dur=24 */
    $"1B27 3224"      /* 030D  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=D5(587.2Hz) dur=36 */
    $"2027 340C"      /* 0311  v1=C4(261.6Hz) v2=G4(391.9Hz) v3/4=E5(659.2Hz) dur=12 */
    $"1930 3418"      /* 0315  v1=A3(220.0Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=24 */
    $"2229 3618"      /* 0319  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"172B 3748"      /* 031D  v1=G3(196.0Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=72 */
    $"FF"             /* 0321  END */
    /* Entry #16: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C0C 2A18"      /* 0322  v1=rest v2=rest v3/4=A#4(466.1Hz) dur=24 */
    $"131A 2718"      /* 0326  v1=D#3(155.6Hz) v2=A#3(233.0Hz) v3/4=G4(391.9Hz) dur=24 */
    $"130C 230C"      /* 032A  v1=D#3(155.6Hz) v2=rest v3/4=D#4(311.1Hz) dur=12 */
    $"0C0C 270C"      /* 032E  v1=rest v2=rest v3/4=G4(391.9Hz) dur=12 */
    $"121A 2A18"      /* 0332  v1=D3(146.8Hz) v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"1323 2A0C"      /* 0336  v1=D#3(155.6Hz) v2=D#4(311.1Hz) v3/4=A#4(466.1Hz) dur=12 */
    $"1823 300C"      /* 033A  v1=G#3(207.6Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=12 */
    $"0C0C 320C"      /* 033E  v1=rest v2=rest v3/4=D5(587.2Hz) dur=12 */
    $"200C 330C"      /* 0342  v1=C4(261.6Hz) v2=rest v3/4=D#5(622.2Hz) dur=12 */
    $"0C0C 350C"      /* 0346  v1=rest v2=rest v3/4=F5(698.4Hz) dur=12 */
    $"1323 3724"      /* 034A  v1=D#3(155.6Hz) v2=D#4(311.1Hz) v3/4=G5(783.9Hz) dur=36 */
    $"130C 350C"      /* 034E  v1=D#3(155.6Hz) v2=rest v3/4=F5(698.4Hz) dur=12 */
    $"180C 3318"      /* 0352  v1=G#3(207.6Hz) v2=rest v3/4=D#5(622.2Hz) dur=24 */
    $"180C 3018"      /* 0356  v1=G#3(207.6Hz) v2=rest v3/4=C5(523.2Hz) dur=24 */
    $"170C 2A18"      /* 035A  v1=G3(196.0Hz) v2=rest v3/4=A#4(466.1Hz) dur=24 */
    $"130C 2718"      /* 035E  v1=D#3(155.6Hz) v2=rest v3/4=G4(391.9Hz) dur=24 */
    $"1A0C 2A24"      /* 0362  v1=A#3(233.0Hz) v2=rest v3/4=A#4(466.1Hz) dur=36 */
    $"1A0C 280C"      /* 0366  v1=A#3(233.0Hz) v2=rest v3/4=G#4(415.2Hz) dur=12 */
    $"1A0C 250C"      /* 036A  v1=A#3(233.0Hz) v2=rest v3/4=F4(349.2Hz) dur=12 */
    $"0C0C 0C0C"      /* 036E  v1=rest v2=rest v3/4=rest dur=12 */
    $"0C0C 2A18"      /* 0372  v1=rest v2=rest v3/4=A#4(466.1Hz) dur=24 */
    $"131A 2718"      /* 0376  v1=D#3(155.6Hz) v2=A#3(233.0Hz) v3/4=G4(391.9Hz) dur=24 */
    $"130C 230C"      /* 037A  v1=D#3(155.6Hz) v2=rest v3/4=D#4(311.1Hz) dur=12 */
    $"0C0C 270C"      /* 037E  v1=rest v2=rest v3/4=G4(391.9Hz) dur=12 */
    $"121A 2A18"      /* 0382  v1=D3(146.8Hz) v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"1323 2A0C"      /* 0386  v1=D#3(155.6Hz) v2=D#4(311.1Hz) v3/4=A#4(466.1Hz) dur=12 */
    $"1823 300C"      /* 038A  v1=G#3(207.6Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=12 */
    $"0C0C 320C"      /* 038E  v1=rest v2=rest v3/4=D5(587.2Hz) dur=12 */
    $"200C 330C"      /* 0392  v1=C4(261.6Hz) v2=rest v3/4=D#5(622.2Hz) dur=12 */
    $"0C0C 350C"      /* 0396  v1=rest v2=rest v3/4=F5(698.4Hz) dur=12 */
    $"1323 3724"      /* 039A  v1=D#3(155.6Hz) v2=D#4(311.1Hz) v3/4=G5(783.9Hz) dur=36 */
    $"1327 330C"      /* 039E  v1=D#3(155.6Hz) v2=G4(391.9Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"152A 3224"      /* 03A2  v1=F3(174.6Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=36 */
    $"2A0C 320C"      /* 03A6  v1=A#4(466.1Hz) v2=rest v3/4=D5(587.2Hz) dur=12 */
    $"2915 3024"      /* 03AA  v1=A4(439.9Hz) v2=F3(174.6Hz) v3/4=C5(523.2Hz) dur=36 */
    $"290C 300C"      /* 03AE  v1=A4(439.9Hz) v2=rest v3/4=C5(523.2Hz) dur=12 */
    $"2225 2A18"      /* 03B2  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"2225 2A30"      /* 03B6  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=A#4(466.1Hz) dur=48 */
    $"FF"             /* 03BA  END */
    /* Entry #8: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C0C 2540"      /* 03BB  v1=rest v2=rest v3/4=F4(349.2Hz) dur=64 */
    $"250C 2940"      /* 03BF  v1=F4(349.2Hz) v2=rest v3/4=A4(439.9Hz) dur=64 */
    $"2529 3040"      /* 03C3  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=64 */
    $"2930 3540"      /* 03C7  v1=A4(439.9Hz) v2=C5(523.2Hz) v3/4=F5(698.4Hz) dur=64 */
    $"250C 2510"      /* 03CB  v1=F4(349.2Hz) v2=rest v3/4=F4(349.2Hz) dur=16 */
    $"2015 2510"      /* 03CF  v1=C4(261.6Hz) v2=F3(174.6Hz) v3/4=F4(349.2Hz) dur=16 */
    $"2515 3010"      /* 03D3  v1=F4(349.2Hz) v2=F3(174.6Hz) v3/4=C5(523.2Hz) dur=16 */
    $"2720 3010"      /* 03D7  v1=G4(391.9Hz) v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=16 */
    $"2520 2A08"      /* 03DB  v1=F4(349.2Hz) v2=C4(261.6Hz) v3/4=A#4(466.1Hz) dur=8 */
    $"2020 2908"      /* 03DF  v1=C4(261.6Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=8 */
    $"1520 2708"      /* 03E3  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=G4(391.9Hz) dur=8 */
    $"1520 2A08"      /* 03E7  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=A#4(466.1Hz) dur=8 */
    $"1520 2910"      /* 03EB  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=16 */
    $"1519 2510"      /* 03EF  v1=F3(174.6Hz) v2=A3(220.0Hz) v3/4=F4(349.2Hz) dur=16 */
    $"250C 2A08"      /* 03F3  v1=F4(349.2Hz) v2=rest v3/4=A#4(466.1Hz) dur=8 */
    $"200C 2908"      /* 03F7  v1=C4(261.6Hz) v2=rest v3/4=A4(439.9Hz) dur=8 */
    $"1515 2708"      /* 03FB  v1=F3(174.6Hz) v2=F3(174.6Hz) v3/4=G4(391.9Hz) dur=8 */
    $"1515 2A08"      /* 03FF  v1=F3(174.6Hz) v2=F3(174.6Hz) v3/4=A#4(466.1Hz) dur=8 */
    $"2015 2910"      /* 0403  v1=C4(261.6Hz) v2=F3(174.6Hz) v3/4=A4(439.9Hz) dur=16 */
    $"2520 2510"      /* 0407  v1=F4(349.2Hz) v2=C4(261.6Hz) v3/4=F4(349.2Hz) dur=16 */
    $"2020 2520"      /* 040B  v1=C4(261.6Hz) v2=C4(261.6Hz) v3/4=F4(349.2Hz) dur=32 */
    $"1520 2520"      /* 040F  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=F4(349.2Hz) dur=32 */
    $"250C 2508"      /* 0413  v1=F4(349.2Hz) v2=rest v3/4=F4(349.2Hz) dur=8 */
    $"250C 2708"      /* 0417  v1=F4(349.2Hz) v2=rest v3/4=G4(391.9Hz) dur=8 */
    $"2020 2908"      /* 041B  v1=C4(261.6Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=8 */
    $"2020 3008"      /* 041F  v1=C4(261.6Hz) v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=8 */
    $"2520 3520"      /* 0423  v1=F4(349.2Hz) v2=C4(261.6Hz) v3/4=F5(698.4Hz) dur=32 */
    $"2020 3510"      /* 0427  v1=C4(261.6Hz) v2=C4(261.6Hz) v3/4=F5(698.4Hz) dur=16 */
    $"2520 3508"      /* 042B  v1=F4(349.2Hz) v2=C4(261.6Hz) v3/4=F5(698.4Hz) dur=8 */
    $"2520 3008"      /* 042F  v1=F4(349.2Hz) v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=8 */
    $"2015 2908"      /* 0433  v1=C4(261.6Hz) v2=F3(174.6Hz) v3/4=A4(439.9Hz) dur=8 */
    $"2015 3008"      /* 0437  v1=C4(261.6Hz) v2=F3(174.6Hz) v3/4=C5(523.2Hz) dur=8 */
    $"1515 2520"      /* 043B  v1=F3(174.6Hz) v2=F3(174.6Hz) v3/4=F4(349.2Hz) dur=32 */
    $"150C 2508"      /* 043F  v1=F3(174.6Hz) v2=rest v3/4=F4(349.2Hz) dur=8 */
    $"170C 2708"      /* 0443  v1=G3(196.0Hz) v2=rest v3/4=G4(391.9Hz) dur=8 */
    $"190C 2908"      /* 0447  v1=A3(220.0Hz) v2=rest v3/4=A4(439.9Hz) dur=8 */
    $"1A0C 2A08"      /* 044B  v1=A#3(233.0Hz) v2=rest v3/4=A#4(466.1Hz) dur=8 */
    $"200C 3008"      /* 044F  v1=C4(261.6Hz) v2=rest v3/4=C5(523.2Hz) dur=8 */
    $"220C 3208"      /* 0453  v1=D4(293.6Hz) v2=rest v3/4=D5(587.2Hz) dur=8 */
    $"240C 3408"      /* 0457  v1=E4(329.6Hz) v2=rest v3/4=E5(659.2Hz) dur=8 */
    $"200C 3008"      /* 045B  v1=C4(261.6Hz) v2=rest v3/4=C5(523.2Hz) dur=8 */
    $"2015 3540"      /* 045F  v1=C4(261.6Hz) v2=F3(174.6Hz) v3/4=F5(698.4Hz) dur=64 */
    $"FF"             /* 0463  END */
    /* Entry #19: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C3B 3B0C"      /* 0464  v1=rest v2=B5(987.6Hz) v3/4=B5(987.6Hz) dur=12 */
    $"0C39 390C"      /* 0468  v1=rest v2=A5(879.9Hz) v3/4=A5(879.9Hz) dur=12 */
    $"222B 3718"      /* 046C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=24 */
    $"222B 3218"      /* 0470  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=24 */
    $"222B 3718"      /* 0474  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=24 */
    $"2229 3918"      /* 0478  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=A5(879.9Hz) dur=24 */
    $"222B 3B0C"      /* 047C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"222B 400C"      /* 0480  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 3B0C"      /* 0484  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"222B 390C"      /* 0488  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=A5(879.9Hz) dur=12 */
    $"1B27 370C"      /* 048C  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=G5(783.9Hz) dur=12 */
    $"1B27 390C"      /* 0490  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=A5(879.9Hz) dur=12 */
    $"1B27 3B0C"      /* 0494  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=B5(987.6Hz) dur=12 */
    $"1B27 400C"      /* 0498  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 4218"      /* 049C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"222B 420C"      /* 04A0  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"222B 420C"      /* 04A4  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"222B 4218"      /* 04A8  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"2030 4418"      /* 04AC  v1=C4(261.6Hz) v2=C5(523.2Hz) v3/4=E6(1318.3Hz) dur=24 */
    $"222B 4224"      /* 04B0  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=36 */
    $"222B 400C"      /* 04B4  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"1B27 3B18"      /* 04B8  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=B5(987.6Hz) dur=24 */
    $"1B27 3B0C"      /* 04BC  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=B5(987.6Hz) dur=12 */
    $"1B27 400C"      /* 04C0  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 4218"      /* 04C4  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"222B 4718"      /* 04C8  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G6(1567.8Hz) dur=24 */
    $"2229 4218"      /* 04CC  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"2229 420C"      /* 04D0  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"2229 400C"      /* 04D4  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 3B18"      /* 04D8  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=24 */
    $"222B 390C"      /* 04DC  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=A5(879.9Hz) dur=12 */
    $"222B 3B0C"      /* 04E0  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"2229 400C"      /* 04E4  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"2229 420C"      /* 04E8  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"222B 3B0C"      /* 04EC  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"222B 400C"      /* 04F0  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"2229 3918"      /* 04F4  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=A5(879.9Hz) dur=24 */
    $"2229 3218"      /* 04F8  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=D5(587.2Hz) dur=24 */
    $"2232 3918"      /* 04FC  v1=D4(293.6Hz) v2=D5(587.2Hz) v3/4=A5(879.9Hz) dur=24 */
    $"2232 390C"      /* 0500  v1=D4(293.6Hz) v2=D5(587.2Hz) v3/4=A5(879.9Hz) dur=12 */
    $"2232 390C"      /* 0504  v1=D4(293.6Hz) v2=D5(587.2Hz) v3/4=A5(879.9Hz) dur=12 */
    $"2232 3948"      /* 0508  v1=D4(293.6Hz) v2=D5(587.2Hz) v3/4=A5(879.9Hz) dur=72 */
    $"0C3B 3B0C"      /* 050C  v1=rest v2=B5(987.6Hz) v3/4=B5(987.6Hz) dur=12 */
    $"0C39 390C"      /* 0510  v1=rest v2=A5(879.9Hz) v3/4=A5(879.9Hz) dur=12 */
    $"222B 3718"      /* 0514  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=24 */
    $"222B 3218"      /* 0518  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=24 */
    $"222B 3718"      /* 051C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G5(783.9Hz) dur=24 */
    $"2229 3918"      /* 0520  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=A5(879.9Hz) dur=24 */
    $"222B 3B0C"      /* 0524  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"222B 400C"      /* 0528  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 3B0C"      /* 052C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"222B 390C"      /* 0530  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=A5(879.9Hz) dur=12 */
    $"1B27 370C"      /* 0534  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=G5(783.9Hz) dur=12 */
    $"1B27 390C"      /* 0538  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=A5(879.9Hz) dur=12 */
    $"1B27 3B0C"      /* 053C  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=B5(987.6Hz) dur=12 */
    $"1B27 400C"      /* 0540  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 4218"      /* 0544  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"222B 420C"      /* 0548  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"222B 420C"      /* 054C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"222B 4218"      /* 0550  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"2030 4418"      /* 0554  v1=C4(261.6Hz) v2=C5(523.2Hz) v3/4=E6(1318.3Hz) dur=24 */
    $"222B 4224"      /* 0558  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=36 */
    $"222B 400C"      /* 055C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"1B27 3B18"      /* 0560  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=B5(987.6Hz) dur=24 */
    $"1B27 3B0C"      /* 0564  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=B5(987.6Hz) dur=12 */
    $"1B27 400C"      /* 0568  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 4218"      /* 056C  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"222B 4718"      /* 0570  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=G6(1567.8Hz) dur=24 */
    $"2229 4218"      /* 0574  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=D6(1174.5Hz) dur=24 */
    $"2229 420C"      /* 0578  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"2229 400C"      /* 057C  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 3B18"      /* 0580  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=24 */
    $"222B 390C"      /* 0584  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=A5(879.9Hz) dur=12 */
    $"222B 3B0C"      /* 0588  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"2430 400C"      /* 058C  v1=E4(329.6Hz) v2=C5(523.2Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"2430 420C"      /* 0590  v1=E4(329.6Hz) v2=C5(523.2Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"2430 3B0C"      /* 0594  v1=E4(329.6Hz) v2=C5(523.2Hz) v3/4=B5(987.6Hz) dur=12 */
    $"2430 400C"      /* 0598  v1=E4(329.6Hz) v2=C5(523.2Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"2229 390C"      /* 059C  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=A5(879.9Hz) dur=12 */
    $"2229 420C"      /* 05A0  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=D6(1174.5Hz) dur=12 */
    $"222B 400C"      /* 05A4  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"222B 3B0C"      /* 05A8  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=B5(987.6Hz) dur=12 */
    $"2229 3924"      /* 05AC  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=A5(879.9Hz) dur=36 */
    $"2229 370C"      /* 05B0  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=G5(783.9Hz) dur=12 */
    $"1B27 3748"      /* 05B4  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=G5(783.9Hz) dur=72 */
    $"0C0C 0C60"      /* 05B8  v1=rest v2=rest v3/4=rest dur=96 */
    $"85AC"           /* 05BC  LOOP -> 0464 (forever) */
    /* Entry #17: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"1A22 2518"      /* 05BE  v1=A#3(233.0Hz) v2=D4(293.6Hz) v3/4=F4(349.2Hz) dur=24 */
    $"1A22 2518"      /* 05C2  v1=A#3(233.0Hz) v2=D4(293.6Hz) v3/4=F4(349.2Hz) dur=24 */
    $"1A22 2518"      /* 05C6  v1=A#3(233.0Hz) v2=D4(293.6Hz) v3/4=F4(349.2Hz) dur=24 */
    $"0C15 2518"      /* 05CA  v1=rest v2=F3(174.6Hz) v3/4=F4(349.2Hz) dur=24 */
    $"0C1A 2A12"      /* 05CE  v1=rest v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"0C19 2906"      /* 05D2  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=6 */
    $"0C1A 2A12"      /* 05D6  v1=rest v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"0C20 3006"      /* 05DA  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=6 */
    $"0C22 3212"      /* 05DE  v1=rest v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=18 */
    $"0C20 3006"      /* 05E2  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=6 */
    $"0C22 3212"      /* 05E6  v1=rest v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=18 */
    $"0C23 3306"      /* 05EA  v1=rest v2=D#4(311.1Hz) v3/4=D#5(622.2Hz) dur=6 */
    $"0C24 3424"      /* 05EE  v1=rest v2=E4(329.6Hz) v3/4=E5(659.2Hz) dur=36 */
    $"0C25 350C"      /* 05F2  v1=rest v2=F4(349.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"0C1A 2A18"      /* 05F6  v1=rest v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"0C15 2518"      /* 05FA  v1=rest v2=F3(174.6Hz) v3/4=F4(349.2Hz) dur=24 */
    $"0C1A 2A12"      /* 05FE  v1=rest v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"0C19 2906"      /* 0602  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=6 */
    $"0C20 3012"      /* 0606  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=18 */
    $"0C1A 2A06"      /* 060A  v1=rest v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=6 */
    $"0C22 3212"      /* 060E  v1=rest v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=18 */
    $"0C20 3006"      /* 0612  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=6 */
    $"0C23 3312"      /* 0616  v1=rest v2=D#4(311.1Hz) v3/4=D#5(622.2Hz) dur=18 */
    $"0C22 3206"      /* 061A  v1=rest v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=6 */
    $"0C1B 2B18"      /* 061E  v1=rest v2=B3(246.9Hz) v3/4=B4(493.8Hz) dur=24 */
    $"0C20 3024"      /* 0622  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=36 */
    $"FF"             /* 0626  END */
    /* Entry #9: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"1828 3824"      /* 0627  v1=G#3(207.6Hz) v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=36 */
    $"132A 3A0C"      /* 062B  v1=D#3(155.6Hz) v2=A#4(466.1Hz) v3/4=A#5(932.2Hz) dur=12 */
    $"1830 4018"      /* 062F  v1=G#3(207.6Hz) v2=C5(523.2Hz) v3/4=C6(1046.4Hz) dur=24 */
    $"132A 3A18"      /* 0633  v1=D#3(155.6Hz) v2=A#4(466.1Hz) v3/4=A#5(932.2Hz) dur=24 */
    $"1731 4118"      /* 0637  v1=G3(196.0Hz) v2=C#5(554.3Hz) v3/4=C#6(1108.6Hz) dur=24 */
    $"1830 4018"      /* 063B  v1=G#3(207.6Hz) v2=C5(523.2Hz) v3/4=C6(1046.4Hz) dur=24 */
    $"132A 3A0C"      /* 063F  v1=D#3(155.6Hz) v2=A#4(466.1Hz) v3/4=A#5(932.2Hz) dur=12 */
    $"0C27 370C"      /* 0643  v1=rest v2=G4(391.9Hz) v3/4=G5(783.9Hz) dur=12 */
    $"1828 3818"      /* 0647  v1=G#3(207.6Hz) v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=24 */
    $"1135 4518"      /* 064B  v1=C#3(138.6Hz) v2=F5(698.4Hz) v3/4=F6(1396.7Hz) dur=24 */
    $"1833 4318"      /* 064F  v1=G#3(207.6Hz) v2=D#5(622.2Hz) v3/4=D#6(1244.4Hz) dur=24 */
    $"1A31 4118"      /* 0653  v1=A#3(233.0Hz) v2=C#5(554.3Hz) v3/4=C#6(1108.6Hz) dur=24 */
    $"1830 4018"      /* 0657  v1=G#3(207.6Hz) v2=C5(523.2Hz) v3/4=C6(1046.4Hz) dur=24 */
    $"112A 3A18"      /* 065B  v1=C#3(138.6Hz) v2=A#4(466.1Hz) v3/4=A#5(932.2Hz) dur=24 */
    $"1230 400C"      /* 065F  v1=D3(146.8Hz) v2=C5(523.2Hz) v3/4=C6(1046.4Hz) dur=12 */
    $"0C28 380C"      /* 0663  v1=rest v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=12 */
    $"1333 4348"      /* 0667  v1=D#3(155.6Hz) v2=D#5(622.2Hz) v3/4=D#6(1244.4Hz) dur=72 */
    $"FF"             /* 066B  END */
    /* Entry #14: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"2A0C 2A0C"      /* 066C  v1=A#4(466.1Hz) v2=rest v3/4=A#4(466.1Hz) dur=12 */
    $"290C 300C"      /* 0670  v1=A4(439.9Hz) v2=rest v3/4=C5(523.2Hz) dur=12 */
    $"1A2A 3218"      /* 0674  v1=A#3(233.0Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=24 */
    $"2225 320C"      /* 0678  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=D5(587.2Hz) dur=12 */
    $"0C25 320C"      /* 067C  v1=rest v2=F4(349.2Hz) v3/4=D5(587.2Hz) dur=12 */
    $"1525 3018"      /* 0680  v1=F3(174.6Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1523 3018"      /* 0684  v1=F3(174.6Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1722 2A0C"      /* 0688  v1=G3(196.0Hz) v2=D4(293.6Hz) v3/4=A#4(466.1Hz) dur=12 */
    $"0C23 300C"      /* 068C  v1=rest v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=12 */
    $"2225 320C"      /* 0690  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=D5(587.2Hz) dur=12 */
    $"0C27 2A0C"      /* 0694  v1=rest v2=G4(391.9Hz) v3/4=A#4(466.1Hz) dur=12 */
    $"1322 270C"      /* 0698  v1=D#3(155.6Hz) v2=D4(293.6Hz) v3/4=G4(391.9Hz) dur=12 */
    $"0C25 290C"      /* 069C  v1=rest v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=12 */
    $"2027 2A18"      /* 06A0  v1=C4(261.6Hz) v2=G4(391.9Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"1522 2518"      /* 06A4  v1=F3(174.6Hz) v2=D4(293.6Hz) v3/4=F4(349.2Hz) dur=24 */
    $"1222 2A0C"      /* 06A8  v1=D3(146.8Hz) v2=D4(293.6Hz) v3/4=A#4(466.1Hz) dur=12 */
    $"0C2A 320C"      /* 06AC  v1=rest v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=12 */
    $"1532 3518"      /* 06B0  v1=F3(174.6Hz) v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"1230 330C"      /* 06B4  v1=D3(146.8Hz) v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"0C2A 320C"      /* 06B8  v1=rest v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=12 */
    $"1529 3018"      /* 06BC  v1=F3(174.6Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1529 300C"      /* 06C0  v1=F3(174.6Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=12 */
    $"0C25 300C"      /* 06C4  v1=rest v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=12 */
    $"1A25 2A30"      /* 06C8  v1=A#3(233.0Hz) v2=F4(349.2Hz) v3/4=A#4(466.1Hz) dur=48 */
    $"FF"             /* 06CC  END */
    /* Entry #6: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C17 2718"      /* 06CD  v1=rest v2=G3(196.0Hz) v3/4=G4(391.9Hz) dur=24 */
    $"0C15 2518"      /* 06D1  v1=rest v2=F3(174.6Hz) v3/4=F4(349.2Hz) dur=24 */
    $"0C17 2718"      /* 06D5  v1=rest v2=G3(196.0Hz) v3/4=G4(391.9Hz) dur=24 */
    $"0C19 2918"      /* 06D9  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=24 */
    $"0C20 3018"      /* 06DD  v1=rest v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=24 */
    $"0C19 2918"      /* 06E1  v1=rest v2=A3(220.0Hz) v3/4=A4(439.9Hz) dur=24 */
    $"0C17 2730"      /* 06E5  v1=rest v2=G3(196.0Hz) v3/4=G4(391.9Hz) dur=48 */
    $"1520 2918"      /* 06E9  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=24 */
    $"1925 3018"      /* 06ED  v1=A3(220.0Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1A25 3218"      /* 06F1  v1=A#3(233.0Hz) v2=F4(349.2Hz) v3/4=D5(587.2Hz) dur=24 */
    $"0C19 300C"      /* 06F5  v1=rest v2=A3(220.0Hz) v3/4=C5(523.2Hz) dur=12 */
    $"0C1A 320C"      /* 06F9  v1=rest v2=A#3(233.0Hz) v3/4=D5(587.2Hz) dur=12 */
    $"1B22 3718"      /* 06FD  v1=B3(246.9Hz) v2=D4(293.6Hz) v3/4=G5(783.9Hz) dur=24 */
    $"2027 3418"      /* 0701  v1=C4(261.6Hz) v2=G4(391.9Hz) v3/4=E5(659.2Hz) dur=24 */
    $"171B 3218"      /* 0705  v1=G3(196.0Hz) v2=B3(246.9Hz) v3/4=D5(587.2Hz) dur=24 */
    $"1924 3018"      /* 0709  v1=A3(220.0Hz) v2=E4(329.6Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1520 2918"      /* 070D  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=24 */
    $"1925 3018"      /* 0711  v1=A3(220.0Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=24 */
    $"151A 3230"      /* 0715  v1=F3(174.6Hz) v2=A#3(233.0Hz) v3/4=D5(587.2Hz) dur=48 */
    $"172A 3718"      /* 0719  v1=G3(196.0Hz) v2=A#4(466.1Hz) v3/4=G5(783.9Hz) dur=24 */
    $"1229 3518"      /* 071D  v1=D3(146.8Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"1722 3730"      /* 0721  v1=G3(196.0Hz) v2=D4(293.6Hz) v3/4=G5(783.9Hz) dur=48 */
    $"2225 2918"      /* 0725  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=24 */
    $"2225 3018"      /* 0729  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1A25 3218"      /* 072D  v1=A#3(233.0Hz) v2=F4(349.2Hz) v3/4=D5(587.2Hz) dur=24 */
    $"1925 3018"      /* 0731  v1=A3(220.0Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1520 2924"      /* 0735  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=36 */
    $"1925 300C"      /* 0739  v1=A3(220.0Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=12 */
    $"2024 2730"      /* 073D  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=48 */
    $"1A25 3218"      /* 0741  v1=A#3(233.0Hz) v2=F4(349.2Hz) v3/4=D5(587.2Hz) dur=24 */
    $"1A22 3518"      /* 0745  v1=A#3(233.0Hz) v2=D4(293.6Hz) v3/4=F5(698.4Hz) dur=24 */
    $"1A22 3730"      /* 0749  v1=A#3(233.0Hz) v2=D4(293.6Hz) v3/4=G5(783.9Hz) dur=48 */
    $"2229 3518"      /* 074D  v1=D4(293.6Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"172A 3718"      /* 0751  v1=G3(196.0Hz) v2=A#4(466.1Hz) v3/4=G5(783.9Hz) dur=24 */
    $"220C 3218"      /* 0755  v1=D4(293.6Hz) v2=rest v3/4=D5(587.2Hz) dur=24 */
    $"200C 3018"      /* 0759  v1=C4(261.6Hz) v2=rest v3/4=C5(523.2Hz) dur=24 */
    $"220C 3218"      /* 075D  v1=D4(293.6Hz) v2=rest v3/4=D5(587.2Hz) dur=24 */
    $"200C 300C"      /* 0761  v1=C4(261.6Hz) v2=rest v3/4=C5(523.2Hz) dur=12 */
    $"190C 290C"      /* 0765  v1=A3(220.0Hz) v2=rest v3/4=A4(439.9Hz) dur=12 */
    $"170C 2730"      /* 0769  v1=G3(196.0Hz) v2=rest v3/4=G4(391.9Hz) dur=48 */
    $"FF"             /* 076D  END */
    /* Entry #3: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C0C 3524"      /* 076E  v1=rest v2=rest v3/4=F5(698.4Hz) dur=36 */
    $"0C0C 3006"      /* 0772  v1=rest v2=rest v3/4=C5(523.2Hz) dur=6 */
    $"0C0C 3006"      /* 0776  v1=rest v2=rest v3/4=C5(523.2Hz) dur=6 */
    $"0C0C 350C"      /* 077A  v1=rest v2=rest v3/4=F5(698.4Hz) dur=12 */
    $"0C0C 300C"      /* 077E  v1=rest v2=rest v3/4=C5(523.2Hz) dur=12 */
    $"0C0C 350C"      /* 0782  v1=rest v2=rest v3/4=F5(698.4Hz) dur=12 */
    $"0C0C 390C"      /* 0786  v1=rest v2=rest v3/4=A5(879.9Hz) dur=12 */
    $"0C0C 4018"      /* 078A  v1=rest v2=rest v3/4=C6(1046.4Hz) dur=24 */
    $"0C0C 3A18"      /* 078E  v1=rest v2=rest v3/4=A#5(932.2Hz) dur=24 */
    $"0C0C 3918"      /* 0792  v1=rest v2=rest v3/4=A5(879.9Hz) dur=24 */
    $"0C0C 370C"      /* 0796  v1=rest v2=rest v3/4=G5(783.9Hz) dur=12 */
    $"2030 300C"      /* 079A  v1=C4(261.6Hz) v2=C5(523.2Hz) v3/4=C5(523.2Hz) dur=12 */
    $"1519 3524"      /* 079E  v1=F3(174.6Hz) v2=A3(220.0Hz) v3/4=F5(698.4Hz) dur=36 */
    $"1519 340C"      /* 07A2  v1=F3(174.6Hz) v2=A3(220.0Hz) v3/4=E5(659.2Hz) dur=12 */
    $"1920 370C"      /* 07A6  v1=A3(220.0Hz) v2=C4(261.6Hz) v3/4=G5(783.9Hz) dur=12 */
    $"1924 350C"      /* 07AA  v1=A3(220.0Hz) v2=E4(329.6Hz) v3/4=F5(698.4Hz) dur=12 */
    $"1920 300C"      /* 07AE  v1=A3(220.0Hz) v2=C4(261.6Hz) v3/4=C5(523.2Hz) dur=12 */
    $"1924 290C"      /* 07B2  v1=A3(220.0Hz) v2=E4(329.6Hz) v3/4=A4(439.9Hz) dur=12 */
    $"1A22 3230"      /* 07B6  v1=A#3(233.0Hz) v2=D4(293.6Hz) v3/4=D5(587.2Hz) dur=48 */
    $"1A27 2A24"      /* 07BA  v1=A#3(233.0Hz) v2=G4(391.9Hz) v3/4=A#4(466.1Hz) dur=36 */
    $"1A27 320C"      /* 07BE  v1=A#3(233.0Hz) v2=G4(391.9Hz) v3/4=D5(587.2Hz) dur=12 */
    $"1B22 3724"      /* 07C2  v1=B3(246.9Hz) v2=D4(293.6Hz) v3/4=G5(783.9Hz) dur=36 */
    $"1B27 350C"      /* 07C6  v1=B3(246.9Hz) v2=G4(391.9Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2024 340C"      /* 07CA  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=E5(659.2Hz) dur=12 */
    $"2027 320C"      /* 07CE  v1=C4(261.6Hz) v2=G4(391.9Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2024 3012"      /* 07D2  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=C5(523.2Hz) dur=18 */
    $"2027 2A06"      /* 07D6  v1=C4(261.6Hz) v2=G4(391.9Hz) v3/4=A#4(466.1Hz) dur=6 */
    $"1520 2948"      /* 07DA  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=72 */
    $"FF"             /* 07DE  END */
    /* Entry #4: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"1823 3030"      /* 07DF  v1=G#3(207.6Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=48 */
    $"1723 3324"      /* 07E3  v1=G3(196.0Hz) v2=D#4(311.1Hz) v3/4=D#5(622.2Hz) dur=36 */
    $"172A 330C"      /* 07E7  v1=G3(196.0Hz) v2=A#4(466.1Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"1520 2848"      /* 07EB  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=G#4(415.2Hz) dur=72 */
    $"1327 2A18"      /* 07EF  v1=D#3(155.6Hz) v2=G4(391.9Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"1823 3018"      /* 07F3  v1=G#3(207.6Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=24 */
    $"1A28 3118"      /* 07F7  v1=A#3(233.0Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2028 3318"      /* 07FB  v1=C4(261.6Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"222B 3518"      /* 07FF  v1=D4(293.6Hz) v2=B4(493.8Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2328 2A30"      /* 0803  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=A#4(466.1Hz) dur=48 */
    $"1327 2A30"      /* 0807  v1=D#3(155.6Hz) v2=G4(391.9Hz) v3/4=A#4(466.1Hz) dur=48 */
    $"1823 3030"      /* 080B  v1=G#3(207.6Hz) v2=D#4(311.1Hz) v3/4=C5(523.2Hz) dur=48 */
    $"172B 3224"      /* 080F  v1=G3(196.0Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=36 */
    $"172B 320C"      /* 0813  v1=G3(196.0Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2027 3348"      /* 0817  v1=C4(261.6Hz) v2=G4(391.9Hz) v3/4=D#5(622.2Hz) dur=72 */
    $"1B29 3518"      /* 081B  v1=B3(246.9Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"1A33 3718"      /* 081F  v1=A#3(233.0Hz) v2=D#5(622.2Hz) v3/4=G5(783.9Hz) dur=24 */
    $"2033 3718"      /* 0823  v1=C4(261.6Hz) v2=D#5(622.2Hz) v3/4=G5(783.9Hz) dur=24 */
    $"1833 3518"      /* 0827  v1=G#3(207.6Hz) v2=D#5(622.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"1A32 3518"      /* 082B  v1=A#3(233.0Hz) v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"132A 3348"      /* 082F  v1=D#3(155.6Hz) v2=A#4(466.1Hz) v3/4=D#5(622.2Hz) dur=72 */
    $"FF"             /* 0833  END */
    /* Entry #5: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C0C 2612"      /* 0834  v1=rest v2=rest v3/4=F#4(369.9Hz) dur=18 */
    $"0C0C 2A06"      /* 0838  v1=rest v2=rest v3/4=A#4(466.1Hz) dur=6 */
    $"161A 3118"      /* 083C  v1=F#3(185.0Hz) v2=A#3(233.0Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"111A 3112"      /* 0840  v1=C#3(138.6Hz) v2=A#3(233.0Hz) v3/4=C#5(554.3Hz) dur=18 */
    $"111A 3106"      /* 0844  v1=C#3(138.6Hz) v2=A#3(233.0Hz) v3/4=C#5(554.3Hz) dur=6 */
    $"161A 3118"      /* 0848  v1=F#3(185.0Hz) v2=A#3(233.0Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"111A 3108"      /* 084C  v1=C#3(138.6Hz) v2=A#3(233.0Hz) v3/4=C#5(554.3Hz) dur=8 */
    $"1121 3308"      /* 0850  v1=C#3(138.6Hz) v2=C#4(277.1Hz) v3/4=D#5(622.2Hz) dur=8 */
    $"1A21 3508"      /* 0854  v1=A#3(233.0Hz) v2=C#4(277.1Hz) v3/4=F5(698.4Hz) dur=8 */
    $"1A21 3618"      /* 0858  v1=A#3(233.0Hz) v2=C#4(277.1Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"111A 3618"      /* 085C  v1=C#3(138.6Hz) v2=A#3(233.0Hz) v3/4=F#5(739.9Hz) dur=24 */
    $"161A 3118"      /* 0860  v1=F#3(185.0Hz) v2=A#3(233.0Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"1121 2A12"      /* 0864  v1=C#3(138.6Hz) v2=C#4(277.1Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"1126 2A06"      /* 0868  v1=C#3(138.6Hz) v2=F#4(369.9Hz) v3/4=A#4(466.1Hz) dur=6 */
    $"2125 2818"      /* 086C  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=G#4(415.2Hz) dur=24 */
    $"2126 2A12"      /* 0870  v1=C#4(277.1Hz) v2=F#4(369.9Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"2126 2A06"      /* 0874  v1=C#4(277.1Hz) v2=F#4(369.9Hz) v3/4=A#4(466.1Hz) dur=6 */
    $"1128 2B18"      /* 0878  v1=C#3(138.6Hz) v2=G#4(415.2Hz) v3/4=B4(493.8Hz) dur=24 */
    $"1125 3112"      /* 087C  v1=C#3(138.6Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=18 */
    $"1128 3106"      /* 0880  v1=C#3(138.6Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=6 */
    $"161A 2A12"      /* 0884  v1=F#3(185.0Hz) v2=A#3(233.0Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"1621 2806"      /* 0888  v1=F#3(185.0Hz) v2=C#4(277.1Hz) v3/4=G#4(415.2Hz) dur=6 */
    $"111A 2630"      /* 088C  v1=C#3(138.6Hz) v2=A#3(233.0Hz) v3/4=F#4(369.9Hz) dur=48 */
    $"FF"             /* 0890  END */
    /* Entry #18: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C0C 1A24"      /* 0891  v1=rest v2=rest v3/4=A#3(233.0Hz) dur=36 */
    $"0C0C 1A0C"      /* 0895  v1=rest v2=rest v3/4=A#3(233.0Hz) dur=12 */
    $"0C0C 1A0C"      /* 0899  v1=rest v2=rest v3/4=A#3(233.0Hz) dur=12 */
    $"0C0C 1A0C"      /* 089D  v1=rest v2=rest v3/4=A#3(233.0Hz) dur=12 */
    $"0C0C 1A24"      /* 08A1  v1=rest v2=rest v3/4=A#3(233.0Hz) dur=36 */
    $"0C0C 1A0C"      /* 08A5  v1=rest v2=rest v3/4=A#3(233.0Hz) dur=12 */
    $"0C0C 150C"      /* 08A9  v1=rest v2=rest v3/4=F3(174.6Hz) dur=12 */
    $"0C0C 1A0C"      /* 08AD  v1=rest v2=rest v3/4=A#3(233.0Hz) dur=12 */
    $"220C 2224"      /* 08B1  v1=D4(293.6Hz) v2=rest v3/4=D4(293.6Hz) dur=36 */
    $"220C 220C"      /* 08B5  v1=D4(293.6Hz) v2=rest v3/4=D4(293.6Hz) dur=12 */
    $"220C 220C"      /* 08B9  v1=D4(293.6Hz) v2=rest v3/4=D4(293.6Hz) dur=12 */
    $"220C 220C"      /* 08BD  v1=D4(293.6Hz) v2=rest v3/4=D4(293.6Hz) dur=12 */
    $"220C 2224"      /* 08C1  v1=D4(293.6Hz) v2=rest v3/4=D4(293.6Hz) dur=36 */
    $"220C 220C"      /* 08C5  v1=D4(293.6Hz) v2=rest v3/4=D4(293.6Hz) dur=12 */
    $"1A0C 1A0C"      /* 08C9  v1=A#3(233.0Hz) v2=rest v3/4=A#3(233.0Hz) dur=12 */
    $"220C 220C"      /* 08CD  v1=D4(293.6Hz) v2=rest v3/4=D4(293.6Hz) dur=12 */
    $"2525 2524"      /* 08D1  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=F4(349.2Hz) dur=36 */
    $"2525 250C"      /* 08D5  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=F4(349.2Hz) dur=12 */
    $"2525 250C"      /* 08D9  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=F4(349.2Hz) dur=12 */
    $"2525 250C"      /* 08DD  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=F4(349.2Hz) dur=12 */
    $"2525 2524"      /* 08E1  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=F4(349.2Hz) dur=36 */
    $"2525 250C"      /* 08E5  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=F4(349.2Hz) dur=12 */
    $"2222 220C"      /* 08E9  v1=D4(293.6Hz) v2=D4(293.6Hz) v3/4=D4(293.6Hz) dur=12 */
    $"2525 250C"      /* 08ED  v1=F4(349.2Hz) v2=F4(349.2Hz) v3/4=F4(349.2Hz) dur=12 */
    $"2A32 3560"      /* 08F1  v1=A#4(466.1Hz) v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=96 */
    $"0C0C 0C60"      /* 08F5  v1=rest v2=rest v3/4=rest dur=96 */
    $"FF"             /* 08F9  END */
    /* Entry #7: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C24 2718"      /* 08FA  v1=rest v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=24 */
    $"2427 3018"      /* 08FE  v1=E4(329.6Hz) v2=G4(391.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"2429 3018"      /* 0902  v1=E4(329.6Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"2930 320C"      /* 0906  v1=A4(439.9Hz) v2=C5(523.2Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2930 340C"      /* 090A  v1=A4(439.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=12 */
    $"272B 350C"      /* 090E  v1=G4(391.9Hz) v2=B4(493.8Hz) v3/4=F5(698.4Hz) dur=12 */
    $"272B 320C"      /* 0912  v1=G4(391.9Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2730 3418"      /* 0916  v1=G4(391.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=24 */
    $"2930 320C"      /* 091A  v1=A4(439.9Hz) v2=C5(523.2Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2730 340C"      /* 091E  v1=G4(391.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=12 */
    $"2529 3518"      /* 0922  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2730 3418"      /* 0926  v1=G4(391.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=24 */
    $"252B 320C"      /* 092A  v1=F4(349.2Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"252B 300C"      /* 092E  v1=F4(349.2Hz) v2=B4(493.8Hz) v3/4=C5(523.2Hz) dur=12 */
    $"2527 3218"      /* 0932  v1=F4(349.2Hz) v2=G4(391.9Hz) v3/4=D5(587.2Hz) dur=24 */
    $"2427 3048"      /* 0936  v1=E4(329.6Hz) v2=G4(391.9Hz) v3/4=C5(523.2Hz) dur=72 */
    $"0C24 2718"      /* 093A  v1=rest v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=24 */
    $"2427 3018"      /* 093E  v1=E4(329.6Hz) v2=G4(391.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"2429 3018"      /* 0942  v1=E4(329.6Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=24 */
    $"2930 320C"      /* 0946  v1=A4(439.9Hz) v2=C5(523.2Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2930 340C"      /* 094A  v1=A4(439.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=12 */
    $"272B 350C"      /* 094E  v1=G4(391.9Hz) v2=B4(493.8Hz) v3/4=F5(698.4Hz) dur=12 */
    $"272B 320C"      /* 0952  v1=G4(391.9Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2730 3418"      /* 0956  v1=G4(391.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=24 */
    $"2930 320C"      /* 095A  v1=A4(439.9Hz) v2=C5(523.2Hz) v3/4=D5(587.2Hz) dur=12 */
    $"2730 340C"      /* 095E  v1=G4(391.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=12 */
    $"2529 3518"      /* 0962  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2730 3418"      /* 0966  v1=G4(391.9Hz) v2=C5(523.2Hz) v3/4=E5(659.2Hz) dur=24 */
    $"252B 320C"      /* 096A  v1=F4(349.2Hz) v2=B4(493.8Hz) v3/4=D5(587.2Hz) dur=12 */
    $"252B 300C"      /* 096E  v1=F4(349.2Hz) v2=B4(493.8Hz) v3/4=C5(523.2Hz) dur=12 */
    $"2527 3218"      /* 0972  v1=F4(349.2Hz) v2=G4(391.9Hz) v3/4=D5(587.2Hz) dur=24 */
    $"2427 3048"      /* 0976  v1=E4(329.6Hz) v2=G4(391.9Hz) v3/4=C5(523.2Hz) dur=72 */
    $"FF"             /* 097A  END */
    /* Entry #10: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"1A32 3530"      /* 097B  v1=A#3(233.0Hz) v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=48 */
    $"1530 3318"      /* 097F  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"1A2A 3230"      /* 0983  v1=A#3(233.0Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=48 */
    $"0C30 330C"      /* 0987  v1=rest v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"0C32 350C"      /* 098B  v1=rest v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"1333 3730"      /* 098F  v1=D#3(155.6Hz) v2=D#5(622.2Hz) v3/4=G5(783.9Hz) dur=48 */
    $"1732 3518"      /* 0993  v1=G3(196.0Hz) v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2032 350C"      /* 0997  v1=C4(261.6Hz) v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2030 330C"      /* 099B  v1=C4(261.6Hz) v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"2030 3324"      /* 099F  v1=C4(261.6Hz) v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=36 */
    $"0C0C 0C0C"      /* 09A3  v1=rest v2=rest v3/4=rest dur=12 */
    $"1530 3330"      /* 09A7  v1=F3(174.6Hz) v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=48 */
    $"1A2A 3218"      /* 09AB  v1=A#3(233.0Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=24 */
    $"1529 3030"      /* 09AF  v1=F3(174.6Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=48 */
    $"0C2A 320C"      /* 09B3  v1=rest v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=12 */
    $"0C30 330C"      /* 09B7  v1=rest v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"1532 3530"      /* 09BB  v1=F3(174.6Hz) v2=D5(587.2Hz) v3/4=F5(698.4Hz) dur=48 */
    $"1930 3318"      /* 09BF  v1=A3(220.0Hz) v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"1A30 330C"      /* 09C3  v1=A#3(233.0Hz) v2=C5(523.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"1A2A 320C"      /* 09C7  v1=A#3(233.0Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=12 */
    $"1A2A 3230"      /* 09CB  v1=A#3(233.0Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=48 */
    $"FF"             /* 09CF  END */
    /* Entry #11: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0C17 2A18"      /* 09D0  v1=rest v2=G3(196.0Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"2713 2A12"      /* 09D4  v1=G4(391.9Hz) v2=D#3(155.6Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"280C 3006"      /* 09D8  v1=G#4(415.2Hz) v2=rest v3/4=C5(523.2Hz) dur=6 */
    $"2717 2A30"      /* 09DC  v1=G4(391.9Hz) v2=G3(196.0Hz) v3/4=A#4(466.1Hz) dur=48 */
    $"2A17 3718"      /* 09E0  v1=A#4(466.1Hz) v2=G3(196.0Hz) v3/4=G5(783.9Hz) dur=24 */
    $"2A13 3712"      /* 09E4  v1=A#4(466.1Hz) v2=D#3(155.6Hz) v3/4=G5(783.9Hz) dur=18 */
    $"300C 3806"      /* 09E8  v1=C5(523.2Hz) v2=rest v3/4=G#5(830.5Hz) dur=6 */
    $"2A17 3730"      /* 09EC  v1=A#4(466.1Hz) v2=G3(196.0Hz) v3/4=G5(783.9Hz) dur=48 */
    $"2A17 3718"      /* 09F0  v1=A#4(466.1Hz) v2=G3(196.0Hz) v3/4=G5(783.9Hz) dur=24 */
    $"321A 3A12"      /* 09F4  v1=D5(587.2Hz) v2=A#3(233.0Hz) v3/4=A#5(932.2Hz) dur=18 */
    $"300C 3806"      /* 09F8  v1=C5(523.2Hz) v2=rest v3/4=G#5(830.5Hz) dur=6 */
    $"2A1A 3730"      /* 09FC  v1=A#4(466.1Hz) v2=A#3(233.0Hz) v3/4=G5(783.9Hz) dur=48 */
    $"281A 3518"      /* 0A00  v1=G#4(415.2Hz) v2=A#3(233.0Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2A13 3712"      /* 0A04  v1=A#4(466.1Hz) v2=D#3(155.6Hz) v3/4=G5(783.9Hz) dur=18 */
    $"280C 3506"      /* 0A08  v1=G#4(415.2Hz) v2=rest v3/4=F5(698.4Hz) dur=6 */
    $"2717 3330"      /* 0A0C  v1=G4(391.9Hz) v2=G3(196.0Hz) v3/4=D#5(622.2Hz) dur=48 */
    $"0C17 2A18"      /* 0A10  v1=rest v2=G3(196.0Hz) v3/4=A#4(466.1Hz) dur=24 */
    $"2713 2A12"      /* 0A14  v1=G4(391.9Hz) v2=D#3(155.6Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"280C 3006"      /* 0A18  v1=G#4(415.2Hz) v2=rest v3/4=C5(523.2Hz) dur=6 */
    $"2717 2A30"      /* 0A1C  v1=G4(391.9Hz) v2=G3(196.0Hz) v3/4=A#4(466.1Hz) dur=48 */
    $"2A17 3718"      /* 0A20  v1=A#4(466.1Hz) v2=G3(196.0Hz) v3/4=G5(783.9Hz) dur=24 */
    $"2A13 3712"      /* 0A24  v1=A#4(466.1Hz) v2=D#3(155.6Hz) v3/4=G5(783.9Hz) dur=18 */
    $"300C 3806"      /* 0A28  v1=C5(523.2Hz) v2=rest v3/4=G#5(830.5Hz) dur=6 */
    $"2A17 3730"      /* 0A2C  v1=A#4(466.1Hz) v2=G3(196.0Hz) v3/4=G5(783.9Hz) dur=48 */
    $"2A17 3718"      /* 0A30  v1=A#4(466.1Hz) v2=G3(196.0Hz) v3/4=G5(783.9Hz) dur=24 */
    $"321A 3A12"      /* 0A34  v1=D5(587.2Hz) v2=A#3(233.0Hz) v3/4=A#5(932.2Hz) dur=18 */
    $"300C 3806"      /* 0A38  v1=C5(523.2Hz) v2=rest v3/4=G#5(830.5Hz) dur=6 */
    $"2A1A 3730"      /* 0A3C  v1=A#4(466.1Hz) v2=A#3(233.0Hz) v3/4=G5(783.9Hz) dur=48 */
    $"281A 3518"      /* 0A40  v1=G#4(415.2Hz) v2=A#3(233.0Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2A13 3712"      /* 0A44  v1=A#4(466.1Hz) v2=D#3(155.6Hz) v3/4=G5(783.9Hz) dur=18 */
    $"280C 3506"      /* 0A48  v1=G#4(415.2Hz) v2=rest v3/4=F5(698.4Hz) dur=6 */
    $"2717 3330"      /* 0A4C  v1=G4(391.9Hz) v2=G3(196.0Hz) v3/4=D#5(622.2Hz) dur=48 */
    $"FF"             /* 0A50  END */
    /* Entry #20: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"2128 3530"      /* 0A51  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=48 */
    $"2128 3828"      /* 0A55  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=40 */
    $"2128 3808"      /* 0A59  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=8 */
    $"2128 3118"      /* 0A5D  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2128 3318"      /* 0A61  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2128 3518"      /* 0A65  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2128 3118"      /* 0A69  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2328 3318"      /* 0A6D  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2328 3310"      /* 0A71  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=16 */
    $"2328 3308"      /* 0A75  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=8 */
    $"2328 3318"      /* 0A79  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2328 350C"      /* 0A7D  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2328 330C"      /* 0A81  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"2125 310C"      /* 0A85  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"2125 3106"      /* 0A89  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=6 */
    $"2125 3306"      /* 0A8D  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=D#5(622.2Hz) dur=6 */
    $"2125 350C"      /* 0A91  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2125 310C"      /* 0A95  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"2328 3330"      /* 0A99  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=48 */
    $"2128 3530"      /* 0A9D  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=48 */
    $"2128 3828"      /* 0AA1  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=40 */
    $"2128 3808"      /* 0AA5  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=G#5(830.5Hz) dur=8 */
    $"2128 3118"      /* 0AA9  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2128 3318"      /* 0AAD  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2128 3518"      /* 0AB1  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=24 */
    $"2128 3118"      /* 0AB5  v1=C#4(277.1Hz) v2=G#4(415.2Hz) v3/4=C#5(554.3Hz) dur=24 */
    $"2328 3318"      /* 0AB9  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=24 */
    $"2328 3310"      /* 0ABD  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=16 */
    $"2328 3308"      /* 0AC1  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=8 */
    $"2328 2818"      /* 0AC5  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=G#4(415.2Hz) dur=24 */
    $"2328 350C"      /* 0AC9  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2328 330C"      /* 0ACD  v1=D#4(311.1Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"2125 310C"      /* 0AD1  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=12 */
    $"2125 3106"      /* 0AD5  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=6 */
    $"2125 3306"      /* 0AD9  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=D#5(622.2Hz) dur=6 */
    $"2125 350C"      /* 0ADD  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2125 330C"      /* 0AE1  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=D#5(622.2Hz) dur=12 */
    $"2125 3130"      /* 0AE5  v1=C#4(277.1Hz) v2=F4(349.2Hz) v3/4=C#5(554.3Hz) dur=48 */
    /* Entry #21: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"2025 3012"      /* 0AE9  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=18 */
    $"2025 290C"      /* 0AED  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=12 */
    $"2025 2906"      /* 0AF1  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=6 */
    $"2025 3012"      /* 0AF5  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=18 */
    $"2025 2912"      /* 0AF9  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=18 */
    $"2024 2706"      /* 0AFD  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=6 */
    $"2024 2706"      /* 0B01  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=6 */
    $"2024 2706"      /* 0B05  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=6 */
    $"2024 300C"      /* 0B09  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=C5(523.2Hz) dur=12 */
    $"2024 3006"      /* 0B0D  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=C5(523.2Hz) dur=6 */
    $"1920 2912"      /* 0B11  v1=A3(220.0Hz) v2=C4(261.6Hz) v3/4=A4(439.9Hz) dur=18 */
    $"1920 2512"      /* 0B15  v1=A3(220.0Hz) v2=C4(261.6Hz) v3/4=F4(349.2Hz) dur=18 */
    $"2025 3012"      /* 0B19  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=18 */
    $"2025 290C"      /* 0B1D  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=12 */
    $"2025 2906"      /* 0B21  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=6 */
    $"2025 3012"      /* 0B25  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=C5(523.2Hz) dur=18 */
    $"2025 2912"      /* 0B29  v1=C4(261.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=18 */
    $"2024 2706"      /* 0B2D  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=6 */
    $"2024 2706"      /* 0B31  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=6 */
    $"2024 2706"      /* 0B35  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=G4(391.9Hz) dur=6 */
    $"2024 300C"      /* 0B39  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=C5(523.2Hz) dur=12 */
    $"2024 3006"      /* 0B3D  v1=C4(261.6Hz) v2=E4(329.6Hz) v3/4=C5(523.2Hz) dur=6 */
    $"1920 2524"      /* 0B41  v1=A3(220.0Hz) v2=C4(261.6Hz) v3/4=F4(349.2Hz) dur=36 */
    $"252A 3512"      /* 0B45  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=F5(698.4Hz) dur=18 */
    $"252A 320C"      /* 0B49  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=12 */
    $"252A 3206"      /* 0B4D  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=6 */
    $"252A 3512"      /* 0B51  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=F5(698.4Hz) dur=18 */
    $"252A 3212"      /* 0B55  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=18 */
    $"2529 3006"      /* 0B59  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=6 */
    $"2529 3006"      /* 0B5D  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=6 */
    $"2529 3006"      /* 0B61  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=6 */
    $"2529 350C"      /* 0B65  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2529 3506"      /* 0B69  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=6 */
    $"2225 3212"      /* 0B6D  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=D5(587.2Hz) dur=18 */
    $"2225 2A12"      /* 0B71  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=A#4(466.1Hz) dur=18 */
    $"252A 3512"      /* 0B75  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=F5(698.4Hz) dur=18 */
    $"252A 320C"      /* 0B79  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=12 */
    $"252A 3206"      /* 0B7D  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=6 */
    $"252A 3512"      /* 0B81  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=F5(698.4Hz) dur=18 */
    $"252A 3212"      /* 0B85  v1=F4(349.2Hz) v2=A#4(466.1Hz) v3/4=D5(587.2Hz) dur=18 */
    $"2529 3006"      /* 0B89  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=6 */
    $"2529 3006"      /* 0B8D  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=6 */
    $"2529 3006"      /* 0B91  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=C5(523.2Hz) dur=6 */
    $"2529 350C"      /* 0B95  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=12 */
    $"2529 3506"      /* 0B99  v1=F4(349.2Hz) v2=A4(439.9Hz) v3/4=F5(698.4Hz) dur=6 */
    $"2225 2A24"      /* 0B9D  v1=D4(293.6Hz) v2=F4(349.2Hz) v3/4=A#4(466.1Hz) dur=36 */
    $"FF"             /* 0BA1  END */
    $"AAAA AAAA AAAA AAAA"/* 0BA2  not reached from any entry */
    $"AAAA AAAA"      /* 0BAA  not reached from any entry */
};

/* sound bank: Hot Dog (CODE 14) */
resource 'SndT' (300) {
    {   /* entries: Play(n) starts entry n */
        EFFECT + 0x0014;        /* #0 */
        EFFECT + 0x00CA;        /* #1 */
        EFFECT + 0x00D0;        /* #2 */
        EFFECT + 0x00DE;        /* #3 */
        EFFECT + 0x00E8;        /* #4 */
        EFFECT + 0x00FE;        /* #5 */
        EFFECT + 0x010C;        /* #6 */
        EFFECT + 0x0126;        /* #7 */
        EFFECT + 0x013A;        /* #8 */
        EFFECT + 0x014E         /* #9 */
    },
    /* Entry #0: EFFECT (single voice, game VBL synth) */
    $"8A00"           /* 0014  TRANSPOSE +0 semitones */
    $"8800 00A6"      /* 0016  CALL 00a6 */
    $"8800 00A6"      /* 001A  CALL 00a6 */
    $"8800 00A6"      /* 001E  CALL 00a6 */
    $"8800 00A6"      /* 0022  CALL 00a6 */
    $"8800 0052"      /* 0026  CALL 0052 */
    $"8800 00A6"      /* 002A  CALL 00a6 */
    $"8800 007A"      /* 002E  CALL 007a */
    $"8800 00A6"      /* 0032  CALL 00a6 */
    $"8800 00A6"      /* 0036  CALL 00a6 */
    $"8A07"           /* 003A  TRANSPOSE +7 semitones */
    $"8800 0052"      /* 003C  CALL 0052 */
    $"8800 00A6"      /* 0040  CALL 00a6 */
    $"8800 007A"      /* 0044  CALL 007a */
    $"8800 00A6"      /* 0048  CALL 00a6 */
    $"8800 00A6"      /* 004C  CALL 00a6 */
    $"8522"           /* 0050  LOOP -> 000c (forever) */
    /* Subroutine @0052 */
    $"8700"           /* 0052  SYNTH WAVE */
    $"83F0"           /* 0054  MASK = 0xf0 */
    $"8400"           /* 0056  MASKDELTA +0 per tick */
    $"1708"           /* 0058  NOTE G3(196.0Hz) dur=8 */
    $"0C18"           /* 005A  NOTE rest dur=24 */
    $"1708"           /* 005C  NOTE G3(196.0Hz) dur=8 */
    $"0C18"           /* 005E  NOTE rest dur=24 */
    $"1708"           /* 0060  NOTE G3(196.0Hz) dur=8 */
    $"0C28"           /* 0062  NOTE rest dur=40 */
    $"1205"           /* 0064  NOTE D3(146.8Hz) dur=5 */
    $"0C03"           /* 0066  NOTE rest dur=3 */
    $"1205"           /* 0068  NOTE D3(146.8Hz) dur=5 */
    $"0C03"           /* 006A  NOTE rest dur=3 */
    $"1505"           /* 006C  NOTE F3(174.6Hz) dur=5 */
    $"0C03"           /* 006E  NOTE rest dur=3 */
    $"1505"           /* 0070  NOTE F3(174.6Hz) dur=5 */
    $"0C03"           /* 0072  NOTE rest dur=3 */
    $"1708"           /* 0074  NOTE G3(196.0Hz) dur=8 */
    $"0C28"           /* 0076  NOTE rest dur=40 */
    $"89"             /* 0078  RETURN */
    $"00"             /* 0079  not reached from any entry */
    /* Subroutine @007a */
    $"8700"           /* 007A  SYNTH WAVE */
    $"83F0"           /* 007C  MASK = 0xf0 */
    $"8400"           /* 007E  MASKDELTA +0 per tick */
    $"1510"           /* 0080  NOTE F3(174.6Hz) dur=16 */
    $"0C10"           /* 0082  NOTE rest dur=16 */
    $"1410"           /* 0084  NOTE E3(164.8Hz) dur=16 */
    $"0C10"           /* 0086  NOTE rest dur=16 */
    $"1210"           /* 0088  NOTE D3(146.8Hz) dur=16 */
    $"0C30"           /* 008A  NOTE rest dur=48 */
    $"1008"           /* 008C  NOTE C3(130.8Hz) dur=8 */
    $"0C08"           /* 008E  NOTE rest dur=8 */
    $"0B05"           /* 0090  NOTE B2(123.5Hz) dur=5 */
    $"0C03"           /* 0092  NOTE rest dur=3 */
    $"1005"           /* 0094  NOTE C3(130.8Hz) dur=5 */
    $"0C03"           /* 0096  NOTE rest dur=3 */
    $"0B05"           /* 0098  NOTE B2(123.5Hz) dur=5 */
    $"0C03"           /* 009A  NOTE rest dur=3 */
    $"0705"           /* 009C  NOTE G2(98.0Hz) dur=5 */
    $"0C03"           /* 009E  NOTE rest dur=3 */
    $"0705"           /* 00A0  NOTE G2(98.0Hz) dur=5 */
    $"0C0B"           /* 00A2  NOTE rest dur=11 */
    $"89"             /* 00A4  RETURN */
    $"00"             /* 00A5  not reached from any entry */
    /* Subroutine @00a6 */
    $"8701"           /* 00A6  SYNTH NOISE (LFSR seed 0x57a8) */
    $"83FF"           /* 00A8  MASK = 0xff */
    $"84E0"           /* 00AA  MASKDELTA -32 per tick */
    $"8000 0000"      /* 00AC  SLIDE +0 (/65536 per tick, 8.16 rate units) */
    $"8123 4508"      /* 00B0  RAWRATE 0x2345 dur=8 (tone 11.98 Hz / noise clock 3066 Hz) */
    $"81AB CD18"      /* 00B4  RAWRATE 0xabcd dur=24 (tone 58.34 Hz / noise clock 14935 Hz) */
    $"83FF"           /* 00B8  MASK = 0xff */
    $"84F0"           /* 00BA  MASKDELTA -16 per tick */
    $"8140 0010"      /* 00BC  RAWRATE 0x4000 dur=16 (tone 21.73 Hz / noise clock 5564 Hz) */
    $"83FF"           /* 00C0  MASK = 0xff */
    $"84E0"           /* 00C2  MASKDELTA -32 per tick */
    $"81AB CD10"      /* 00C4  RAWRATE 0xabcd dur=16 (tone 58.34 Hz / noise clock 14935 Hz) */
    $"89"             /* 00C8  RETURN */
    $"00"             /* 00C9  not reached from any entry */
    /* Entry #1: EFFECT (single voice, game VBL synth) */
    $"6B01"           /* 00CA  NOTE B8(7901.1Hz) dur=1 */
    $"7B01"           /* 00CC  NOTE B9(15802.1Hz) dur=1 */
    $"FF"             /* 00CE  END */
    $"00"             /* 00CF  not reached from any entry */
    /* Entry #2: EFFECT (single voice, game VBL synth) */
    $"8000 6000"      /* 00D0  SLIDE +24576 (/65536 per tick, 8.16 rate units) */
    $"3005"           /* 00D4  NOTE C5(523.2Hz) dur=5 */
    $"80FF 4000"      /* 00D6  SLIDE -49152 (/65536 per tick, 8.16 rate units) */
    $"3805"           /* 00DA  NOTE G#5(830.5Hz) dur=5 */
    $"FF"             /* 00DC  END */
    $"00"             /* 00DD  not reached from any entry */
    /* Entry #3: EFFECT (single voice, game VBL synth) */
    $"0A04"           /* 00DE  NOTE A#2(116.5Hz) dur=4 */
    $"80FF FC00"      /* 00E0  SLIDE -1024 (/65536 per tick, 8.16 rate units) */
    $"0B10"           /* 00E4  NOTE B2(123.5Hz) dur=16 */
    $"FF"             /* 00E6  END */
    $"00"             /* 00E7  not reached from any entry */
    /* Entry #4: EFFECT (single voice, game VBL synth) */
    $"8000 6000"      /* 00E8  SLIDE +24576 (/65536 per tick, 8.16 rate units) */
    $"2A0A"           /* 00EC  NOTE A#4(466.1Hz) dur=10 */
    $"80FF A000"      /* 00EE  SLIDE -24576 (/65536 per tick, 8.16 rate units) */
    $"3A08"           /* 00F2  NOTE A#5(932.2Hz) dur=8 */
    $"3808"           /* 00F4  NOTE G#5(830.5Hz) dur=8 */
    $"3608"           /* 00F6  NOTE F#5(739.9Hz) dur=8 */
    $"3408"           /* 00F8  NOTE E5(659.2Hz) dur=8 */
    $"3308"           /* 00FA  NOTE D#5(622.2Hz) dur=8 */
    $"FF"             /* 00FC  END */
    $"00"             /* 00FD  not reached from any entry */
    /* Entry #5: EFFECT (single voice, game VBL synth) */
    $"8000 7800"      /* 00FE  SLIDE +30720 (/65536 per tick, 8.16 rate units) */
    $"1B0A"           /* 0102  NOTE B3(246.9Hz) dur=10 */
    $"80FF E000"      /* 0104  SLIDE -8192 (/65536 per tick, 8.16 rate units) */
    $"331A"           /* 0108  NOTE D#5(622.2Hz) dur=26 */
    $"FF"             /* 010A  END */
    $"00"             /* 010B  not reached from any entry */
    /* Entry #6: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 010C  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 010E  MASK = 0x00 */
    $"8408"           /* 0110  MASKDELTA +8 per tick */
    $"8110 0010"      /* 0112  RAWRATE 0x1000 dur=16 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"8400"           /* 0116  MASKDELTA +0 per tick */
    $"8116 CF60"      /* 0118  RAWRATE 0x16cf dur=96 (tone 7.75 Hz / noise clock 1983 Hz) */
    $"837F"           /* 011C  MASK = 0x7f */
    $"84FC"           /* 011E  MASKDELTA -4 per tick */
    $"8116 CF18"      /* 0120  RAWRATE 0x16cf dur=24 (tone 7.75 Hz / noise clock 1983 Hz) */
    $"FF"             /* 0124  END */
    $"00"             /* 0125  not reached from any entry */
    /* Entry #7: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 0126  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 0128  MASK = 0x00 */
    $"8410"           /* 012A  MASKDELTA +16 per tick */
    $"8130 0006"      /* 012C  RAWRATE 0x3000 dur=6 (tone 16.30 Hz / noise clock 4173 Hz) */
    $"8318"           /* 0130  MASK = 0x18 */
    $"8400"           /* 0132  MASKDELTA +0 per tick */
    $"8189 AB20"      /* 0134  RAWRATE 0x89ab dur=32 (tone 46.75 Hz / noise clock 11967 Hz) */
    $"FF"             /* 0138  END */
    $"00"             /* 0139  not reached from any entry */
    /* Entry #8: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 013A  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 013C  MASK = 0x00 */
    $"8408"           /* 013E  MASKDELTA +8 per tick */
    $"81C8 8810"      /* 0140  RAWRATE 0xc888 dur=16 (tone 68.09 Hz / noise clock 17432 Hz) */
    $"80FF FF40"      /* 0144  SLIDE -192 (/65536 per tick, 8.16 rate units) */
    $"81C8 8806"      /* 0148  RAWRATE 0xc888 dur=6 (tone 68.09 Hz / noise clock 17432 Hz) */
    $"FF"             /* 014C  END */
    $"00"             /* 014D  not reached from any entry */
    /* Entry #9: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 014E  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8123 2303"      /* 0150  RAWRATE 0x2323 dur=3 (tone 11.93 Hz / noise clock 3054 Hz) */
    $"0C03"           /* 0154  NOTE rest dur=3 */
    $"8300"           /* 0156  MASK = 0x00 */
    $"840E"           /* 0158  MASKDELTA +14 per tick */
    $"8000 1000"      /* 015A  SLIDE +4096 (/65536 per tick, 8.16 rate units) */
    $"8110 0010"      /* 015E  RAWRATE 0x1000 dur=16 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"FF"             /* 0162  END */
    $"00"             /* 0163  not reached from any entry */
};

/* sound bank: Biathlon (CODE 15) */
resource 'SndT' (400) {
    {   /* entries: Play(n) starts entry n */
        MUSIC + 0x000C;         /* #0 */
        EFFECT + 0x00EA;        /* #1 */
        EFFECT + 0x00AE;        /* #2 */
        EFFECT + 0x00CA;        /* #3 */
        EFFECT + 0x009A;        /* #4 */
        EFFECT + 0x00D4         /* #5 */
    },
    /* Entry #0: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"1010 0C0C"      /* 000C  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"0C0C 0C18"      /* 0010  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 0014  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"1010 100C"      /* 0018  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=C3(130.8Hz) dur=12 */
    $"0C0C 0C18"      /* 001C  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 0020  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"1010 100C"      /* 0024  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=C3(130.8Hz) dur=12 */
    $"0C0C 0C18"      /* 0028  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 002C  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"1010 100C"      /* 0030  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=C3(130.8Hz) dur=12 */
    $"0C0C 0C18"      /* 0034  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 0038  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"0717 1760"      /* 003C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G3(196.0Hz) dur=96 */
    $"1017 2060"      /* 0040  v1=C3(130.8Hz) v2=G3(196.0Hz) v3/4=C4(261.6Hz) dur=96 */
    $"1420 2790"      /* 0044  v1=E3(164.8Hz) v2=C4(261.6Hz) v3/4=G4(391.9Hz) dur=144 */
    $"1417 2018"      /* 0048  v1=E3(164.8Hz) v2=G3(196.0Hz) v3/4=C4(261.6Hz) dur=24 */
    $"1420 2718"      /* 004C  v1=E3(164.8Hz) v2=C4(261.6Hz) v3/4=G4(391.9Hz) dur=24 */
    $"1520 2718"      /* 0050  v1=F3(174.6Hz) v2=C4(261.6Hz) v3/4=G4(391.9Hz) dur=24 */
    $"1525 2918"      /* 0054  v1=F3(174.6Hz) v2=F4(349.2Hz) v3/4=A4(439.9Hz) dur=24 */
    $"1519 2530"      /* 0058  v1=F3(174.6Hz) v2=A3(220.0Hz) v3/4=F4(349.2Hz) dur=48 */
    $"1519 2548"      /* 005C  v1=F3(174.6Hz) v2=A3(220.0Hz) v3/4=F4(349.2Hz) dur=72 */
    $"0505 0518"      /* 0060  v1=F2(87.3Hz) v2=F2(87.3Hz) v3/4=F2(87.3Hz) dur=24 */
    $"1019 20C0"      /* 0064  v1=C3(130.8Hz) v2=A3(220.0Hz) v3/4=C4(261.6Hz) dur=192 */
    $"1010 100C"      /* 0068  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=C3(130.8Hz) dur=12 */
    $"0C0C 0C18"      /* 006C  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 0070  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"1010 100C"      /* 0074  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=C3(130.8Hz) dur=12 */
    $"0C0C 0C18"      /* 0078  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 007C  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"1010 100C"      /* 0080  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=C3(130.8Hz) dur=12 */
    $"0C0C 0C18"      /* 0084  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 0088  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"1010 100C"      /* 008C  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=C3(130.8Hz) dur=12 */
    $"0C0C 0C18"      /* 0090  v1=rest v2=rest v3/4=rest dur=24 */
    $"1010 0C0C"      /* 0094  v1=C3(130.8Hz) v2=C3(130.8Hz) v3/4=rest dur=12 */
    $"8546"           /* 0098  LOOP -> 000c (forever) */
    /* Entry #4: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 009A  SYNTH NOISE (LFSR seed 0x57a8) */
    $"84F0"           /* 009C  MASKDELTA -16 per tick */
    $"8133 3305"      /* 009E  RAWRATE 0x3333 dur=5 (tone 17.39 Hz / noise clock 4451 Hz) */
    $"80FF FF00"      /* 00A2  SLIDE -256 (/65536 per tick, 8.16 rate units) */
    $"8145 670A"      /* 00A6  RAWRATE 0x4567 dur=10 (tone 23.57 Hz / noise clock 6033 Hz) */
    $"8800 00F6"      /* 00AA  CALL 00f6 */
    /* Entry #2: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 00AE  SYNTH NOISE (LFSR seed 0x57a8) */
    $"836F"           /* 00B0  MASK = 0x6f */
    $"8158 9A01"      /* 00B2  RAWRATE 0x589a dur=1 (tone 30.09 Hz / noise clock 7702 Hz) */
    $"0C01"           /* 00B6  NOTE rest dur=1 */
    $"833F"           /* 00B8  MASK = 0x3f */
    $"8178 9A01"      /* 00BA  RAWRATE 0x789a dur=1 (tone 40.95 Hz / noise clock 10484 Hz) */
    $"0C01"           /* 00BE  NOTE rest dur=1 */
    $"832F"           /* 00C0  MASK = 0x2f */
    $"8188 9A01"      /* 00C2  RAWRATE 0x889a dur=1 (tone 46.39 Hz / noise clock 11875 Hz) */
    $"8800 00F6"      /* 00C6  CALL 00f6 */
    /* Entry #3: EFFECT (single voice, game VBL synth) */
    $"7B01"           /* 00CA  NOTE B9(15802.1Hz) dur=1 */
    $"8701"           /* 00CC  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8133 3302"      /* 00CE  RAWRATE 0x3333 dur=2 (tone 17.39 Hz / noise clock 4451 Hz) */
    $"FF"             /* 00D2  END */
    $"00"             /* 00D3  not reached from any entry */
    /* Entry #5: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 00D4  SYNTH NOISE (LFSR seed 0x57a8) */
    $"832F"           /* 00D6  MASK = 0x2f */
    $"8177 6501"      /* 00D8  RAWRATE 0x7765 dur=1 (tone 40.54 Hz / noise clock 10379 Hz) */
    $"0C01"           /* 00DC  NOTE rest dur=1 */
    $"8000 0555"      /* 00DE  SLIDE +1365 (/65536 per tick, 8.16 rate units) */
    $"84FE"           /* 00E2  MASKDELTA -2 per tick */
    $"8143 2117"      /* 00E4  RAWRATE 0x4321 dur=23 (tone 22.79 Hz / noise clock 5835 Hz) */
    $"FF"             /* 00E8  END */
    $"00"             /* 00E9  not reached from any entry */
    /* Entry #1: EFFECT (single voice, game VBL synth) */
    $"80FF DC00"      /* 00EA  SLIDE -9216 (/65536 per tick, 8.16 rate units) */
    $"0905"           /* 00EE  NOTE A2(110.0Hz) dur=5 */
    $"0C05"           /* 00F0  NOTE rest dur=5 */
    $"0906"           /* 00F2  NOTE A2(110.0Hz) dur=6 */
    $"FF"             /* 00F4  END */
    $"00"             /* 00F5  not reached from any entry */
    /* Subroutine @00f6 */
    $"8200"           /* 00F6  SLIDE OFF */
    $"82FF"           /* 00F8  SLIDE OFF */
    $"8400"           /* 00FA  MASKDELTA +0 per tick */
    $"8700"           /* 00FC  SYNTH WAVE */
    $"0C10"           /* 00FE  NOTE rest dur=16 */
    $"89"             /* 0100  RETURN */
    $"00"             /* 0101  not reached from any entry */
};

/* sound bank: Bobsled (CODE 8) */
resource 'SndT' (502) {
    {   /* entries: Play(n) starts entry n */
        EFFECT + 0x0008;        /* #0 */
        EFFECT + 0x0078;        /* #1 */
        EFFECT + 0x0090;        /* #2 */
        EFFECT + 0x00A8         /* #3 */
    },
    /* Entry #0: EFFECT (single voice, game VBL synth) */
    $"84E0"           /* 0008  MASKDELTA -32 per tick */
    $"8A02"           /* 000A  TRANSPOSE +2 semitones */
    $"8800 002E"      /* 000C  CALL 002e */
    $"8800 002E"      /* 0010  CALL 002e */
    $"8800 002E"      /* 0014  CALL 002e */
    $"8A00"           /* 0018  TRANSPOSE +0 semitones */
    $"8800 002E"      /* 001A  CALL 002e */
    $"8A02"           /* 001E  TRANSPOSE +2 semitones */
    $"8800 002E"      /* 0020  CALL 002e */
    $"8800 002E"      /* 0024  CALL 002e */
    $"8800 0052"      /* 0028  CALL 0052 */
    $"8510"           /* 002C  LOOP -> 000c (forever) */
    /* Subroutine @002e */
    $"8700"           /* 002E  SYNTH WAVE */
    $"0708"           /* 0030  NOTE G2(98.0Hz) dur=8 */
    $"1208"           /* 0032  NOTE D3(146.8Hz) dur=8 */
    $"2208"           /* 0034  NOTE D4(293.6Hz) dur=8 */
    $"0708"           /* 0036  NOTE G2(98.0Hz) dur=8 */
    $"2008"           /* 0038  NOTE C4(261.6Hz) dur=8 */
    $"1B08"           /* 003A  NOTE B3(246.9Hz) dur=8 */
    $"1708"           /* 003C  NOTE G3(196.0Hz) dur=8 */
    $"2708"           /* 003E  NOTE G4(391.9Hz) dur=8 */
    $"0708"           /* 0040  NOTE G2(98.0Hz) dur=8 */
    $"1208"           /* 0042  NOTE D3(146.8Hz) dur=8 */
    $"2208"           /* 0044  NOTE D4(293.6Hz) dur=8 */
    $"0708"           /* 0046  NOTE G2(98.0Hz) dur=8 */
    $"2008"           /* 0048  NOTE C4(261.6Hz) dur=8 */
    $"1B08"           /* 004A  NOTE B3(246.9Hz) dur=8 */
    $"1708"           /* 004C  NOTE G3(196.0Hz) dur=8 */
    $"0C08"           /* 004E  NOTE rest dur=8 */
    $"89"             /* 0050  RETURN */
    $"00"             /* 0051  not reached from any entry */
    /* Subroutine @0052 */
    $"80FF F800"      /* 0052  SLIDE -2048 (/65536 per tick, 8.16 rate units) */
    $"8701"           /* 0056  SYNTH NOISE (LFSR seed 0x57a8) */
    $"7408"           /* 0058  NOTE E9(10546.6Hz) dur=8 */
    $"0C08"           /* 005A  NOTE rest dur=8 */
    $"7408"           /* 005C  NOTE E9(10546.6Hz) dur=8 */
    $"0C08"           /* 005E  NOTE rest dur=8 */
    $"7420"           /* 0060  NOTE E9(10546.6Hz) dur=32 */
    $"7408"           /* 0062  NOTE E9(10546.6Hz) dur=8 */
    $"7210"           /* 0064  NOTE D9(9396.0Hz) dur=16 */
    $"7408"           /* 0066  NOTE E9(10546.6Hz) dur=8 */
    $"7210"           /* 0068  NOTE D9(9396.0Hz) dur=16 */
    $"7408"           /* 006A  NOTE E9(10546.6Hz) dur=8 */
    $"7208"           /* 006C  NOTE D9(9396.0Hz) dur=8 */
    $"7420"           /* 006E  NOTE E9(10546.6Hz) dur=32 */
    $"7220"           /* 0070  NOTE D9(9396.0Hz) dur=32 */
    $"8200"           /* 0072  SLIDE OFF */
    $"7440"           /* 0074  NOTE E9(10546.6Hz) dur=64 */
    $"89"             /* 0076  RETURN */
    $"00"             /* 0077  not reached from any entry */
    /* Entry #1: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 0078  SYNTH NOISE (LFSR seed 0x57a8) */
    $"832F"           /* 007A  MASK = 0x2f */
    $"8110 0010"      /* 007C  RAWRATE 0x1000 dur=16 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"8000 02AD"      /* 0080  SLIDE +685 (/65536 per tick, 8.16 rate units) */
    $"8110 000F"      /* 0084  RAWRATE 0x1000 dur=15 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"8200"           /* 0088  SLIDE OFF */
    $"8138 23FE"      /* 008A  RAWRATE 0x3823 dur=254 (tone 19.06 Hz / noise clock 4880 Hz) */
    $"8502"           /* 008E  LOOP -> 008a (forever) */
    /* Entry #2: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 0090  SYNTH NOISE (LFSR seed 0x57a8) */
    $"832F"           /* 0092  MASK = 0x2f */
    $"8138 2308"      /* 0094  RAWRATE 0x3823 dur=8 (tone 19.06 Hz / noise clock 4880 Hz) */
    $"80FF FD53"      /* 0098  SLIDE -685 (/65536 per tick, 8.16 rate units) */
    $"8138 2310"      /* 009C  RAWRATE 0x3823 dur=16 (tone 19.06 Hz / noise clock 4880 Hz) */
    $"8200"           /* 00A0  SLIDE OFF */
    $"8110 00FE"      /* 00A2  RAWRATE 0x1000 dur=254 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"8502"           /* 00A6  LOOP -> 00a2 (forever) */
    /* Entry #3: EFFECT (single voice, game VBL synth) */
    $"80FF 3456"      /* 00A8  SLIDE -52138 (/65536 per tick, 8.16 rate units) */
    $"7103"           /* 00AC  NOTE C#9(8868.6Hz) dur=3 */
    $"7404"           /* 00AE  NOTE E9(10546.6Hz) dur=4 */
    $"7905"           /* 00B0  NOTE A9(14078.1Hz) dur=5 */
    $"7B06"           /* 00B2  NOTE B9(15802.1Hz) dur=6 */
    $"8701"           /* 00B4  SYNTH NOISE (LFSR seed 0x57a8) */
    $"80FF FC00"      /* 00B6  SLIDE -1024 (/65536 per tick, 8.16 rate units) */
    $"8162 3404"      /* 00BA  RAWRATE 0x6234 dur=4 (tone 33.35 Hz / noise clock 8537 Hz) */
    $"84FF"           /* 00BE  MASKDELTA -1 per tick */
    $"83D0"           /* 00C0  MASK = 0xd0 */
    $"8112 340A"      /* 00C2  RAWRATE 0x1234 dur=10 (tone 6.18 Hz / noise clock 1582 Hz) */
    $"8133 2206"      /* 00C6  RAWRATE 0x3322 dur=6 (tone 17.36 Hz / noise clock 4445 Hz) */
    $"81FF FF71"      /* 00CA  RAWRATE 0xffff dur=113 (tone 86.93 Hz / noise clock 22254 Hz) */
    $"8122 344F"      /* 00CE  RAWRATE 0x2234 dur=79 (tone 11.61 Hz / noise clock 2973 Hz) */
    $"FF"             /* 00D2  END */
    $"00"             /* 00D3  not reached from any entry */
};

/* sound bank: Figure Skating (CODE 7) */
resource 'SndT' (600) {
    {   /* entries: Play(n) starts entry n */
        EFFECT + 0x000A;        /* #0 */
        EFFECT + 0x0006;        /* #1 */
        EFFECT + 0x000C         /* #2 */
    },
    /* Entry #1: EFFECT (single voice, game VBL synth) */
    $"6B01"           /* 0006  NOTE B8(7901.1Hz) dur=1 */
    $"7B01"           /* 0008  NOTE B9(15802.1Hz) dur=1 */
    /* Entry #0: EFFECT (single voice, game VBL synth) */
    $"FF"             /* 000A  END */
    $"00"             /* 000B  not reached from any entry */
    /* Entry #2: EFFECT (single voice, game VBL synth) */
    $"8000 0018"      /* 000C  SLIDE +24 (/65536 per tick, 8.16 rate units) */
    $"1A14"           /* 0010  NOTE A#3(233.0Hz) dur=20 */
    $"2314"           /* 0012  NOTE D#4(311.1Hz) dur=20 */
    $"2714"           /* 0014  NOTE G4(391.9Hz) dur=20 */
    $"2832"           /* 0016  NOTE G#4(415.2Hz) dur=50 */
    $"0C02"           /* 0018  NOTE rest dur=2 */
    $"2706"           /* 001A  NOTE G4(391.9Hz) dur=6 */
    $"0C03"           /* 001C  NOTE rest dur=3 */
    $"274F"           /* 001E  NOTE G4(391.9Hz) dur=79 */
    $"0C28"           /* 0020  NOTE rest dur=40 */
    $"1A14"           /* 0022  NOTE A#3(233.0Hz) dur=20 */
    $"2314"           /* 0024  NOTE D#4(311.1Hz) dur=20 */
    $"2714"           /* 0026  NOTE G4(391.9Hz) dur=20 */
    $"2814"           /* 0028  NOTE G#4(415.2Hz) dur=20 */
    $"271B"           /* 002A  NOTE G4(391.9Hz) dur=27 */
    $"0C03"           /* 002C  NOTE rest dur=3 */
    $"250A"           /* 002E  NOTE F4(349.2Hz) dur=10 */
    $"2A28"           /* 0030  NOTE A#4(466.1Hz) dur=40 */
    $"2314"           /* 0032  NOTE D#4(311.1Hz) dur=20 */
    $"0C14"           /* 0034  NOTE rest dur=20 */
    $"1A0A"           /* 0036  NOTE A#3(233.0Hz) dur=10 */
    $"200A"           /* 0038  NOTE C4(261.6Hz) dur=10 */
    $"220A"           /* 003A  NOTE D4(293.6Hz) dur=10 */
    $"230A"           /* 003C  NOTE D#4(311.1Hz) dur=10 */
    $"240A"           /* 003E  NOTE E4(329.6Hz) dur=10 */
    $"270A"           /* 0040  NOTE G4(391.9Hz) dur=10 */
    $"240A"           /* 0042  NOTE E4(329.6Hz) dur=10 */
    $"270A"           /* 0044  NOTE G4(391.9Hz) dur=10 */
    $"2514"           /* 0046  NOTE F4(349.2Hz) dur=20 */
    $"0C14"           /* 0048  NOTE rest dur=20 */
    $"210A"           /* 004A  NOTE C#4(277.1Hz) dur=10 */
    $"230A"           /* 004C  NOTE D#4(311.1Hz) dur=10 */
    $"240A"           /* 004E  NOTE E4(329.6Hz) dur=10 */
    $"250A"           /* 0050  NOTE F4(349.2Hz) dur=10 */
    $"270A"           /* 0052  NOTE G4(391.9Hz) dur=10 */
    $"2A0A"           /* 0054  NOTE A#4(466.1Hz) dur=10 */
    $"270A"           /* 0056  NOTE G4(391.9Hz) dur=10 */
    $"2A0A"           /* 0058  NOTE A#4(466.1Hz) dur=10 */
    $"2814"           /* 005A  NOTE G#4(415.2Hz) dur=20 */
    $"0C14"           /* 005C  NOTE rest dur=20 */
    $"250A"           /* 005E  NOTE F4(349.2Hz) dur=10 */
    $"270A"           /* 0060  NOTE G4(391.9Hz) dur=10 */
    $"280A"           /* 0062  NOTE G#4(415.2Hz) dur=10 */
    $"2A0A"           /* 0064  NOTE A#4(466.1Hz) dur=10 */
    $"2B0A"           /* 0066  NOTE B4(493.8Hz) dur=10 */
    $"320A"           /* 0068  NOTE D5(587.2Hz) dur=10 */
    $"300A"           /* 006A  NOTE C5(523.2Hz) dur=10 */
    $"2B0A"           /* 006C  NOTE B4(493.8Hz) dur=10 */
    $"300A"           /* 006E  NOTE C5(523.2Hz) dur=10 */
    $"320A"           /* 0070  NOTE D5(587.2Hz) dur=10 */
    $"350A"           /* 0072  NOTE F5(698.4Hz) dur=10 */
    $"330A"           /* 0074  NOTE D#5(622.2Hz) dur=10 */
    $"320A"           /* 0076  NOTE D5(587.2Hz) dur=10 */
    $"330A"           /* 0078  NOTE D#5(622.2Hz) dur=10 */
    $"300A"           /* 007A  NOTE C5(523.2Hz) dur=10 */
    $"280A"           /* 007C  NOTE G#4(415.2Hz) dur=10 */
    $"2728"           /* 007E  NOTE G4(391.9Hz) dur=40 */
    $"251E"           /* 0080  NOTE F4(349.2Hz) dur=30 */
    $"240A"           /* 0082  NOTE E4(329.6Hz) dur=10 */
    $"230A"           /* 0084  NOTE D#4(311.1Hz) dur=10 */
    $"220A"           /* 0086  NOTE D4(293.6Hz) dur=10 */
    $"200A"           /* 0088  NOTE C4(261.6Hz) dur=10 */
    $"1B0A"           /* 008A  NOTE B3(246.9Hz) dur=10 */
    $"1A14"           /* 008C  NOTE A#3(233.0Hz) dur=20 */
    $"2314"           /* 008E  NOTE D#4(311.1Hz) dur=20 */
    $"2714"           /* 0090  NOTE G4(391.9Hz) dur=20 */
    $"2836"           /* 0092  NOTE G#4(415.2Hz) dur=54 */
    $"2704"           /* 0094  NOTE G4(391.9Hz) dur=4 */
    $"0C03"           /* 0096  NOTE rest dur=3 */
    $"274F"           /* 0098  NOTE G4(391.9Hz) dur=79 */
    $"0C28"           /* 009A  NOTE rest dur=40 */
    $"1A14"           /* 009C  NOTE A#3(233.0Hz) dur=20 */
    $"2314"           /* 009E  NOTE D#4(311.1Hz) dur=20 */
    $"2714"           /* 00A0  NOTE G4(391.9Hz) dur=20 */
    $"2814"           /* 00A2  NOTE G#4(415.2Hz) dur=20 */
    $"271E"           /* 00A4  NOTE G4(391.9Hz) dur=30 */
    $"250A"           /* 00A6  NOTE F4(349.2Hz) dur=10 */
    $"2A28"           /* 00A8  NOTE A#4(466.1Hz) dur=40 */
    $"2314"           /* 00AA  NOTE D#4(311.1Hz) dur=20 */
    $"0C14"           /* 00AC  NOTE rest dur=20 */
    $"230A"           /* 00AE  NOTE D#4(311.1Hz) dur=10 */
    $"250A"           /* 00B0  NOTE F4(349.2Hz) dur=10 */
    $"270A"           /* 00B2  NOTE G4(391.9Hz) dur=10 */
    $"290A"           /* 00B4  NOTE A4(439.9Hz) dur=10 */
    $"2A0A"           /* 00B6  NOTE A#4(466.1Hz) dur=10 */
    $"300A"           /* 00B8  NOTE C5(523.2Hz) dur=10 */
    $"290A"           /* 00BA  NOTE A4(439.9Hz) dur=10 */
    $"300A"           /* 00BC  NOTE C5(523.2Hz) dur=10 */
    $"2A14"           /* 00BE  NOTE A#4(466.1Hz) dur=20 */
    $"0C14"           /* 00C0  NOTE rest dur=20 */
    $"280A"           /* 00C2  NOTE G#4(415.2Hz) dur=10 */
    $"290A"           /* 00C4  NOTE A4(439.9Hz) dur=10 */
    $"2A0A"           /* 00C6  NOTE A#4(466.1Hz) dur=10 */
    $"300A"           /* 00C8  NOTE C5(523.2Hz) dur=10 */
    $"320A"           /* 00CA  NOTE D5(587.2Hz) dur=10 */
    $"330A"           /* 00CC  NOTE D#5(622.2Hz) dur=10 */
    $"310A"           /* 00CE  NOTE C#5(554.3Hz) dur=10 */
    $"330A"           /* 00D0  NOTE D#5(622.2Hz) dur=10 */
    $"3214"           /* 00D2  NOTE D5(587.2Hz) dur=20 */
    $"0C14"           /* 00D4  NOTE rest dur=20 */
    $"310A"           /* 00D6  NOTE C#5(554.3Hz) dur=10 */
    $"320A"           /* 00D8  NOTE D5(587.2Hz) dur=10 */
    $"340A"           /* 00DA  NOTE E5(659.2Hz) dur=10 */
    $"360A"           /* 00DC  NOTE F#5(739.9Hz) dur=10 */
    $"370A"           /* 00DE  NOTE G5(783.9Hz) dur=10 */
    $"390A"           /* 00E0  NOTE A5(879.9Hz) dur=10 */
    $"3A0A"           /* 00E2  NOTE A#5(932.2Hz) dur=10 */
    $"360A"           /* 00E4  NOTE F#5(739.9Hz) dur=10 */
    $"390A"           /* 00E6  NOTE A5(879.9Hz) dur=10 */
    $"370A"           /* 00E8  NOTE G5(783.9Hz) dur=10 */
    $"3A0A"           /* 00EA  NOTE A#5(932.2Hz) dur=10 */
    $"360A"           /* 00EC  NOTE F#5(739.9Hz) dur=10 */
    $"390A"           /* 00EE  NOTE A5(879.9Hz) dur=10 */
    $"370A"           /* 00F0  NOTE G5(783.9Hz) dur=10 */
    $"3A0A"           /* 00F2  NOTE A#5(932.2Hz) dur=10 */
    $"370A"           /* 00F4  NOTE G5(783.9Hz) dur=10 */
    $"3A0A"           /* 00F6  NOTE A#5(932.2Hz) dur=10 */
    $"370A"           /* 00F8  NOTE G5(783.9Hz) dur=10 */
    $"3A0A"           /* 00FA  NOTE A#5(932.2Hz) dur=10 */
    $"370A"           /* 00FC  NOTE G5(783.9Hz) dur=10 */
    $"3A0A"           /* 00FE  NOTE A#5(932.2Hz) dur=10 */
    $"360A"           /* 0100  NOTE F#5(739.9Hz) dur=10 */
    $"370A"           /* 0102  NOTE G5(783.9Hz) dur=10 */
    $"2A0A"           /* 0104  NOTE A#4(466.1Hz) dur=10 */
    $"300A"           /* 0106  NOTE C5(523.2Hz) dur=10 */
    $"320A"           /* 0108  NOTE D5(587.2Hz) dur=10 */
    $"330A"           /* 010A  NOTE D#5(622.2Hz) dur=10 */
    $"350A"           /* 010C  NOTE F5(698.4Hz) dur=10 */
    $"3728"           /* 010E  NOTE G5(783.9Hz) dur=40 */
    $"3214"           /* 0110  NOTE D5(587.2Hz) dur=20 */
    $"3528"           /* 0112  NOTE F5(698.4Hz) dur=40 */
    $"3014"           /* 0114  NOTE C5(523.2Hz) dur=20 */
    $"3328"           /* 0116  NOTE D#5(622.2Hz) dur=40 */
    $"2814"           /* 0118  NOTE G#4(415.2Hz) dur=20 */
    $"4207"           /* 011A  NOTE D6(1174.5Hz) dur=7 */
    $"4307"           /* 011C  NOTE D#6(1244.4Hz) dur=7 */
    $"4206"           /* 011E  NOTE D6(1174.5Hz) dur=6 */
    $"4114"           /* 0120  NOTE C#6(1108.6Hz) dur=20 */
    $"4214"           /* 0122  NOTE D6(1174.5Hz) dur=20 */
    $"3828"           /* 0124  NOTE G#5(830.5Hz) dur=40 */
    $"3314"           /* 0126  NOTE D#5(622.2Hz) dur=20 */
    $"3728"           /* 0128  NOTE G5(783.9Hz) dur=40 */
    $"3214"           /* 012A  NOTE D5(587.2Hz) dur=20 */
    $"3528"           /* 012C  NOTE F5(698.4Hz) dur=40 */
    $"2A14"           /* 012E  NOTE A#4(466.1Hz) dur=20 */
    $"4307"           /* 0130  NOTE D#6(1244.4Hz) dur=7 */
    $"4507"           /* 0132  NOTE F6(1396.7Hz) dur=7 */
    $"4306"           /* 0134  NOTE D#6(1244.4Hz) dur=6 */
    $"4214"           /* 0136  NOTE D6(1174.5Hz) dur=20 */
    $"4314"           /* 0138  NOTE D#6(1244.4Hz) dur=20 */
    $"3728"           /* 013A  NOTE G5(783.9Hz) dur=40 */
    $"3214"           /* 013C  NOTE D5(587.2Hz) dur=20 */
    $"3528"           /* 013E  NOTE F5(698.4Hz) dur=40 */
    $"3014"           /* 0140  NOTE C5(523.2Hz) dur=20 */
    $"3328"           /* 0142  NOTE D#5(622.2Hz) dur=40 */
    $"2814"           /* 0144  NOTE G#4(415.2Hz) dur=20 */
    $"4207"           /* 0146  NOTE D6(1174.5Hz) dur=7 */
    $"4307"           /* 0148  NOTE D#6(1244.4Hz) dur=7 */
    $"4206"           /* 014A  NOTE D6(1174.5Hz) dur=6 */
    $"4114"           /* 014C  NOTE C#6(1108.6Hz) dur=20 */
    $"4214"           /* 014E  NOTE D6(1174.5Hz) dur=20 */
    $"3828"           /* 0150  NOTE G#5(830.5Hz) dur=40 */
    $"3314"           /* 0152  NOTE D#5(622.2Hz) dur=20 */
    $"3828"           /* 0154  NOTE G#5(830.5Hz) dur=40 */
    $"3414"           /* 0156  NOTE E5(659.2Hz) dur=20 */
    $"3828"           /* 0158  NOTE G#5(830.5Hz) dur=40 */
    $"3514"           /* 015A  NOTE F5(698.4Hz) dur=20 */
    $"3A0A"           /* 015C  NOTE A#5(932.2Hz) dur=10 */
    $"2A0A"           /* 015E  NOTE A#4(466.1Hz) dur=10 */
    $"300A"           /* 0160  NOTE C5(523.2Hz) dur=10 */
    $"320A"           /* 0162  NOTE D5(587.2Hz) dur=10 */
    $"330A"           /* 0164  NOTE D#5(622.2Hz) dur=10 */
    $"350A"           /* 0166  NOTE F5(698.4Hz) dur=10 */
    $"1A14"           /* 0168  NOTE A#3(233.0Hz) dur=20 */
    $"2314"           /* 016A  NOTE D#4(311.1Hz) dur=20 */
    $"2714"           /* 016C  NOTE G4(391.9Hz) dur=20 */
    $"2828"           /* 016E  NOTE G#4(415.2Hz) dur=40 */
    $"2714"           /* 0170  NOTE G4(391.9Hz) dur=20 */
    $"1A14"           /* 0172  NOTE A#3(233.0Hz) dur=20 */
    $"2314"           /* 0174  NOTE D#4(311.1Hz) dur=20 */
    $"2714"           /* 0176  NOTE G4(391.9Hz) dur=20 */
    $"2828"           /* 0178  NOTE G#4(415.2Hz) dur=40 */
    $"2A14"           /* 017A  NOTE A#4(466.1Hz) dur=20 */
    $"3314"           /* 017C  NOTE D#5(622.2Hz) dur=20 */
    $"3208"           /* 017E  NOTE D5(587.2Hz) dur=8 */
    $"3306"           /* 0180  NOTE D#5(622.2Hz) dur=6 */
    $"3206"           /* 0182  NOTE D5(587.2Hz) dur=6 */
    $"3014"           /* 0184  NOTE C5(523.2Hz) dur=20 */
    $"3314"           /* 0186  NOTE D#5(622.2Hz) dur=20 */
    $"3208"           /* 0188  NOTE D5(587.2Hz) dur=8 */
    $"3306"           /* 018A  NOTE D#5(622.2Hz) dur=6 */
    $"3206"           /* 018C  NOTE D5(587.2Hz) dur=6 */
    $"3014"           /* 018E  NOTE C5(523.2Hz) dur=20 */
    $"3314"           /* 0190  NOTE D#5(622.2Hz) dur=20 */
    $"3206"           /* 0192  NOTE D5(587.2Hz) dur=6 */
    $"3306"           /* 0194  NOTE D#5(622.2Hz) dur=6 */
    $"3208"           /* 0196  NOTE D5(587.2Hz) dur=8 */
    $"3014"           /* 0198  NOTE C5(523.2Hz) dur=20 */
    $"3314"           /* 019A  NOTE D#5(622.2Hz) dur=20 */
    $"3208"           /* 019C  NOTE D5(587.2Hz) dur=8 */
    $"3306"           /* 019E  NOTE D#5(622.2Hz) dur=6 */
    $"3206"           /* 01A0  NOTE D5(587.2Hz) dur=6 */
    $"3014"           /* 01A2  NOTE C5(523.2Hz) dur=20 */
    $"1A14"           /* 01A4  NOTE A#3(233.0Hz) dur=20 */
    $"2316"           /* 01A6  NOTE D#4(311.1Hz) dur=22 */
    $"2718"           /* 01A8  NOTE G4(391.9Hz) dur=24 */
    $"281A"           /* 01AA  NOTE G#4(415.2Hz) dur=26 */
    $"2A30"           /* 01AC  NOTE A#4(466.1Hz) dur=48 */
    $"3321"           /* 01AE  NOTE D#5(622.2Hz) dur=33 */
    $"0C07"           /* 01B0  NOTE rest dur=7 */
    $"3307"           /* 01B2  NOTE D#5(622.2Hz) dur=7 */
    $"0C03"           /* 01B4  NOTE rest dur=3 */
    $"330D"           /* 01B6  NOTE D#5(622.2Hz) dur=13 */
    $"0C07"           /* 01B8  NOTE rest dur=7 */
    $"333C"           /* 01BA  NOTE D#5(622.2Hz) dur=60 */
    $"FF"             /* 01BC  END */
    $"FF"             /* 01BD  not reached from any entry */
};

/* sound bank: Free Skating (CODE 7) */
resource 'SndT' (601) {
    {   /* entries: Play(n) starts entry n */
        EFFECT + 0x000A;        /* #0 */
        EFFECT + 0x0006;        /* #1 */
        EFFECT + 0x0318         /* #2 */
    },
    /* Entry #1: EFFECT (single voice, game VBL synth) */
    $"6B01"           /* 0006  NOTE B8(7901.1Hz) dur=1 */
    $"7B01"           /* 0008  NOTE B9(15802.1Hz) dur=1 */
    /* Entry #0: EFFECT (single voice, game VBL synth) */
    $"FF"             /* 000A  END */
    $"00"             /* 000B  not reached from any entry */
    /* Subroutine @000c */
    $"838F"           /* 000C  MASK = 0x8f */
    $"220A"           /* 000E  NOTE D4(293.6Hz) dur=10 */
    $"835F"           /* 0010  MASK = 0x5f */
    $"220A"           /* 0012  NOTE D4(293.6Hz) dur=10 */
    $"83CF"           /* 0014  MASK = 0xcf */
    $"220A"           /* 0016  NOTE D4(293.6Hz) dur=10 */
    $"835F"           /* 0018  MASK = 0x5f */
    $"220A"           /* 001A  NOTE D4(293.6Hz) dur=10 */
    $"838F"           /* 001C  MASK = 0x8f */
    $"220A"           /* 001E  NOTE D4(293.6Hz) dur=10 */
    $"835F"           /* 0020  MASK = 0x5f */
    $"220A"           /* 0022  NOTE D4(293.6Hz) dur=10 */
    $"83CF"           /* 0024  MASK = 0xcf */
    $"220A"           /* 0026  NOTE D4(293.6Hz) dur=10 */
    $"835F"           /* 0028  MASK = 0x5f */
    $"220A"           /* 002A  NOTE D4(293.6Hz) dur=10 */
    $"83CF"           /* 002C  MASK = 0xcf */
    $"220A"           /* 002E  NOTE D4(293.6Hz) dur=10 */
    $"835F"           /* 0030  MASK = 0x5f */
    $"220A"           /* 0032  NOTE D4(293.6Hz) dur=10 */
    $"83CF"           /* 0034  MASK = 0xcf */
    $"200A"           /* 0036  NOTE C4(261.6Hz) dur=10 */
    $"1B0A"           /* 0038  NOTE B3(246.9Hz) dur=10 */
    $"1914"           /* 003A  NOTE A3(220.0Hz) dur=20 */
    $"1714"           /* 003C  NOTE G3(196.0Hz) dur=20 */
    $"2228"           /* 003E  NOTE D4(293.6Hz) dur=40 */
    $"200A"           /* 0040  NOTE C4(261.6Hz) dur=10 */
    $"1B0A"           /* 0042  NOTE B3(246.9Hz) dur=10 */
    $"190A"           /* 0044  NOTE A3(220.0Hz) dur=10 */
    $"170A"           /* 0046  NOTE G3(196.0Hz) dur=10 */
    $"838F"           /* 0048  MASK = 0x8f */
    $"150A"           /* 004A  NOTE F3(174.6Hz) dur=10 */
    $"83FF"           /* 004C  MASK = 0xff */
    $"150A"           /* 004E  NOTE F3(174.6Hz) dur=10 */
    $"837F"           /* 0050  MASK = 0x7f */
    $"150A"           /* 0052  NOTE F3(174.6Hz) dur=10 */
    $"83FF"           /* 0054  MASK = 0xff */
    $"150A"           /* 0056  NOTE F3(174.6Hz) dur=10 */
    $"838F"           /* 0058  MASK = 0x8f */
    $"150A"           /* 005A  NOTE F3(174.6Hz) dur=10 */
    $"83FF"           /* 005C  MASK = 0xff */
    $"150A"           /* 005E  NOTE F3(174.6Hz) dur=10 */
    $"837F"           /* 0060  MASK = 0x7f */
    $"150A"           /* 0062  NOTE F3(174.6Hz) dur=10 */
    $"837F"           /* 0064  MASK = 0x7f */
    $"150A"           /* 0066  NOTE F3(174.6Hz) dur=10 */
    $"0C28"           /* 0068  NOTE rest dur=40 */
    $"0A0A"           /* 006A  NOTE A#2(116.5Hz) dur=10 */
    $"070A"           /* 006C  NOTE G2(98.0Hz) dur=10 */
    $"090A"           /* 006E  NOTE A2(110.0Hz) dur=10 */
    $"0A0A"           /* 0070  NOTE A#2(116.5Hz) dur=10 */
    $"100A"           /* 0072  NOTE C3(130.8Hz) dur=10 */
    $"090A"           /* 0074  NOTE A2(110.0Hz) dur=10 */
    $"0A0A"           /* 0076  NOTE A#2(116.5Hz) dur=10 */
    $"100A"           /* 0078  NOTE C3(130.8Hz) dur=10 */
    $"120A"           /* 007A  NOTE D3(146.8Hz) dur=10 */
    $"0A0A"           /* 007C  NOTE A#2(116.5Hz) dur=10 */
    $"100A"           /* 007E  NOTE C3(130.8Hz) dur=10 */
    $"120A"           /* 0080  NOTE D3(146.8Hz) dur=10 */
    $"140A"           /* 0082  NOTE E3(164.8Hz) dur=10 */
    $"100A"           /* 0084  NOTE C3(130.8Hz) dur=10 */
    $"120A"           /* 0086  NOTE D3(146.8Hz) dur=10 */
    $"140A"           /* 0088  NOTE E3(164.8Hz) dur=10 */
    $"160A"           /* 008A  NOTE F#3(185.0Hz) dur=10 */
    $"120A"           /* 008C  NOTE D3(146.8Hz) dur=10 */
    $"140A"           /* 008E  NOTE E3(164.8Hz) dur=10 */
    $"160A"           /* 0090  NOTE F#3(185.0Hz) dur=10 */
    $"170A"           /* 0092  NOTE G3(196.0Hz) dur=10 */
    $"190A"           /* 0094  NOTE A3(220.0Hz) dur=10 */
    $"1B0A"           /* 0096  NOTE B3(246.9Hz) dur=10 */
    $"200A"           /* 0098  NOTE C4(261.6Hz) dur=10 */
    $"2214"           /* 009A  NOTE D4(293.6Hz) dur=20 */
    $"240A"           /* 009C  NOTE E4(329.6Hz) dur=10 */
    $"260A"           /* 009E  NOTE F#4(369.9Hz) dur=10 */
    $"2732"           /* 00A0  NOTE G4(391.9Hz) dur=50 */
    $"0C0A"           /* 00A2  NOTE rest dur=10 */
    $"2705"           /* 00A4  NOTE G4(391.9Hz) dur=5 */
    $"0C05"           /* 00A6  NOTE rest dur=5 */
    $"2705"           /* 00A8  NOTE G4(391.9Hz) dur=5 */
    $"0C05"           /* 00AA  NOTE rest dur=5 */
    $"270A"           /* 00AC  NOTE G4(391.9Hz) dur=10 */
    $"0C0A"           /* 00AE  NOTE rest dur=10 */
    $"270A"           /* 00B0  NOTE G4(391.9Hz) dur=10 */
    $"0C0A"           /* 00B2  NOTE rest dur=10 */
    $"2705"           /* 00B4  NOTE G4(391.9Hz) dur=5 */
    $"0C05"           /* 00B6  NOTE rest dur=5 */
    $"2705"           /* 00B8  NOTE G4(391.9Hz) dur=5 */
    $"0C05"           /* 00BA  NOTE rest dur=5 */
    $"2705"           /* 00BC  NOTE G4(391.9Hz) dur=5 */
    $"0C05"           /* 00BE  NOTE rest dur=5 */
    $"2705"           /* 00C0  NOTE G4(391.9Hz) dur=5 */
    $"0C05"           /* 00C2  NOTE rest dur=5 */
    $"2714"           /* 00C4  NOTE G4(391.9Hz) dur=20 */
    $"0C14"           /* 00C6  NOTE rest dur=20 */
    $"0705"           /* 00C8  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 00CA  NOTE rest dur=5 */
    $"0705"           /* 00CC  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 00CE  NOTE rest dur=5 */
    $"0705"           /* 00D0  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 00D2  NOTE rest dur=5 */
    $"0705"           /* 00D4  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 00D6  NOTE rest dur=5 */
    $"07A0"           /* 00D8  NOTE G2(98.0Hz) dur=160 */
    $"0C14"           /* 00DA  NOTE rest dur=20 */
    $"83CF"           /* 00DC  MASK = 0xcf */
    $"170A"           /* 00DE  NOTE G3(196.0Hz) dur=10 */
    $"220A"           /* 00E0  NOTE D4(293.6Hz) dur=10 */
    $"270A"           /* 00E2  NOTE G4(391.9Hz) dur=10 */
    $"83FF"           /* 00E4  MASK = 0xff */
    $"320A"           /* 00E6  NOTE D5(587.2Hz) dur=10 */
    $"4714"           /* 00E8  NOTE G6(1567.8Hz) dur=20 */
    $"89"             /* 00EA  RETURN */
    $"00"             /* 00EB  not reached from any entry */
    /* Subroutine @00ec */
    $"83FF"           /* 00EC  MASK = 0xff */
    $"80FF F500"      /* 00EE  SLIDE -2816 (/65536 per tick, 8.16 rate units) */
    $"8700"           /* 00F2  SYNTH WAVE */
    $"83FF"           /* 00F4  MASK = 0xff */
    $"0A0A"           /* 00F6  NOTE A#2(116.5Hz) dur=10 */
    $"0C0A"           /* 00F8  NOTE rest dur=10 */
    $"0A0A"           /* 00FA  NOTE A#2(116.5Hz) dur=10 */
    $"0A0A"           /* 00FC  NOTE A#2(116.5Hz) dur=10 */
    $"8701"           /* 00FE  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8350"           /* 0100  MASK = 0x50 */
    $"84FC"           /* 0102  MASKDELTA -4 per tick */
    $"8118 000A"      /* 0104  RAWRATE 0x1800 dur=10 (tone 8.15 Hz / noise clock 2086 Hz) */
    $"8400"           /* 0108  MASKDELTA +0 per tick */
    $"0C14"           /* 010A  NOTE rest dur=20 */
    $"84FC"           /* 010C  MASKDELTA -4 per tick */
    $"8118 000A"      /* 010E  RAWRATE 0x1800 dur=10 (tone 8.15 Hz / noise clock 2086 Hz) */
    $"8700"           /* 0112  SYNTH WAVE */
    $"83FF"           /* 0114  MASK = 0xff */
    $"8400"           /* 0116  MASKDELTA +0 per tick */
    $"0A0A"           /* 0118  NOTE A#2(116.5Hz) dur=10 */
    $"0C0A"           /* 011A  NOTE rest dur=10 */
    $"0A0A"           /* 011C  NOTE A#2(116.5Hz) dur=10 */
    $"0C0A"           /* 011E  NOTE rest dur=10 */
    $"8701"           /* 0120  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8350"           /* 0122  MASK = 0x50 */
    $"84FC"           /* 0124  MASKDELTA -4 per tick */
    $"8118 000A"      /* 0126  RAWRATE 0x1800 dur=10 (tone 8.15 Hz / noise clock 2086 Hz) */
    $"8700"           /* 012A  SYNTH WAVE */
    $"83FF"           /* 012C  MASK = 0xff */
    $"8400"           /* 012E  MASKDELTA +0 per tick */
    $"0A0A"           /* 0130  NOTE A#2(116.5Hz) dur=10 */
    $"8701"           /* 0132  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8350"           /* 0134  MASK = 0x50 */
    $"84FC"           /* 0136  MASKDELTA -4 per tick */
    $"8118 000A"      /* 0138  RAWRATE 0x1800 dur=10 (tone 8.15 Hz / noise clock 2086 Hz) */
    $"8700"           /* 013C  SYNTH WAVE */
    $"83FF"           /* 013E  MASK = 0xff */
    $"8400"           /* 0140  MASKDELTA +0 per tick */
    $"0A0A"           /* 0142  NOTE A#2(116.5Hz) dur=10 */
    $"8200"           /* 0144  SLIDE OFF */
    $"89"             /* 0146  RETURN */
    $"00"             /* 0147  not reached from any entry */
    /* Subroutine @0148 */
    $"838F"           /* 0148  MASK = 0x8f */
    $"270A"           /* 014A  NOTE G4(391.9Hz) dur=10 */
    $"83FF"           /* 014C  MASK = 0xff */
    $"270A"           /* 014E  NOTE G4(391.9Hz) dur=10 */
    $"837F"           /* 0150  MASK = 0x7f */
    $"270A"           /* 0152  NOTE G4(391.9Hz) dur=10 */
    $"835F"           /* 0154  MASK = 0x5f */
    $"270A"           /* 0156  NOTE G4(391.9Hz) dur=10 */
    $"838F"           /* 0158  MASK = 0x8f */
    $"260A"           /* 015A  NOTE F#4(369.9Hz) dur=10 */
    $"83FF"           /* 015C  MASK = 0xff */
    $"260A"           /* 015E  NOTE F#4(369.9Hz) dur=10 */
    $"837F"           /* 0160  MASK = 0x7f */
    $"260A"           /* 0162  NOTE F#4(369.9Hz) dur=10 */
    $"835F"           /* 0164  MASK = 0x5f */
    $"260A"           /* 0166  NOTE F#4(369.9Hz) dur=10 */
    $"838F"           /* 0168  MASK = 0x8f */
    $"240A"           /* 016A  NOTE E4(329.6Hz) dur=10 */
    $"83FF"           /* 016C  MASK = 0xff */
    $"240A"           /* 016E  NOTE E4(329.6Hz) dur=10 */
    $"837F"           /* 0170  MASK = 0x7f */
    $"240A"           /* 0172  NOTE E4(329.6Hz) dur=10 */
    $"835F"           /* 0174  MASK = 0x5f */
    $"240A"           /* 0176  NOTE E4(329.6Hz) dur=10 */
    $"838F"           /* 0178  MASK = 0x8f */
    $"270A"           /* 017A  NOTE G4(391.9Hz) dur=10 */
    $"83FF"           /* 017C  MASK = 0xff */
    $"270A"           /* 017E  NOTE G4(391.9Hz) dur=10 */
    $"837F"           /* 0180  MASK = 0x7f */
    $"270A"           /* 0182  NOTE G4(391.9Hz) dur=10 */
    $"835F"           /* 0184  MASK = 0x5f */
    $"270A"           /* 0186  NOTE G4(391.9Hz) dur=10 */
    $"838F"           /* 0188  MASK = 0x8f */
    $"260A"           /* 018A  NOTE F#4(369.9Hz) dur=10 */
    $"83FF"           /* 018C  MASK = 0xff */
    $"260A"           /* 018E  NOTE F#4(369.9Hz) dur=10 */
    $"838F"           /* 0190  MASK = 0x8f */
    $"270A"           /* 0192  NOTE G4(391.9Hz) dur=10 */
    $"83FF"           /* 0194  MASK = 0xff */
    $"270A"           /* 0196  NOTE G4(391.9Hz) dur=10 */
    $"837F"           /* 0198  MASK = 0x7f */
    $"270A"           /* 019A  NOTE G4(391.9Hz) dur=10 */
    $"835F"           /* 019C  MASK = 0x5f */
    $"270A"           /* 019E  NOTE G4(391.9Hz) dur=10 */
    $"838F"           /* 01A0  MASK = 0x8f */
    $"240A"           /* 01A2  NOTE E4(329.6Hz) dur=10 */
    $"83FF"           /* 01A4  MASK = 0xff */
    $"240A"           /* 01A6  NOTE E4(329.6Hz) dur=10 */
    $"837F"           /* 01A8  MASK = 0x7f */
    $"240A"           /* 01AA  NOTE E4(329.6Hz) dur=10 */
    $"83DF"           /* 01AC  MASK = 0xdf */
    $"2405"           /* 01AE  NOTE E4(329.6Hz) dur=5 */
    $"0C05"           /* 01B0  NOTE rest dur=5 */
    $"2405"           /* 01B2  NOTE E4(329.6Hz) dur=5 */
    $"0C05"           /* 01B4  NOTE rest dur=5 */
    $"2405"           /* 01B6  NOTE E4(329.6Hz) dur=5 */
    $"0C05"           /* 01B8  NOTE rest dur=5 */
    $"2405"           /* 01BA  NOTE E4(329.6Hz) dur=5 */
    $"0C05"           /* 01BC  NOTE rest dur=5 */
    $"2405"           /* 01BE  NOTE E4(329.6Hz) dur=5 */
    $"0C05"           /* 01C0  NOTE rest dur=5 */
    $"270A"           /* 01C2  NOTE G4(391.9Hz) dur=10 */
    $"0C0A"           /* 01C4  NOTE rest dur=10 */
    $"838F"           /* 01C6  MASK = 0x8f */
    $"270A"           /* 01C8  NOTE G4(391.9Hz) dur=10 */
    $"83FF"           /* 01CA  MASK = 0xff */
    $"270A"           /* 01CC  NOTE G4(391.9Hz) dur=10 */
    $"837F"           /* 01CE  MASK = 0x7f */
    $"270A"           /* 01D0  NOTE G4(391.9Hz) dur=10 */
    $"835F"           /* 01D2  MASK = 0x5f */
    $"270A"           /* 01D4  NOTE G4(391.9Hz) dur=10 */
    $"838F"           /* 01D6  MASK = 0x8f */
    $"260A"           /* 01D8  NOTE F#4(369.9Hz) dur=10 */
    $"83FF"           /* 01DA  MASK = 0xff */
    $"260A"           /* 01DC  NOTE F#4(369.9Hz) dur=10 */
    $"837F"           /* 01DE  MASK = 0x7f */
    $"260A"           /* 01E0  NOTE F#4(369.9Hz) dur=10 */
    $"835F"           /* 01E2  MASK = 0x5f */
    $"260A"           /* 01E4  NOTE F#4(369.9Hz) dur=10 */
    $"838F"           /* 01E6  MASK = 0x8f */
    $"240A"           /* 01E8  NOTE E4(329.6Hz) dur=10 */
    $"83FF"           /* 01EA  MASK = 0xff */
    $"240A"           /* 01EC  NOTE E4(329.6Hz) dur=10 */
    $"837F"           /* 01EE  MASK = 0x7f */
    $"240A"           /* 01F0  NOTE E4(329.6Hz) dur=10 */
    $"835F"           /* 01F2  MASK = 0x5f */
    $"240A"           /* 01F4  NOTE E4(329.6Hz) dur=10 */
    $"838F"           /* 01F6  MASK = 0x8f */
    $"270A"           /* 01F8  NOTE G4(391.9Hz) dur=10 */
    $"83FF"           /* 01FA  MASK = 0xff */
    $"270A"           /* 01FC  NOTE G4(391.9Hz) dur=10 */
    $"837F"           /* 01FE  MASK = 0x7f */
    $"270A"           /* 0200  NOTE G4(391.9Hz) dur=10 */
    $"835F"           /* 0202  MASK = 0x5f */
    $"270A"           /* 0204  NOTE G4(391.9Hz) dur=10 */
    $"838F"           /* 0206  MASK = 0x8f */
    $"260A"           /* 0208  NOTE F#4(369.9Hz) dur=10 */
    $"83FF"           /* 020A  MASK = 0xff */
    $"260A"           /* 020C  NOTE F#4(369.9Hz) dur=10 */
    $"838F"           /* 020E  MASK = 0x8f */
    $"270A"           /* 0210  NOTE G4(391.9Hz) dur=10 */
    $"83FF"           /* 0212  MASK = 0xff */
    $"270A"           /* 0214  NOTE G4(391.9Hz) dur=10 */
    $"837F"           /* 0216  MASK = 0x7f */
    $"270A"           /* 0218  NOTE G4(391.9Hz) dur=10 */
    $"835F"           /* 021A  MASK = 0x5f */
    $"270A"           /* 021C  NOTE G4(391.9Hz) dur=10 */
    $"838F"           /* 021E  MASK = 0x8f */
    $"290A"           /* 0220  NOTE A4(439.9Hz) dur=10 */
    $"83FF"           /* 0222  MASK = 0xff */
    $"290A"           /* 0224  NOTE A4(439.9Hz) dur=10 */
    $"837F"           /* 0226  MASK = 0x7f */
    $"290A"           /* 0228  NOTE A4(439.9Hz) dur=10 */
    $"835F"           /* 022A  MASK = 0x5f */
    $"290A"           /* 022C  NOTE A4(439.9Hz) dur=10 */
    $"838F"           /* 022E  MASK = 0x8f */
    $"290A"           /* 0230  NOTE A4(439.9Hz) dur=10 */
    $"83FF"           /* 0232  MASK = 0xff */
    $"290A"           /* 0234  NOTE A4(439.9Hz) dur=10 */
    $"837F"           /* 0236  MASK = 0x7f */
    $"290A"           /* 0238  NOTE A4(439.9Hz) dur=10 */
    $"2905"           /* 023A  NOTE A4(439.9Hz) dur=5 */
    $"0C05"           /* 023C  NOTE rest dur=5 */
    $"89"             /* 023E  RETURN */
    $"00"             /* 023F  not reached from any entry */
    /* Subroutine @0240 */
    $"83AF"           /* 0240  MASK = 0xaf */
    $"1728"           /* 0242  NOTE G3(196.0Hz) dur=40 */
    $"2250"           /* 0244  NOTE D4(293.6Hz) dur=80 */
    $"2014"           /* 0246  NOTE C4(261.6Hz) dur=20 */
    $"2214"           /* 0248  NOTE D4(293.6Hz) dur=20 */
    $"241E"           /* 024A  NOTE E4(329.6Hz) dur=30 */
    $"260A"           /* 024C  NOTE F#4(369.9Hz) dur=10 */
    $"2228"           /* 024E  NOTE D4(293.6Hz) dur=40 */
    $"838F"           /* 0250  MASK = 0x8f */
    $"070A"           /* 0252  NOTE G2(98.0Hz) dur=10 */
    $"833F"           /* 0254  MASK = 0x3f */
    $"070A"           /* 0256  NOTE G2(98.0Hz) dur=10 */
    $"837F"           /* 0258  MASK = 0x7f */
    $"070A"           /* 025A  NOTE G2(98.0Hz) dur=10 */
    $"835F"           /* 025C  MASK = 0x5f */
    $"070A"           /* 025E  NOTE G2(98.0Hz) dur=10 */
    $"838F"           /* 0260  MASK = 0x8f */
    $"1005"           /* 0262  NOTE C3(130.8Hz) dur=5 */
    $"0C05"           /* 0264  NOTE rest dur=5 */
    $"833F"           /* 0266  MASK = 0x3f */
    $"1005"           /* 0268  NOTE C3(130.8Hz) dur=5 */
    $"0C05"           /* 026A  NOTE rest dur=5 */
    $"837F"           /* 026C  MASK = 0x7f */
    $"1205"           /* 026E  NOTE D3(146.8Hz) dur=5 */
    $"0C05"           /* 0270  NOTE rest dur=5 */
    $"835F"           /* 0272  MASK = 0x5f */
    $"1205"           /* 0274  NOTE D3(146.8Hz) dur=5 */
    $"0C05"           /* 0276  NOTE rest dur=5 */
    $"89"             /* 0278  RETURN */
    $"00"             /* 0279  not reached from any entry */
    /* Subroutine @027a */
    $"838F"           /* 027A  MASK = 0x8f */
    $"060A"           /* 027C  NOTE F#2(92.5Hz) dur=10 */
    $"833F"           /* 027E  MASK = 0x3f */
    $"070A"           /* 0280  NOTE G2(98.0Hz) dur=10 */
    $"837F"           /* 0282  MASK = 0x7f */
    $"070A"           /* 0284  NOTE G2(98.0Hz) dur=10 */
    $"835F"           /* 0286  MASK = 0x5f */
    $"070A"           /* 0288  NOTE G2(98.0Hz) dur=10 */
    $"838F"           /* 028A  MASK = 0x8f */
    $"0705"           /* 028C  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 028E  NOTE rest dur=5 */
    $"833F"           /* 0290  MASK = 0x3f */
    $"070A"           /* 0292  NOTE G2(98.0Hz) dur=10 */
    $"837F"           /* 0294  MASK = 0x7f */
    $"0705"           /* 0296  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 0298  NOTE rest dur=5 */
    $"835F"           /* 029A  MASK = 0x5f */
    $"070A"           /* 029C  NOTE G2(98.0Hz) dur=10 */
    $"838F"           /* 029E  MASK = 0x8f */
    $"060A"           /* 02A0  NOTE F#2(92.5Hz) dur=10 */
    $"833F"           /* 02A2  MASK = 0x3f */
    $"070A"           /* 02A4  NOTE G2(98.0Hz) dur=10 */
    $"837F"           /* 02A6  MASK = 0x7f */
    $"070A"           /* 02A8  NOTE G2(98.0Hz) dur=10 */
    $"835F"           /* 02AA  MASK = 0x5f */
    $"070A"           /* 02AC  NOTE G2(98.0Hz) dur=10 */
    $"838F"           /* 02AE  MASK = 0x8f */
    $"0705"           /* 02B0  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02B2  NOTE rest dur=5 */
    $"833F"           /* 02B4  MASK = 0x3f */
    $"0705"           /* 02B6  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02B8  NOTE rest dur=5 */
    $"837F"           /* 02BA  MASK = 0x7f */
    $"0705"           /* 02BC  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02BE  NOTE rest dur=5 */
    $"835F"           /* 02C0  MASK = 0x5f */
    $"0705"           /* 02C2  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02C4  NOTE rest dur=5 */
    $"838F"           /* 02C6  MASK = 0x8f */
    $"100A"           /* 02C8  NOTE C3(130.8Hz) dur=10 */
    $"833F"           /* 02CA  MASK = 0x3f */
    $"100A"           /* 02CC  NOTE C3(130.8Hz) dur=10 */
    $"837F"           /* 02CE  MASK = 0x7f */
    $"100A"           /* 02D0  NOTE C3(130.8Hz) dur=10 */
    $"835F"           /* 02D2  MASK = 0x5f */
    $"100A"           /* 02D4  NOTE C3(130.8Hz) dur=10 */
    $"838F"           /* 02D6  MASK = 0x8f */
    $"0705"           /* 02D8  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02DA  NOTE rest dur=5 */
    $"833F"           /* 02DC  MASK = 0x3f */
    $"0705"           /* 02DE  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02E0  NOTE rest dur=5 */
    $"837F"           /* 02E2  MASK = 0x7f */
    $"0705"           /* 02E4  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02E6  NOTE rest dur=5 */
    $"835F"           /* 02E8  MASK = 0x5f */
    $"0705"           /* 02EA  NOTE G2(98.0Hz) dur=5 */
    $"0C05"           /* 02EC  NOTE rest dur=5 */
    $"838F"           /* 02EE  MASK = 0x8f */
    $"070A"           /* 02F0  NOTE G2(98.0Hz) dur=10 */
    $"833F"           /* 02F2  MASK = 0x3f */
    $"070A"           /* 02F4  NOTE G2(98.0Hz) dur=10 */
    $"837F"           /* 02F6  MASK = 0x7f */
    $"070A"           /* 02F8  NOTE G2(98.0Hz) dur=10 */
    $"835F"           /* 02FA  MASK = 0x5f */
    $"070A"           /* 02FC  NOTE G2(98.0Hz) dur=10 */
    $"838F"           /* 02FE  MASK = 0x8f */
    $"1005"           /* 0300  NOTE C3(130.8Hz) dur=5 */
    $"0C05"           /* 0302  NOTE rest dur=5 */
    $"833F"           /* 0304  MASK = 0x3f */
    $"1005"           /* 0306  NOTE C3(130.8Hz) dur=5 */
    $"0C05"           /* 0308  NOTE rest dur=5 */
    $"837F"           /* 030A  MASK = 0x7f */
    $"1205"           /* 030C  NOTE D3(146.8Hz) dur=5 */
    $"0C05"           /* 030E  NOTE rest dur=5 */
    $"835F"           /* 0310  MASK = 0x5f */
    $"1205"           /* 0312  NOTE D3(146.8Hz) dur=5 */
    $"0C05"           /* 0314  NOTE rest dur=5 */
    $"89"             /* 0316  RETURN */
    $"00"             /* 0317  not reached from any entry */
    /* Entry #2: EFFECT (single voice, game VBL synth) */
    $"8A00"           /* 0318  TRANSPOSE +0 semitones */
    $"8800 027A"      /* 031A  CALL 027a */
    $"8800 0240"      /* 031E  CALL 0240 */
    $"8800 0240"      /* 0322  CALL 0240 */
    $"8A03"           /* 0326  TRANSPOSE +3 semitones */
    $"8800 0240"      /* 0328  CALL 0240 */
    $"8800 0240"      /* 032C  CALL 0240 */
    $"8A00"           /* 0330  TRANSPOSE +0 semitones */
    $"8800 0240"      /* 0332  CALL 0240 */
    $"8800 0240"      /* 0336  CALL 0240 */
    $"8800 0148"      /* 033A  CALL 0148 */
    $"8800 00EC"      /* 033E  CALL 00ec */
    $"8800 00EC"      /* 0342  CALL 00ec */
    $"8800 027A"      /* 0346  CALL 027a */
    $"8800 0240"      /* 034A  CALL 0240 */
    $"8800 0240"      /* 034E  CALL 0240 */
    $"8A03"           /* 0352  TRANSPOSE +3 semitones */
    $"8800 0240"      /* 0354  CALL 0240 */
    $"8800 0240"      /* 0358  CALL 0240 */
    $"8A00"           /* 035C  TRANSPOSE +0 semitones */
    $"8800 0240"      /* 035E  CALL 0240 */
    $"8800 0240"      /* 0362  CALL 0240 */
    $"8800 0148"      /* 0366  CALL 0148 */
    $"8800 000C"      /* 036A  CALL 000c */
    $"FF"             /* 036E  END */
    $"00"             /* 036F  not reached from any entry */
};

/* sound bank: Ski Jump (CODE 17) */
resource 'SndT' (700) {
    {   /* entries: Play(n) starts entry n */
        MUSIC + 0x0010;         /* #0 */
        EFFECT + 0x00AE;        /* #1 */
        EFFECT + 0x00C2;        /* #2 */
        EFFECT + 0x00E2;        /* #3 */
        EFFECT + 0x00FC;        /* #4 */
        EFFECT + 0x0116;        /* #5 */
        EFFECT + 0x012C;        /* #6 */
        EFFECT + 0x0146         /* #7 */
    },
    /* Entry #0: MUSIC (four-tone, records n1 n2 n3 dur; v3 drives voices 3+4) */
    $"0717 0714"      /* 0010  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0014  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0018  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 001C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0020  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0024  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0028  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 002C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0707 070A"      /* 0030  v1=G2(98.0Hz) v2=G2(98.0Hz) v3/4=G2(98.0Hz) dur=10 */
    $"070C 170A"      /* 0034  v1=G2(98.0Hz) v2=rest v3/4=G3(196.0Hz) dur=10 */
    $"0717 2228"      /* 0038  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=D4(293.6Hz) dur=40 */
    $"0717 0714"      /* 003C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0040  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0044  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0048  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 004C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0707 0C0A"      /* 0050  v1=G2(98.0Hz) v2=G2(98.0Hz) v3/4=rest dur=10 */
    $"070C 1A0A"      /* 0054  v1=G2(98.0Hz) v2=rest v3/4=A#3(233.0Hz) dur=10 */
    $"071A 2528"      /* 0058  v1=G2(98.0Hz) v2=A#3(233.0Hz) v3/4=F4(349.2Hz) dur=40 */
    $"0717 0714"      /* 005C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0060  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0064  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 0068  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 006C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0707 0C0A"      /* 0070  v1=G2(98.0Hz) v2=G2(98.0Hz) v3/4=rest dur=10 */
    $"070C 230A"      /* 0074  v1=G2(98.0Hz) v2=rest v3/4=D#4(311.1Hz) dur=10 */
    $"0723 2A28"      /* 0078  v1=G2(98.0Hz) v2=D#4(311.1Hz) v3/4=A#4(466.1Hz) dur=40 */
    $"0717 0714"      /* 007C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0707 0C0A"      /* 0080  v1=G2(98.0Hz) v2=G2(98.0Hz) v3/4=rest dur=10 */
    $"070C 280A"      /* 0084  v1=G2(98.0Hz) v2=rest v3/4=G#4(415.2Hz) dur=10 */
    $"0728 3328"      /* 0088  v1=G2(98.0Hz) v2=G#4(415.2Hz) v3/4=D#5(622.2Hz) dur=40 */
    $"0717 0714"      /* 008C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0707 0C0A"      /* 0090  v1=G2(98.0Hz) v2=G2(98.0Hz) v3/4=rest dur=10 */
    $"070C 270A"      /* 0094  v1=G2(98.0Hz) v2=rest v3/4=G4(391.9Hz) dur=10 */
    $"0727 323C"      /* 0098  v1=G2(98.0Hz) v2=G4(391.9Hz) v3/4=D5(587.2Hz) dur=60 */
    $"0717 0714"      /* 009C  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 00A0  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 00A4  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"0717 0714"      /* 00A8  v1=G2(98.0Hz) v2=G3(196.0Hz) v3/4=G2(98.0Hz) dur=20 */
    $"854E"           /* 00AC  LOOP -> 0010 (forever) */
    /* Entry #1: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 00AE  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 00B0  MASK = 0x00 */
    $"8401"           /* 00B2  MASKDELTA +1 per tick */
    $"81C8 8838"      /* 00B4  RAWRATE 0xc888 dur=56 (tone 68.09 Hz / noise clock 17432 Hz) */
    $"80FF FF40"      /* 00B8  SLIDE -192 (/65536 per tick, 8.16 rate units) */
    $"81C8 8840"      /* 00BC  RAWRATE 0xc888 dur=64 (tone 68.09 Hz / noise clock 17432 Hz) */
    $"FF"             /* 00C0  END */
    $"00"             /* 00C1  not reached from any entry */
    /* Entry #2: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 00C2  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 00C4  MASK = 0x00 */
    $"8410"           /* 00C6  MASKDELTA +16 per tick */
    $"8188 8808"      /* 00C8  RAWRATE 0x8888 dur=8 (tone 46.36 Hz / noise clock 11869 Hz) */
    $"831A"           /* 00CC  MASK = 0x1a */
    $"8400"           /* 00CE  MASKDELTA +0 per tick */
    $"8000 0040"      /* 00D0  SLIDE +64 (/65536 per tick, 8.16 rate units) */
    $"8128 88FE"      /* 00D4  RAWRATE 0x2888 dur=254 (tone 13.76 Hz / noise clock 3523 Hz) */
    $"80FF FFC0"      /* 00D8  SLIDE -64 (/65536 per tick, 8.16 rate units) */
    $"8168 88FE"      /* 00DC  RAWRATE 0x6888 dur=254 (tone 35.50 Hz / noise clock 9087 Hz) */
    $"8508"           /* 00E0  LOOP -> 00d0 (forever) */
    /* Entry #3: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 00E2  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 00E4  MASK = 0x00 */
    $"8407"           /* 00E6  MASKDELTA +7 per tick */
    $"8000 0999"      /* 00E8  SLIDE +2457 (/65536 per tick, 8.16 rate units) */
    $"8128 880A"      /* 00EC  RAWRATE 0x2888 dur=10 (tone 13.76 Hz / noise clock 3523 Hz) */
    $"832A"           /* 00F0  MASK = 0x2a */
    $"8400"           /* 00F2  MASKDELTA +0 per tick */
    $"8200"           /* 00F4  SLIDE OFF */
    $"8188 8840"      /* 00F6  RAWRATE 0x8888 dur=64 (tone 46.36 Hz / noise clock 11869 Hz) */
    $"FF"             /* 00FA  END */
    $"00"             /* 00FB  not reached from any entry */
    /* Entry #4: EFFECT (single voice, game VBL synth) */
    $"80FF FCC0"      /* 00FC  SLIDE -832 (/65536 per tick, 8.16 rate units) */
    $"100D"           /* 0100  NOTE C3(130.8Hz) dur=13 */
    $"8701"           /* 0102  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8345"           /* 0104  MASK = 0x45 */
    $"8177 8822"      /* 0106  RAWRATE 0x7788 dur=34 (tone 40.59 Hz / noise clock 10391 Hz) */
    $"84FF"           /* 010A  MASKDELTA -1 per tick */
    $"80FF FFF0"      /* 010C  SLIDE -16 (/65536 per tick, 8.16 rate units) */
    $"8177 8844"      /* 0110  RAWRATE 0x7788 dur=68 (tone 40.59 Hz / noise clock 10391 Hz) */
    $"FF"             /* 0114  END */
    $"00"             /* 0115  not reached from any entry */
    /* Entry #5: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 0116  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 0118  MASK = 0x00 */
    $"8440"           /* 011A  MASKDELTA +64 per tick */
    $"8137 8804"      /* 011C  RAWRATE 0x3788 dur=4 (tone 18.86 Hz / noise clock 4827 Hz) */
    $"84F0"           /* 0120  MASKDELTA -16 per tick */
    $"80FF FFF0"      /* 0122  SLIDE -16 (/65536 per tick, 8.16 rate units) */
    $"8137 880F"      /* 0126  RAWRATE 0x3788 dur=15 (tone 18.86 Hz / noise clock 4827 Hz) */
    $"FF"             /* 012A  END */
    $"00"             /* 012B  not reached from any entry */
    /* Entry #6: EFFECT (single voice, game VBL synth) */
    $"8701"           /* 012C  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 012E  MASK = 0x00 */
    $"8408"           /* 0130  MASKDELTA +8 per tick */
    $"8110 0010"      /* 0132  RAWRATE 0x1000 dur=16 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"8400"           /* 0136  MASKDELTA +0 per tick */
    $"8110 0060"      /* 0138  RAWRATE 0x1000 dur=96 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"837F"           /* 013C  MASK = 0x7f */
    $"84F9"           /* 013E  MASKDELTA -7 per tick */
    $"8110 0010"      /* 0140  RAWRATE 0x1000 dur=16 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"FF"             /* 0144  END */
    $"00"             /* 0145  not reached from any entry */
    /* Entry #7: EFFECT (single voice, game VBL synth) */
    $"4003"           /* 0146  NOTE C6(1046.4Hz) dur=3 */
    $"0C02"           /* 0148  NOTE rest dur=2 */
    $"4003"           /* 014A  NOTE C6(1046.4Hz) dur=3 */
    $"0C02"           /* 014C  NOTE rest dur=2 */
    $"4003"           /* 014E  NOTE C6(1046.4Hz) dur=3 */
    $"0C02"           /* 0150  NOTE rest dur=2 */
    $"4003"           /* 0152  NOTE C6(1046.4Hz) dur=3 */
    $"0C02"           /* 0154  NOTE rest dur=2 */
    $"4003"           /* 0156  NOTE C6(1046.4Hz) dur=3 */
    $"0C02"           /* 0158  NOTE rest dur=2 */
    $"3703"           /* 015A  NOTE G5(783.9Hz) dur=3 */
    $"0C02"           /* 015C  NOTE rest dur=2 */
    $"4003"           /* 015E  NOTE C6(1046.4Hz) dur=3 */
    $"0C02"           /* 0160  NOTE rest dur=2 */
    $"3703"           /* 0162  NOTE G5(783.9Hz) dur=3 */
    $"0C02"           /* 0164  NOTE rest dur=2 */
    $"4406"           /* 0166  NOTE E6(1318.3Hz) dur=6 */
    $"8701"           /* 0168  SYNTH NOISE (LFSR seed 0x57a8) */
    $"8300"           /* 016A  MASK = 0x00 */
    $"8408"           /* 016C  MASKDELTA +8 per tick */
    $"8110 0010"      /* 016E  RAWRATE 0x1000 dur=16 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"8400"           /* 0172  MASKDELTA +0 per tick */
    $"8110 0060"      /* 0174  RAWRATE 0x1000 dur=96 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"837F"           /* 0178  MASK = 0x7f */
    $"84F9"           /* 017A  MASKDELTA -7 per tick */
    $"8110 0010"      /* 017C  RAWRATE 0x1000 dur=16 (tone 5.43 Hz / noise clock 1391 Hz) */
    $"FF"             /* 0180  END */
    $"00"             /* 0181  not reached from any entry */
};

resource 'BNDL' (128) {
    'epyx',
    0,
    {    /* array TypeArray: 2 elements */
        /* [1] */
        'ICN#',
        {    /* array IDArray: 1 elements */
            /* [1] */
            0, 128
        },
        /* [2] */
        'FREF',
        {    /* array IDArray: 1 elements */
            /* [1] */
            0, 128
        }
    }
};

resource 'FREF' (128) {
    'APPL',
    0,
    ""
};

resource 'ICN#' (128) {
    {   /* icon */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFE 7FFF"  /* |###############..###############| */
        $"FFF5 AFFF"  /* |############.#.##.#.############| */
        $"FFFA 5FFF"  /* |#############.#..#.#############| */
        $"FAFD BF5F"  /* |#####.#.######.##.######.#.#####| */
        $"F97A 5E9F"  /* |#####..#.####.#..#.####.#..#####| */
        $"E2FD BF47"  /* |###...#.######.##.######.#...###| */
        $"F63E 7C6F"  /* |####.##...#####..#####...##.####| */
        $"E9DE 7B97"  /* |###.#..###.####..####.###..#.###| */
        $"F555 AAAF"  /* |####.#.#.#.#.#.##.#.#.#.#.#.####| */
        $"FDCD B3BF"  /* |######.###..##.##.##..###.######| */
        $"FE36 6C7F"  /* |#######...##.##..##.##...#######| */
        $"FFBB DDFF"  /* |#########.###.####.###.#########| */
        $"FF43 C2FF"  /* |########.#....####....#.########| */
        $"FEF6 6F7F"  /* |#######.####.##..##.####.#######| */
        $"FEF6 6F7F"  /* |#######.####.##..##.####.#######| */
        $"FF43 C2FF"  /* |########.#....####....#.########| */
        $"FFBB DDFF"  /* |#########.###.####.###.#########| */
        $"FE36 6C7F"  /* |#######...##.##..##.##...#######| */
        $"FDCD B3BF"  /* |######.###..##.##.##..###.######| */
        $"F555 AAAF"  /* |####.#.#.#.#.#.##.#.#.#.#.#.####| */
        $"E9DE 7B97"  /* |###.#..###.####..####.###..#.###| */
        $"F63E 7C6F"  /* |####.##...#####..#####...##.####| */
        $"E2FD BF47"  /* |###...#.######.##.######.#...###| */
        $"F97A 5E9F"  /* |#####..#.####.#..#.####.#..#####| */
        $"FAFD BF5F"  /* |#####.#.######.##.######.#.#####| */
        $"FFFA 5FFF"  /* |#############.#..#.#############| */
        $"FFF5 AFFF"  /* |############.#.##.#.############| */
        $"FFFE 7FFF"  /* |###############..###############| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */;
        /* mask */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
        $"FFFF FFFF"  /* |################################| */
    }
};

resource 'epyx' (0) {
    "Winter Games 10/24/85 - programmer: Alan McNeil"
};
