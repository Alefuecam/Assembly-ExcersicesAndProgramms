TITLE Ejercicio Suma de los elementos de un arreglo

; Descripcion:
; Ejemplo de uso de direccionamiento indirecto con operandos indirectos,
; en la suma de elementos de un arreglo.
; Todas las impresiones enteras se haran en Hexadecimal.

; Irvine Library procedures and functions
INCLUDE Irvine32.inc

.DATA
; Variables
arraySD SDWORD 1001h, 2002h, 3003h, 4004h, 5005h        ; en Hexadecimal

; Textos para la Consola
mcr = 0dh
mlf = 0ah
mnul = 0h
total dword ?
prtit 	BYTE mcr, mlf, "Ejercicio arreglo suma con operandos indirectos", mcr, mlf, mnul
adios 	BYTE mcr, mlf, "ADIOS.", mcr, mlf, mnul
prtot 	BYTE mcr, mlf, "Total: ", mnul

.CODE
; Procedimiento principal
main PROC
    mov edx, OFFSET prtit
    call WriteString
    call CrLf
    
    mov ESI, offset arraySD
    mov ECX, 0    ; acumulador
    mov EBX, 0    ; variable de control
        	
    ; ***** COMPLETAR
    .WHILE ebx< lengthof arraySD
        mov eax, [esi]
        add eax,10h
        add ecx,eax;acumula
        mov [esi],eax
        add esi, type arraySD
        inc ebx
    .ENDW
    mov total,ecx
    ; ***** COMPLETAR
      ; Despliega un dump de memoria de arraySD
   ; mov edx, OFFSET txti
    ;call WriteString
    mov ESI, OFFSET arraySD
    mov ECX, lengthof arraySD
    mov EBX, TYPE arraySD
    call DumpMem
    call Crlf
    ; Total
    mov edx, offset prtot
    call WriteString
    call Crlf
    mov eax,total
    call writehex
    call crlf
    ; ADIOS
    mov edx, OFFSET adios
    call WriteString
    call Crlf
    
    exit
main ENDP
; Termina el procedimiento principal

; Termina el area de Ensamble
END main