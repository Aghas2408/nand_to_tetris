// sum = arr[0] + arr[1] + ... + arr[n-1]
// arr holds the address of the first element, n holds the length

    // --- test setup: array at RAM[100], 5 elements ---
    @100
    D=A
    @arr
    M=D
    @5
    D=A
    @n
    M=D

    // --- start values ---
    @j
    M=0
    @sum
    M=0

(LOOP)
    @j
    D=M
    @n
    D=D-M        // D = j - n
    @END
    D;JGE        // if j >= n, stop

    @arr
    D=M
    @j
    A=D+M        // A = arr + j
    D=M          // D = RAM[arr + j]

    @sum
    M=D+M        // sum = sum + D

    @j
    M=M+1        // j++

    @LOOP
    0;JMP

(END)
    @END
    0;JMP