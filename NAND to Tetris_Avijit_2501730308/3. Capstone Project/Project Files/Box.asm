// Box.asm - Draws a black box while a key is pressed, clears it when released.
// Student: Avijit | Roll No: 2501730308 | Personal Number K = 8
// START_OFFSET = (8 * 32) + 0 = 256 (SCREEN + 256 = 16640)
// WIDTH_WORDS  = (8 mod 4) + 1 = 1 word (16 pixels)
// HEIGHT_ROWS  = 20 rows

(MAIN_LOOP)
    @KBD
    D=M
    @SET_BLACK
    D;JNE               // If key pressed (KBD != 0), fill color = -1 (black)

    @color
    M=0                 // Else fill color = 0 (white)
    @DRAW_BOX
    0;JMP

(SET_BLACK)
    @color
    M=-1                // -1 = 16'b1111111111111111 (all 16 pixels black)

(DRAW_BOX)
    // Base address of top-left word of the box: SCREEN + 256
    @SCREEN
    D=A
    @256
    D=D+A
    @row_addr
    M=D

    @20
    D=A
    @rows_left
    M=D

(ROW_LOOP)
    @rows_left
    D=M
    @MAIN_LOOP
    D;JEQ               // Done drawing all 20 rows; poll keyboard again

    @row_addr
    D=M
    @curr_addr
    M=D                 // curr_addr = start of current row

    @1
    D=A
    @cols_left
    M=D

(COL_LOOP)
    @cols_left
    D=M
    @NEXT_ROW
    D;JEQ               // Finished columns in this row

    @color
    D=M
    @curr_addr
    A=M
    M=D                 // Memory[curr_addr] = color (-1 or 0)

    @curr_addr
    M=M+1               // Move 16 pixels right (+1 word)
    @cols_left
    M=M-1
    @COL_LOOP
    0;JMP

(NEXT_ROW)
    @32
    D=A
    @row_addr
    M=D+M               // Advance row_addr by 32 words (next scanline down)
    @rows_left
    M=M-1
    @ROW_LOOP
    0;JMP