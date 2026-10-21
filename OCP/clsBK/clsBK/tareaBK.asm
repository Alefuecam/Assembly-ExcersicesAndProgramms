TITLE Ejercicio Suma de los elementos de un arreglo

; Descripcion:
; Ejemplo de uso de direccionamiento indirecto con operandos indirectos,
; en la suma de elementos de un arreglo.
; Todas las impresiones enteras se haran en Hexadecimal.

; Irvine Library procedures and functions
INCLUDE Irvine32.inc

.DATA
; Variables
n sdword ?
minimo sdword 127
posMin dword ?
     ; en Hexadecimal

;var sdword 0
; Textos para la Consola
mcr = 0dh
mlf = 0ah
mnul = 0h
total dword ?
dato 	BYTE mcr, mlf, "Dato  n:", mcr, mlf, mnul
adios 	BYTE mcr, mlf, "ADIOS.", mcr, mlf, mnul
ingresa 	BYTE mcr, mlf, "ingresa cabtidad de datos ", mnul
error 	BYTE mcr, mlf, "error", mcr, mlf, mnul
temp 	BYTE mcr, mlf, "teclee la ",mnul
temp2 	BYTE " temperatura:",mnul
elMinimo 	BYTE mcr, mlf, "el minimo es: ", mnul
laposMin	BYTE mcr, mlf, "en la posicion:  ", mnul
arraySD SDWORD ? 


.CODE
; Procedimiento principal
main PROC
    
    inicio:
    mov edx, offset ingresa
    call WriteString
    call crlf
    call ReadInt
    call crlf
    .IF eax<1 || eax>10
        mov edx, offset error
        call writestring
        call crlf
        call writeint
        call crlf
        jmp inicio
    ;.ELSEIF eax>10
      ;  mov edx, offset error
      ;  call writestring
      ;  call crlf
      ;  call writeint
      ;  call crlf
      ;  jmp inicio
    .ELSE
        call writeint
        call crlf
        mov n,eax
        mov ebx, 1
        mov ecx,minimo ;para encontrar minimo
        mov esi, offset arraySD
        .WHILE ebx<=n 
            
            mov edx, offset temp
            call writestring;teclee la 
            mov eax,ebx
            
            call writeint
            mov edx, offset temp2;temperatura:
            call writestring
            call crlf
            call readint
            mov [esi], eax;guardo en arreglo
            add esi, type arraySD;recorro arreglo
            .IF sdword ptr eax<minimo ;para encontrar minimo
                mov minimo,eax
                mov posMin,ebx
            .ENDIF
            inc ebx
        .ENDW
    .ENDIF
    ;imprimo arreglo al reves, aprovecho que ebx tiene valor de posicion final y esi apunta a ultima direccion
    ;ojo ebx es una mayor igual esi
    dec ebx
    sub esi, type arraySD
    .WHILE ebx>0
        mov eax,[esi]
        sub esi, type arraySD
        mov edx, offset temp2;temperatura:
        call writestring
        call writeint
        TEST eax,00000001b ; para ver si par o impar, and no destructivo
		jz parValue ;jump if zero flag is set (z=1 seria que es par)si es par imprimo P
		mov eax,'I'
        call writechar
		call crlf
		jmp aux
		parValue: ;es impar imprimo I
		mov eax,'P'
        call Writechar
		call crlf
        aux:
        dec ebx
    .ENDW
     
    ;mov ESI, OFFSET arraySD
    ;mov ECX, n;lengthof arraySD
    ;mov EBX, TYPE arraySD
    ;call DumpMem
    ;call Crlf

    mov edx, offset elMinimo
    call writestring
    mov eax, minimo
    call writeint
    call crlf
    mov edx , offset laposMin
    call writestring
    mov eax, posMin
    call writeint

    exit
main ENDP
; Termina el procedimiento principal

; Termina el area de Ensamble
END main