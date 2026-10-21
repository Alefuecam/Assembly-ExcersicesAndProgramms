;
; Tarea3div.asm
;
; Created: 10/5/2023 9:53:58 AM
; Author : alefu
;


; Replace with your application code
.include "./m328Pdef.inc"

.equ LDIG = 0x321
.equ HDIG = 0x322
.equ SDIG = 0x323
.equ UDIG = 0x324
.def den = r23
.def quo = r24
.def num = r25
.def numA = r22
.def uno = r21
 .def	drem16uL=r14 ;remainder
 .def	drem16uH=r15
 .def	dres16uL=r16
 .def	dres16uH=r17
 .def	dd16uL	=r16 ;divideno
 .def dd16uH	=r17  
.def dv16uL	=r18 ;divisor
 .def dv16uH	=r31
 .def dcnt16u	=r20 ;contador

init:
    call serial_init
    ldi r31, 0x45;le tengo que sumar dos que seria 0x41
	;para que acepte 4 digitos hago mas grande eset contadpr

start:
    ldi r19, 0x0a ;load newline onto r19
    push r19      ;push newline onto the stack
    ldi r19, 0x3e ;load '>' onto r19
    call serial_transmit ;print '>'

loop:
     call serial_receive ;receive a character,seguda vuelta r19 vale * ahora vale digito
     cpi r19, 0x0a; no salto a third en primera vuelta (pues r19 vale 0x3e) , no entro en segunda
     breq third;si son iguales brinco a third que saca lo que hay en stack (no salto enn segunsa vuelta)
     dec r31;que es 3f pasa a 3e, en segunda r31 vale 3d
     cpi r31, 0x44;si son iguales pues 3f-1 es 3e y salto a first (no salto en segunda vuelta)
     breq firstA ;si son iguales brinco a first que extraer el primer numero y regresa a loop no a este punto
	 ;mov r20,r30
	 cpi r31, 0x43
     breq firstB ;si son iguales brinco a first que extraer el primer numero y regresa a loop no a este punto
	 ;mov r21,r30
	 cpi r31, 0x42
	 breq firstC
	 ;mov r22, r30
     cpi r31, 0x41;
     breq firstD ;extra cuarto digito e imprime /
	 ;mov r23,r30
	 cpi r31,0x40
	 breq secondA ;primer digito de swgundo numero
	 ;mov r24,r30
	 cpi r31,0x3f
	 breq secondB ;segundp digito
	 ;mov r25,r30
	 cpi r31,0x3e
	 breq secondC;tercer digito
	 ;mov r26,r30
	 cpi r31,0x3d
	 breq secondD ; ultimo digito
	 ;mov r24,r30
     rjmp stop
	 ;para que acepte do
firstA:
     call serial_transmit;imprimo valor que se escribio 
     mov r20, r19
	 andi r20, 0x0f
     rjmp loop ;regreso a loop
firstB:
     call serial_transmit;imprimo valor que se escribio 
     mov r21, r19
	 andi r21, 0x0f
     rjmp loop ;regreso a loop
firstC:
     call serial_transmit;imprimo valor que se escribio 
     mov r22, r19
	 andi r22, 0x0f
     rjmp loop ;regreso a loop
firstD:
     call serial_transmit;imprimo valor que se escribio 
     mov r23, r19;
	 andi r23, 0x0f;
	 ldi r19, 0x2f;mete /
	 call serial_transmit;/
     rjmp loop ;regreso a loop
secondA:
     call serial_transmit;imprimo valor que se escribio 
     mov r24, r19
	 andi r24, 0x0f
     rjmp loop ;regreso a loop
secondB:
     call serial_transmit;imprimo valor que se escribio 
     mov r25, r19
	 andi r25, 0x0f
     rjmp loop ;regreso a loop
secondC:
     call serial_transmit;imprimo valor que se escribio 
     mov r26, r19
	 andi r26, 0x0f
     rjmp loop ;regreso a loop
secondD:
    call serial_transmit
    mov r30, r19
	andi r30, 0x0f
    rjmp sum 
	
	; Al momento de entrar a sum: el primer digito del primer numero esta en r20 ,2do en r21, 3ro r22 y el ultimo en r23
	;el segundo digito igual r24 primero, r25 segundo, r26 tercero y r30 ultimo
	;todos sin comprimir 
