TITLE Program Template          (OpArrArg.asm)

; Ejercicio BN
; Este programa llama un procedimiento con pasaje por stack.

; Irvine Library procedures and functions
INCLUDE Irvine32.inc



.DATA
; PROC main

res dword 0
adios 	Byte "ADIOS.", 0

dato 	BYTE "teclee dato n:  ",0

suma 	BYTE "la suma es: ", 0

arraySD dword ?
.CODE
main PROC
;call crlf arruina call gotoxy 
    CALL Clrscr
    MOV DH, 8 ;fila
    MOV DL, 14;columna
    CALL Gotoxy

    mov edx, offset dato
    call WriteString
    call ReadInt
    
    push 8
    push eax
    
    call Salarios 
   pop res
; Despliega un dump de memoria de arrayi.
   mov edx, offset suma
   call writestring
   mov eax,res
   call writeint
   call crlf

    

    mov edx, OFFSET adios
    call WriteString
    call Crlf

    EXIT
main ENDP

.DATA
; PROC ssalarios, variables locales
numero sDWORD ?
dirRet DWORD ?
fila Dword ?
acc dword ?
.CODE
Salarios PROC


;   A continuación vendría el código
pop dirRet
;pop arr2d
pop numero
pop fila
    mov ebx, 1
   ; mov esi, arr2d
    ;ecx acumulador
    mov esi,0
   .WHILE ebx<=numero 
            inc fila
            ;push eax;guardo valor
            
            push fila
            call Possal
            call readint
            ;mov acc,eax
            ;pop eax
            add esi,eax
            inc ebx
    .ENDW
    ;eax tiene suma
    ;push fila
	push esi
    push dirRet

    mov AL, "#"
    CALL WriteChar
    RET
Salarios ENDP

.DATA
; PROC Possal, variables locales

dirRet2 DWORD ?
ts BYTE "tecle el ",0
salario 	BYTE " salario:",0
.CODE
Possal PROC
pop dirRet2
pop ecx;fila en la que voy
 MOV DH, CL
        MOV DL, 14
        CALL Gotoxy
        mov edx, offset ts
            call writestring;tecle el
            mov eax,ebx
            call writeint
            mov edx, offset salario;salario:
            call writestring
            
            
push dirRet2
        RET
Possal ENDP
END main