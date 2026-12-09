(LOOP)
    @color      //KEY NOT PRESSED
    M=0

    @KBD
    D=M
    @PAINT
    D;JEQ

    @color     //KEY PRESSED
    M=-1
    @PAINT
    0;JMP
   
    (PAINT)
        @i
        M=0
        (LOOP2)
            @8192       //Screen size
            D=A

            @i          //if i-8192 =0, all screen painted
            D=D-M
            @LOOP
            D;JEQ
            
            @SCREEN     // screen pointer
            D=A
            @i          // screen pointer +i
            D=D+M
            @addr       // addr = SCREEN + i
            M=D

            @color      //D= color
            D=M

            @addr       //RAM[SCREEN + i] = color
            A=M
            M=D

            @i
            M=M+1

            @LOOP2
            0;JMP
            





