TITLE mediTiem					(mediTiem.asm)

; GetMseconds PROC
; Returns the number of milliseconds that have elapsed since midnight, in the local zone.
; Returns (milliseconds): EAX = ( (hours*3600) + (minutes*60) + (seconds) ) * 1000 + currentMilliseconds

; Irvine Library procedures and functions
INCLUDE Irvine32.inc

.DATA
alfar8  REAL8 1.5
msec1 DWORD ?
msecm DWORD ?
cont  DWORD 99999999    ; total de iteraciones

mues1  BYTE "Primera muestra: ", 0
mues2  BYTE "ms,  segunda muestra: ", 0
tiemtme  BYTE "ms;  ms transcurridos en producto de enteros: ",0
tiemtmr  BYTE "ms;  ms transcurridos en producto de reales: ",0
adios  BYTE "ADIOS",0

.CODE
main PROC
    ;PRODUCTO DE ENTEROS ++++++++++++++++ =2*1*1*.......*1
    call GetMseconds
    mov msec1, EAX
    mov EDX, offset mues1
    call WriteString
    call WriteDec

    mov EBX, 0    ; contador
    mov ECX, 2    ; acumulador producto total
    .WHILE EBX < cont
        imul ECX, 1    ; acumulado * (nvotermino=1)
        inc EBX
    .ENDW

    call GetMseconds
    mov EDX, offset mues2
    call WriteString
    call WriteDec
    
    sub EAX, msec1
    mov EDX, offset tiemtme
    call WriteString
    call WriteDec
    call CrLf
    call DumpRegs     ; el resultado esta en ECX
    call CrLf

    ;PRODUCTO DE REALES ++++++++++++++++ =1.5*1.0*1.0*....*1.0
    finit   ; starts up the FPU

    call GetMseconds
    mov msec1, EAX
    mov EDX, offset mues1
    call WriteString
    call WriteDec

    mov EBX, 0    ; contador
    FLD alfar8        ; acumulador producto total, ST(0)=1.5
    .WHILE EBX < cont
        FLD1      ; nvotermino=1, ST(0)=1.0
        FMUL
        inc EBX
    .ENDW

    call GetMseconds
    mov EDX, offset mues2
    call WriteString
    call WriteDec
    
    sub EAX, msec1
    mov EDX, offset tiemtmr
    call WriteString
    call WriteDec
    call CrLf
    call ShowFPUStack    ; el resultado esta en ST(0)
    ; ++++++++

    mov EDX, offset adios
    call WriteString 
    call CrLf

    EXIT
main ENDP

END main