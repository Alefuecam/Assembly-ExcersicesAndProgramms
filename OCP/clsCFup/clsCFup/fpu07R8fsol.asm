TITLE fpu07f						(fpu07R8f.asm)

; FPU flags status, to manage logical conditions

INCLUDE Irvine32.inc

.DATA
    X   REAL8  1.2
    Y   REAL8  3.0  ; -3.0
    R   REAL8 -1.0
    imp  BYTE "R= ", 0

.CODE
main PROC
    finit   ; starts up the FPU

    ; R= 0.0
    FLDZ
    FSTP R

    ; if( X < Y )
    ;      R = 1.0
    fld  Y                          ; ST(0) = Y
    fld  X                          ; ST(0) = X
    FCOMI  ST(0), ST(1)            ; compare ST(0) to ST(1)

    .IF (!Zero? && !Parity? && Carry? )          ; X not < Y?  skip
        FLD1              ; R = 1.0
        FSTP R
    .ENDIF

    mov EDX, OFFSET imp
    call WriteString
    FLD R
    call WriteFloat
    call CrLf
    
    EXIT
main ENDP

END main