third:
    pop r19
    rjmp loop
sum:
	;	tengo que pasar numero de cuatro digitos a su valor decimal, para esto tengo que multiplicar el primer numero por 1000 y sumarlo
	;al segundo digito (por 100) y sumarlo al tecer digito (por 10) y al ultimo digito por 1
	;la isntruccion mul no nos ayuda para la multilicaacion por 1000
	;entonces empleo otro metodo
	;Si quiero multiplicar AB*Y, donde cada letra es un digito 
	;AB*Y= (B*Y)+(A*Y << 1); los shifts son equivalentes a mjutiplicar por 10 en una mutiplicacion de decimal
	;funciona igual si vemos a cada letra cmo un numero hexa
	;1000 en hex es 3e8, o sea tres digitos
	;ABC*Y=C*Y+(B*Y<<1)+(A*Y<<2), DONDE <<1 es multiplicar por 10 y <<2 por 100 
	;1000 es un numero de "dos digitos" de 8 bits
	ldi r27, 250 ;parte baja de 1000
	ldi r28,0 ;parte alta de 1000
	ldi r29,0
	;ldi r31,0x10
	;ldi r16,0
	;mutiplico r20 por 1000 
	mul r27,r20
	mov r14,r0
	mov r15,r1
	add r28,r14;1250
	adc r29,r15
	add r28,r14;uno 1250+1250
	adc r29,r15
	add r28,r14;dos1250+1250+1250
	adc r29,r15
	add r28,r14;tres 
	adc r29,r15

	ldi r27, 0x64; cien hexa
	mul r27,r21
	mov r14,r0
	mov r15,r1
	add r28,r14
	adc r29,r15

	ldi r27,0x0a; diez hexa
	ldi r16,0
	mul r27,r22
	add r28,r0
	adc r29,r1

	add r28, r23
	adc r29, r16

	;clr r16
	
   ;r29 tiene H y r28 tiene L del primer numero
   
   ldi r27, 250 ;parte baja de 1000
	ldi r21,0 ;parte alta de 1000
	ldi r22,0
	;ldi r31,0x10
	;ldi r16,0
	;mutiplico r20 por 1000 usando formula descrita arriba
	mul r27,r24
	mov r14,r0
	mov r15,r1
	add r21,r14;1250
	adc r22,r15
	add r21,r14;uno 1250+1250
	adc r22,r15
	add r21,r14;dos1250+1250+1250
	adc r22,r15
	add r21,r14;tres 
	adc r22,r15
   
    ldi r27, 0x64; cien hexa
	mul r27,r25
	add r21,r0
	adc r22,r1

	ldi r27,0x0a
	mul r27,r26
	add r21,r0
	adc r22,r1

	ldi r16,0
	add r21,r30
	adc r22,r16
  
   ;empieza rutina dada pior profesor
clr r16
   clr r17
   clr r14
   clr r15
   mov dd16uL, r28
   mov dd16uH, r29
   mov dv16uL,r21
   mov dv16uH,r22
   

  div16u:	clr	drem16uL	;clear remainder Low byte
		sub	drem16uH,drem16uH ;clear remainder High byte and carry
		ldi	dcnt16u,17	;init loop counter
	 ;rjmp d16u_1
	 ;rjmp sat

  d16u_1:	;cpi dcnt16u,1
			;breq sat
			rol dd16uL
			rol	dd16uH		;shift left dividend
			dec	dcnt16u		;decrement counter
			brne d16u_2 ; AQUI (Salto si Z=0)
			rjmp sat; originalmente habia un ret aqui, pero se quedaba en un loop infinito
  d16u_2:	rol drem16uL
		rol	drem16uH
		sub	drem16uL,dv16uL
		sbc	drem16uH,r31
		brcc d16u_3
		add	drem16uL,dv16uL
		adc	drem16uH,r31
		clc
		rjmp d16u_1 ;Originalmente esta instruccion hacia que nos quedaramos trabados. No es lo mismo un branch a un jump. 
  d16u_3: sec 
		rjmp d16u_1
