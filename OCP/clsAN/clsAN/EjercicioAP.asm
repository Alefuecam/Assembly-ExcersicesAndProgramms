TITLE *MASM Template (Ejercicio.asm)*

; Descripcion:
;   Mi programa asm.

; Libreria de Funciones de Irvine
INCLUDE Irvine32.inc

.DATA
    ; Directivas de almacenamineto y tipos de datos
    
    vara SDWORD 7
    varb sdword ?
    vard sdword -15
    varr sdword ?
    
    linea1 byte "dato para B : ",0
    linea2 BYTE "eL RESULTADO R = ",0
    linea3 BYTE "el resultado Rh =  ",0
    linea4 BYTE "vaciado de a,b,d,r ",0
    linea5 BYTE "HASTA LA VUSTA ",0
    

.CODE
; Procedimiento principal; inicia main()
main PROC

    ; Instrucciones, mnemónicos
    MOV EDX, OFFSET linea1
    call WriteString
    call ReadInt ; queda en eax
    MOV varb,eax
    call CrLf;ya B esta en eax
    sub eax,vard
    inc eax
    mov ebx, vara
    neg ebx
    sub ebx,vara
    add eax,ebx
    add eax,100
    mov varr,eax

    MOV EDX, OFFSET linea2
    call WriteString
    call WriteInt
    call CrLf

    MOV EDX, OFFSET linea3
    call WriteString
    call WriteHex
    call CrLf

    MOV EDX, OFFSET linea4
    Call WriteString
    Call CrLf
    mov esi, offset vara
    mov ebx, type vara ;unit size
    mov ecx, 4*lengthof vara; number of elements, porque lengthof de vara es 1 
    call DumpMem
    call CrLf

     MOV EDX, OFFSET linea5
    call WriteString
    call CrLf


    EXIT
main ENDP
; Termina el procedimiento principal

; Pueden agregarse más procedimientos

; Termina el area de Ensamble
END main