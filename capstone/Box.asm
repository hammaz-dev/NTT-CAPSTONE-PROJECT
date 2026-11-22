// Box.asm   (K = 52)
// While any key is pressed -> black box; key released -> box disappears.
//
// Box position : starts at row K = 52, 20 rows tall
// Box width    : 16 * ((52 mod 4) + 1) = 16 pixels = 1 word, at the left edge
// First word   : SCREEN + 32*52 = 16384 + 1664 = 18048   (rows 52 ... 71)

(LOOP)
    @KBD
    D=M
    @PRESSED
    D;JNE           // key pressed? -> go and draw black

    @color          // no key -> colour = 0 (white)
    M=0
    @PAINT
    0;JMP

(PRESSED)
    @color          // key -> colour = -1 (all 16 bits = 1 = black)
    M=-1

(PAINT)
    @SCREEN
    D=A
    @1664           // 32 * 52  (row 52)   <- change this to move the box
    D=D+A
    @addr           // addr = address of first word of the box
    M=D

    @20             // 20 rows tall        <- change this for height
    D=A
    @count
    M=D

(ROW)
    @color
    D=M
    @addr
    A=M
    M=D             // paint one row (1 word = 16 pixels)

    @32
    D=A
    @addr
    M=D+M           // move to next row (+32 words)

    @count
    MD=M-1          // one row done
    @ROW
    D;JGT           // more rows left?

    @LOOP           // repaint forever (so key changes are noticed)
    0;JMP
