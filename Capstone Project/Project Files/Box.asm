// Box.asm  -  K = 87
// Box: starts at row 87, 20 rows tall, 64 px (4 words) wide, left edge.
// Width = 16 * ((87 mod 4) + 1) = 64 px
// Start address = SCREEN + 32*87 = 16384 + 2784 = 19168
// Spacebar pressed -> black box; spacebar released -> box erased.

(MAIN)
    @KBD
    D=M
    @32
    D=D-A
    @SPACE_PRESSED
    D;JEQ

    @val
    M=0             // Spacebar released -> white
    @DRAW
    0;JMP

(SPACE_PRESSED)
    @val
    M=-1            // Spacebar pressed -> black

(DRAW)
    @19168
    D=A
    @addr
    M=D             // addr = first word of row 87
    @20
    D=A
    @count
    M=D             // count = 20 rows

(ROW)
    @val
    D=M             // D = val (0 or -1)
    @addr
    A=M
    M=D             // word 1 of this row
    A=A+1
    M=D             // word 2
    A=A+1
    M=D             // word 3
    A=A+1
    M=D             // word 4
    @32
    D=A
    @addr
    M=D+M           // next row (+32 words)
    @count
    MD=M-1
    @ROW
    D;JGT           // repeat until 20 rows done

    @MAIN
    0;JMP
