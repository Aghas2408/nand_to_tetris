// i = 1000
@1000
D=A
@i
M=D
(LOOP)
// if (i = 0) goto CONT
@i
D=M
@CONT
D;JEQ
// i = i - 1
@i
M=M-1
// gotoLOOP
@LOOP
0;JMP
(CONT)