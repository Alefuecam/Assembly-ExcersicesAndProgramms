  TITLE *MASM Template	(EjercicioCD2.asm)*

; Descripcion general:
; Ejercicio 2

; Librerias 
INCLUDE Irvine32.inc

.DATA
n DWORD 14;12 ; un facotrial mas grande desborda factorial y deja de funcionar
x dword 2
m DWORD 2
ayuda dword ?
resExp DWORD 0
resSum dword 0
dos dword 2
eps real8 1.0e-10

xR real8 6.1086523
resF dword ?
resE real8 ?
acc real8 0.0
auxDiv real8 ?
basura real8 ?
resFR real8 ?

.CODE
; Procedimiento principal
main PROC
    finit
    ;prueba de metedodo factorial
    ;push n
    ;call MetodoFac
    ;call writefloat
    ;call crlf
    ;fstp basura;
   ; fstp basura;
   ;
   ;Prueba de exponencial
    ;fld xR
     ;push n
      ; call MetodoExp
       ; ;fst resE
        ;call writefloat 
        ;call crlf
    ;fstp basura
    ;fstp basura
    mov ecx,0
    mov esi,0 ; es el n que va de 0 a infinito
;resSum > eps
    .WHILE ecx < n
        mov ayuda,esi ;para no perder esi
        shl esi,1 ;2n
        inc esi ;2n+1

        push esi
        call MetodoFac 
        fst resFR
        ;call writefloat
        ;call crlf
        fstp basura;

        fld xR
        push esi
       call MetodoExp
        fst resE
        ;call writefloat 
        ;call crlf
        fstp basura;

        fld resE
        ;call writefloat 
        ;call crlf
       ;fld resFR
       ;call writefloat 
        ;call crlf
        
        fdiv resFR
        ;call writefloat
        ;call crlf

        fstp auxDiv
        fstp basura
        ;

        fld acc
        fld auxDiv
        test ecx, 00000001b
        JZ impar;jump to flag if zero
           fsub
          jmp sigue
       impar:
           fadd
        sigue:
        ;call writefloat
        ;call crlf
        fstp acc
        fstp basura
        mov esi,ayuda;recupero esi
        inc esi
        inc ecx
    .ENDW

    
    fld acc
    call writefloat
    

    
    EXIT
main ENDP
; Termina el procedimiento principal


; MetodoFactorial(auxA)
    ; hace factorial de parametro que recibe
.DATA
dirRetFac DWORD ?
auxA dword ?
resA dword ?
uno real8 1.0
resAlex real8 ?
.CODE
MetodoFac PROC
     pop dirRetFac
     pop auxA ; va n
     fild auxA
     ;call writefloat
     ;call crlf
     fild auxA
    ; call writefloat
     ;call crlf
     fsub uno
     ;call writefloat
    ; call crlf
     mov ebx,auxA
     
     dec ebx
    .IF ebx == 0
        fld uno
    .ELSE
        .WHILE ebx >= 1
            fmul
            ;call writefloat
            ;call crlf
            dec ebx
            mov auxA,ebx
            fst resAlex
            fild auxA
            ;call writefloat
            ;call crlf
        .ENDW
        fld resAlex
     .ENDIF
     
     push dirRetFac
     
    RET
MetodoFac ENDP


; MetodoExp(x,m)
    ; eleva x a un exponencial m
.DATA
dirRetExp DWORD ?
auxX real8 ?
auxM dword ?
resB real8 ?
.CODE
MetodoExp PROC
;fild f convertir de entero a punto flotante y lo pone en st(0), igual hay fmul
;multiplica valores de arreglo por factor

     pop dirRetExp
     pop auxM ; 
     fst auxX
     mov EBX,auxM
     .WHILE EBX > 1
          fld auxX
          fmul 
          dec EBX
     .ENDW
     push dirRetExp

    RET
MetodoExp ENDP


END main
; Termina el área de Ensamble