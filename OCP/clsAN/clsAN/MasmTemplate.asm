TITLE *MASM Template (MasmTemplate.asm)*

; Descripcion:
;   Mi programa asm.

; Libreria de Funciones de Irvine
INCLUDE Irvine32.inc

.DATA
    ; Directivas de almacenamineto y tipos de datos
    linea1 BYTE "Entra el dato : ",0
    valInt SDWORD ?
    linea2 BYTE "eL RESULTADO: ",0
    linea3 BYTE "entra el string: ",0
    buffer BYTE 81 DUP(0)
    linea4 BYTE "EL resultado del string",0
    Rval dword ?
    xval dword 26
    yval dword 30
    zval dword 40

.CODE
; Procedimiento principal; inicia main()
main PROC

    ; Instrucciones, mnemónicos
    MOV EDX, OFFSET linea1
    call WriteString
    call ReadInt ; queda en eax
    MOV valInt,eax
    call CrLf
    add valInt, 2
    MOV EDX, OFFSET linea2
    call WriteString
    mov eax, valInt ; porque el write int usa el eax
    call WriteInt
    call CrLf

    mov edx, offset linea3
    call WriteString
    mov edx, offset buffer
    mov ecx, 81
    call ReadString
    call CrLf
    call WriteInt ; coincide que en eax esat los caracteres de readstringn (que regresa) y es el reg que usa write int
    add buffer+2,1 ; inc buffer+2 esto es lo de cambiar hola a homa buffer es donde inicia la escritura del usuario
    mov edx, OFFSET buffer
    Call WriteString
    call CrLf

    mov eax, yval
    neg eax
    add eax,zval
    neg eax
    add eax,xval
    mov rval,eax
    Call WriteInt
    call CrLf

    EXIT
main ENDP
; Termina el procedimiento principal

; Pueden agregarse más procedimientos

; Termina el area de Ensamble
END main

