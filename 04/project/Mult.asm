//Mult: a program that computes R2 = R0 * R1

@R0
D=M

@R2
M=0

@i
M=D

(LOOP)
    @i
    D=M

    @END
    D;JEQ

    @R1
    D=M
    @R2
    M=D+M

    @i
    M=M-1

    @LOOP
    0;JMP

(END)
    @END
    0;JMP