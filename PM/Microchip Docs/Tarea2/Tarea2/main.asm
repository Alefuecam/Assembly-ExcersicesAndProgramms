;
; Tarea2.asm
;
; Created: 9/6/2023 3:25:57 PM
; Author : alefu
;


; Replace with your application code
;
; AssemblerApplication3.asm
;
; Created: 09/08/2023 06:18:12 p. m.
; Author : HRODRIGUCO
;
; Replace with your application code
;el programa tiene la capacidad de recibir digitos deo 00-99 decimal en pares, escritos ABCD donde A representa el primer digito del
;primer numero B el segundo digito de primer numero, C el primer numeor del segundo digito y D el segundo del segundo
;Se hace la multi[licacion AB*CD. Se regresa un valor decimal
;En el monitor serial poner los digitos en el formato puesto anteriormente y dar enter
;siempre se regresan cuatro digitos, si se mete 0203 se regresa 0006, si se mete 9999 regresa 9801. 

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


init:
    call serial_init
    ldi r31, 0x41;le tengo que sumar dos que seria 0x41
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
     cpi r31, 0x40;si son iguales pues 3f-1 es 3e y salto a first (no salto en segunda vuelta)
     breq firstA ;si son iguales brinco a first que extraer el primer numero y regresa a loop no a este punto
	 cpi r31, 0x3f
	 breq firstB
     cpi r31, 0x3e;comparo con = 3e -1 es 3d y si salto a second en segunda vuelta
     breq secondA ;extraer el segundo numero y salta a sum
	 cpi r31, 0x3d
	 breq secondB 
     rjmp stop
	 ;para que acepte do
firstA:
     call serial_transmit;imprimo valor que se escribio 
     mov r30, r19;aqui agarra primer digito sin comprimir
	 ;call serial_receive
	 ;pop r19;no del cod original
	 ;call serial_transmit;no del ori
	 ;mov r28, r19; en teoria aqui tendira el segundo digito sin comprimir
	 andi r30, 0x0f;deja los primero cuatro boits en 0 pq hace and con 0h y los ultimos 4 se quedan igual pq hacen and con 1 (Fh)
	 ;andi r28, 0x0f;
	 ;ldi r19, 0x2a;mete el mas 0x2b es el +
	 ;call serial_transmit;imprime el + o *
     rjmp loop ;regreso a loop
firstB:
     call serial_transmit;imprimo valor que se escribio 
     mov r28, r19;aqui agarra primer digito sin comprimir
	 ;call serial_receive
	 ;pop r19;no del cod original
	 ;call serial_transmit;no del ori
	 ;mov r28, r19; en teoria aqui tendira el segundo digito sin comprimir
	 andi r28, 0x0f;deja los primero cuatro boits en 0 pq hace and con 0h y los ultimos 4 se quedan igual pq hacen and con 1 (Fh)
	 ;andi r28, 0x0f;
	 ldi r19, 0x2a;mete el mas 0x2b es el +
	 call serial_transmit;imprime el + o *
     rjmp loop ;regreso a loop
secondA:
    call serial_transmit
    mov r29, r19
	;call serial_receive
	;pop r19; no del ori
	;call serial_transmit;no del ori
	;mov r27, r19
	andi r29, 0x0f;deja los primero cuatro boits en 0 pq hace and con 0h y los ultimos 4 se quedan igual pq hacen and con 1 (Fh)
	;andi r27,0x0f;
    ;rjmp sum ; en teoria en este punto deberia tener el primer digito en r30 sin comprimir, el segundo en r28, el tercero en r29 y el cuarto en r27
	rjmp loop
secondB:
    call serial_transmit
    mov r27, r19
	;call serial_receive
	;pop r19; no del ori
	;call serial_transmit;no del ori
	;mov r27, r19
	andi r27, 0x0f;deja los primero cuatro boits en 0 pq hace and con 0h y los ultimos 4 se quedan igual pq hacen and con 1 (Fh)
	;andi r27,0x0f;
    rjmp sum 
	
	; en teoria en este punto deberia tener el primer digito en r30 sin comprimir, el segundo en r28, el tercero en r29 y el cuarto en r27

sum:
;ya tengo en r30 y r28 los un digito cada uno y en r29 y r27 un digito cada uno
;junto representan un numero de dos digitos
;el problema es que estan sin comprimir, podria com[rimirlos pero si el usuario metio 29, y el 2 se guarda en un reg y el 9 en otro
;y despues los comprimo quedaria 29 pero hexa que no es lo mismo. Mi solucion es multiplicar el primer digito por 10 (0x0a) y sumar el segundo digito

   ldi r26, 0x0a  
   mul r30, r26;aqui lo que hago es multiplicar el primer digito por 10 
   mov r30, r0; la multiplicacin se guardo en  r0 por eso la paso a r30
   add r30,r28; le sumo el resto es decir en el caso del 29 multiplico 2 por 10 y sumo 9
   ;hago lo mismo para el otro par
   mul r29, r26
   mov r29,r0
   add r29,r27
   ;en este punto r 30 y r29 tienen valores que representan dos digitos
   mul r30, r29; r0 guarda byte bajo r1 byte alto 
   mov r30,r0
   mov r29, r1
   rcall bin_ascii_converterA
   rcall printA
   rjmp stop
third:
    pop r19
    rjmp loop

stop:
     rjmp stop

;hex to dec
bin_ascii_converterA : 
         ldi den, 10
		 ldi r27, 0
		 ldi r28,0
		 ldi r18,0
		 ldi uno,0x01
		 mov num, r30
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
