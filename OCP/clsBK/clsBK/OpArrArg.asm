TITLE Program Template          (OpArrArg.asm)

; Ejercicio BN
; Este programa llama un procedimiento con pasaje por stack.

; Irvine Library procedures and functions
INCLUDE Irvine32.inc

;SIMBOLOS
mcr=0dh
mlf=0ah
mnul=0h

.DATA
; PROC main
arrayi SDWORD 40h, 20h, 30h, 50h, 15h;10h,-10h,0h,20h,-5h;1B
nuni DWORD LENGTHOF arrayi
arrayr SDWORD 5 DUP(?)
suma SDWORD ?

txti BYTE mcr,mlf,"DumpMem de arrayi.",mnul
txtr BYTE mcr,mlf,"DumpMem de arrayr.",mnul
txts BYTE mcr,mlf,"Suma de elementos de arrayi = ",mnul
adios BYTE mcr,mlf,"ADIOS.",mnul

.CODE
main PROC

    ; call sycArrdw(arrayi, nuni, arrayr)
    ; ???
    ;primero paso parametros a stack
    push offset arrayi
    push nuni
    push  offset arrayr
    call sycArrdw
    pop suma
    ; ???

    ; Despliega un dump de memoria de arrayi.
    mov edx, OFFSET txti
    call WriteString
    mov ESI, OFFSET arrayi
    mov ECX, nuni
    mov EBX, TYPE arrayi
    call DumpMem
    call Crlf

    ; Despliega un dump de memoria de arrayr.
    mov edx, OFFSET txtr
    call WriteString
    mov ESI, OFFSET arrayr
    mov ECX, nuni
    mov EBX, TYPE arrayr
    call DumpMem
    call Crlf

    ;imprime suma
    mov edx, offset txts
    call WriteString
    mov eax,suma
    call writeHex

    mov edx, OFFSET adios
    call WriteString
    call Crlf

    EXIT
main ENDP

.DATA
; PROC sycArrdw, variables locales
arr1d DWORD ? ; direccion de arrayi
unidades DWORD ?
arr2d DWORD ? ;direccion de arrayr
dirRet DWORD ?
res SDWORD 0

.CODE
sycArrdw PROC
; sycArrdw(arr1d, unidades, arr2d) direccion, cantidad, direccion
; Copia un arreglo dw en otro, restandole 30h a cada elemento del segundo arreglo,
; ademas suma todos los elementos del segundo arreglo.
; Recibe
;     Stack: arr1d@, unidades, arr2d@
; Regresa
;     Stack: suma de los elementos del segundo arreglo
; Varibles automaticas y locales
; arr1d, unidades, arr2d, dirRet

;   A continuación vendría el código
pop dirRet
pop arr2d
pop unidades
pop arr1d
mov ESI, arr1d; donde arr1d=offset arrayi
mov EBX, arr2d
;mov EBX, TYPE arrayi

mov EAX, 0 ; sumador
.WHILE unidades > 0
    MOV EAX,[ESI]; EAX tiene rpimer elemento de arreglo; No resto directo a arreglo porque no quiero que sea destructivo
    sub eax,30h;le resto 30h
    mov [ebx],EAX; segundo arreglo tiene respuesta
    add res,eax;aprovecho ciclo para ir sumando
    add ESI, type arr1d; en realida debe ser type array i, pero solo tengo el offset de arrayi, no se si type arrd1 funcione
    add ebx,type arr1d;para avanzar a siguiente casilla
    dec unidades;

.ENDW

push res
push dirRet

	
    RET
sycArrdw ENDP

END main