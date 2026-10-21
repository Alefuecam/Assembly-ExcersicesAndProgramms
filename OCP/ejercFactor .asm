TITLE *MASM Template	(EjercicioCD2.asm)*

; Descripcion general:
; Ejercicio 2

; Librerias 
INCLUDE Irvine32.inc

.DATA
n DWORD ?
factor DWORD ?
arrLista REAL8 10 DUP(?)

msjN BYTE "Valor de n: ", 0
msjFactor BYTE "Valor de Factor: ", 0
adios BYTE "ADIOS", 0
msjMenor BYTE "El menor de la lista es: ", 0
coma BYTE ", ", 0


.CODE
; Procedimiento principal
main PROC
    finit

    ; pide el dato factor
    .REPEAT
        mov EDX, OFFSET msjFactor
        call WriteString
        call ReadInt
        mov factor, EAX
    .UNTIL factor >= 0 && factor <= 9
	call CrLf

    ; pide el dato n 
    .REPEAT
        mov EDX, OFFSET msjN
        call WriteString
        call ReadInt
        mov n, EAX
    .UNTIL  n >= 1 && n <= 10
	call CrLf

    ; LeerLista(n, arrLista)
    PUSH n
    PUSH offset arrLista
    Call LeerLista

    ; FacLista(n, factor, arrLista)
    push factor
    PUSH n
    PUSH offset arrLista
    Call FacLista
    ; MenorLista(n, arrLista)

    ; Imprime(n, arrLista)
    PUSH n
    PUSH offset arrLista
    call Imprime
    ; imprime “Adios”
    mov EDX, OFFSET adios
    call CrLf
    call WriteString

    EXIT
main ENDP
; Termina el procedimiento principal


; LeerLista(mll, arrll)
    ; Lee los "m" valores reales y los deja en "arr"
.DATA
dirRetll DWORD ?
mll DWORD ?
arrll DWORD ?
msjArrLista BYTE ". Valor de ArrLista: ", 0
.CODE
LeerLista PROC
     pop dirRetll
     pop ESI ; va offset
     pop mll ; va n
     
     mov EBX,0

     .WHILE EBX < mll
          mov eax, ebx
          inc eax
          call writeint
          mov edx, OFFSET msjArrLista
          call writeString
          call ReadFloat
          fstp REAL8 PTR [ESI + ebx*type REAL8 ] ; guarda valor de lista en [esi], primera vez ebx vale 0
          ;EL PTR ES NECESARIO PORQUE SINO NO SABES QUE TAMAÑO DEBE SER GUARDADO
          inc EBX
     .ENDW

     push dirRetll
    RET
LeerLista ENDP


; FacLista(m, f, arr)
    ; Multiplicar los "m" valores reales por "f" y
    ; dejarlos en "arr"
.DATA
dirRetfl DWORD ?
mfl DWORD ?
f DWORD ?
arrfl DWORD ?
.CODE
FacLista PROC
;fild f convertir de entero a punto flotante y lo pone en st(0), igual hay fmul
;multiplica valores de arreglo por factor

     pop dirRetfl
     pop ESI ; va offset
     pop mfl ; va n
     pop f
     
     mov EBX,0

     .WHILE EBX < mfl
     ;vale la pena meter factor priera e ir multilicnado (foto de como se veria en cel)
          ;es fld y despues y despues mutiplicas por factor
          ;y despues el fstp ; que es pop al [esi]
          fstp REAL8 PTR [ESI + ebx*type REAL8 ] ; guarda valor de lista en [esi], primera vez ebx vale 0
          ;EL PTR ES NECESARIO PORQUE SINO NO SABES QUE TAMAÑO DEBE SER GUARDADO
          inc EBX
     .ENDW

     push dirRetfl


    RET
FacLista ENDP


; MenorLista(m, arr)
    ; Calcule y regrese el menor de los valores
    ; reales y su índice.
    ; El menor, lo regresara por el FPU Stack.
    ; El índice, por el stack del programa.
.DATA
dirRetml DWORD ?
mml DWORD ?
arrml DWORD ?
menor REAL8 ?
menorIndex DWORD ?
.CODE
MenorLista PROC

    RET
MenorLista ENDP


; Imprime(m, arr)
    ; Imprime los "m" valores reales
.DATA
dirReti DWORD ?
mi DWORD ?
arri DWORD ?
bote REAL8 ?
.CODE
Imprime PROC
     pop dirReti
     pop ESI ; va offset
     pop mi ; va n
     call crlf
     mov EBX,0

     .WHILE EBX < mi
          fld REAL8 PTR [ESI + ebx*type REAL8 ];equivalente a push, pasa valor del stack fpu a arreglo, pero no limpi ese valor en stack
          call WriteFloat ; imprime lo que hay en stack fpu
          call crlf
          fstp bote;borra ese valor ya no usado, lo guarda en bote 
          ;EL PTR ES NECESARIO PORQUE SINO NO SABES QUE TAMAÑO DEBE SER GUARDADO
          inc EBX
     .ENDW
     call crlf
     push dirReti

    RET
Imprime ENDP


END main
; Termina el área de Ensamble