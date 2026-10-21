TITLE *MASM Template	(quinto5.asm)*

; Descripcion:
; Uso de "Type" PTR 

INCLUDE Irvine32.inc

.DATA
omega LABEL DWORD
texto    BYTE "--¿como Hola estan?", 0
adios    BYTE "ADIOS", 0

.CODE
; Procedimiento principal
main PROC

    call CrLf
    mov EDX, OFFSET texto        ; estado inicial de "texto"
    call WriteString
    call CrLf

    ; ++++++++
    mov EAX, dword PTR texto+8;eax tiene "hola"
    xchg dword ptr texto+3, eax
    mov dword ptr texto+8,eax

    call CrLf
    mov EDX, OFFSET texto        ; estado inicial de "texto"
    call WriteString
    call CrLf


    ; ++++++++++++

    mov EDX, OFFSET adios        ; despliega "ADIOS"
    call WriteString
    call CrLf
        
    exit
main ENDP
; Termina el procedimiento principal

; Termina el area de Ensamble
END main