;LO que pasaba es que cuando no se hacia el branch coreespondiente al contador igual a cero (comentado con "AQUI")
;se ejecutba ret, ret te regresaba a la siguiente instruccion del rjmp (ultima isntruccion del label d16u_2). Aqui se ejecuta sec y despues rjmp d16u_1
;esto te regresa a la etiqueta d16u_1, donde se aplica el brne (pues contador valdria -1 y no es igual a 0) y se vuelve a aplicar todo
;esto lo solucione quitando el ret y poniendo un rjmp, pues cuando llego a ese punto se deberia acabar la division
;tambien se podria solucionar cambiando el brne por otro branch 
sat:
		
;resultado en dres16uL y dres16uH, que son r16 y r17
; los muevo porque otras rutinas que interactucan con serial usan esos registros
	;ldi r28, 0x0a
	;ldi r29,0xff
	mov r28,dd16uL
	mov r29,dres16uH
   rcall bin_ascii_converterA
   rcall printA
   rjmp stop


stop:
     rjmp stop

;hex to dec
bin_ascii_converterA : 
         ldi den, 10
		 ldi r27, 0
		 ldi r18,0
		 ldi uno,0x01
		 mov num, r28
		 mov numA, r29
         rcall divideA
	     ori num, 0x30;equivalente a sumar 30 para dejar en ascii
		 mov numA,r27;esta parte es importante ya que r29 que representa r1 despues de que a[licamos el algoritmo divide, debe tener cero
		 sts HDIG, num ;se guarda el ascii del ddigito alto

		 mov num, quo
		 mov numA, r18
		 rcall divideA
		 ori num, 0x30
		 mov numA,r27
		 sts LDIG, num

		 mov num, quo
		 rcall divideB;es seguro llamar a divideB porque para este punto ya num y quo caben en un byte
		 ori num, 0x30
		 sts SDIG, num

		 mov num, quo
		 ;mov numA, r18
		 rcall divideB
		 ori num, 0x30
		 sts UDIG, num
		 ret
		 ;me estoy quedando sin registros pero aqui ya puedo ocupar r27 y r28
;divide
;para poder usar lo que hay en r1 y aplicar el algoritmo tendir aque hacer resta de 16 bits, puedo usar sbc,
;para poder dar resltados mayores a 2550 (cunado quo pasa de FF) tenemos que guardar quo en dos bytes para esto uso adc y sbs, por alguna razon inc y dec
;no funcionaban correctamente 
divideA: 
        ldi quo, 0
		ldi r18,0
    d1: add quo,uno
		adc r18,r27;r18,r28 ; para poder guardar quo en dos bytes
	    sub num, den
		sbc numA, r27;
		brcc d1

		sub quo,uno
		sbc r18,r27
		add num, den
		ret
	
divideB: 
        ldi quo, 0
    d2: inc quo
	    sub num, den
		brcc d2
		dec quo
		add num, den
		ret
printA: 
       ldi r16, 0x00
	   ldi r17, 0x00
	   ldi r18, 0x00
	   ldi r20, 0x00
	   ldi r28, 0x00
       ldi r30, 4 ; imprima 4 digitos
       lds r16, HDIG
	   push r16
	   lds r17, LDIG
	   push r17
	   lds r20, SDIG
	   push r20
	   lds r28, UDIG
	   push r28
	   ldi r18, 0x3d
       push r18
    p1: 
	    pop r19
	    rcall serial_transmit
		subi r30, 1
		brcc p1
		ret


;initialise serial connection
serial_init:
         ldi r16, 103
         clr r17
         sts 0xc5, r17
         sts 0xc4, r16
         ldi r16, (1<<4)|(1<<3)
         sts 0xc1, r16
         ldi r16, 0b00001110
         sts 0xc2, r16
         ret
;transmit byte stored in r19 over serial
serial_transmit:
         lds r16, 0xc0
         sbrs r16, 5
         rjmp serial_transmit
         sts 0xc6, r19
         ret
;wait for byte to be sent, store it in r19 and return
serial_receive:
         lds r16, 0xc0 ;get value in USART Control and Status Register A
         sbrs r16, 7 ;if receive is complete skip next instruction
         rjmp serial_receive
         lds r19, 0xc6 ;load value in USART I/O data register into r19
         ret

