.include "./m328Pdef.inc"

.equ LDIG = 0x321
.equ HDIG = 0x322
.def den = r23
.def quo = r24
.def num = r25
.def numA = r22
.def uno = r21
.def summ= r20


init:
    call serial_init
    ldi r31, 0x41;le tengo que sumar dos que seria 0x41
	;para que acepte 4 digitos hago mas grande eset contadpr

start:
    ldi r19, 0x0a ;load newline onto r19
    push r19      ;push newline onto the stack
    ldi r19, 0x3e ;load '>' onto r19
    call serial_transmit ;print '>'

	;loop recibe tres numeros de dos digitos
loop:
     call serial_receive 
     cpi r19, 0x0a;
     breq third
     dec r31
     cpi r31, 0x40
     breq firstA 
	 cpi r31, 0x3f
	 breq firstB
     cpi r31, 0x3e;
     breq secondA 
	 cpi r31, 0x3d
	 breq secondB
	 cpi r31, 0x3c;
     breq tA ;
	 cpi r31, 0x3b
	 breq tB 
     rjmp stop
firstA:
     call serial_transmit;imprimo valor que se escribio 
     mov r30, r19;aqui agarra primer digito sin comprimir
	 andi r30, 0x0f;
     rjmp loop ;
firstB:
     call serial_transmit;imprimo valor que se escribio 
     mov r28, r19;
	 andi r28, 0x0f
	 ldi r19, 0x2a;
     rjmp loop ;regreso a loop
secondA:
    call serial_transmit
    mov r29, r19
	andi r29, 0x0f;
	rjmp loop
secondB:
    call serial_transmit
    mov r27, r19
	andi r27, 0x0f
    rjmp loop 
tA:
    call serial_transmit
    mov r25, r19
	andi r25, 0x0f
	rjmp loop
tB:
    call serial_transmit
    mov r31, r19
	andi r31, 0x0f
    rjmp sum ;salto a rutina principal
third:
    pop r19
    rjmp loop

sum:
;a queda en r30, b en r29 y c en r28
	; r30,29 y 28 tienen un valor sin comprimir 
	ldi r26, 0x0a  
   mul r30, r26;aqui lo que hago es multiplicar el primer digito por 10 
   mov r30, r0; la multiplicacin se guardo en  r0 por eso la paso a r30
   add r30,r28; le sumo el resto es decir en el caso del 29 multiplico 2 por 10 y sumo 9
   ;hago lo mismo para el otro par
   mul r29, r26
   mov r29,r0
   add r29,r27

   mul r25, r26
   mov r25,r0
   add r31,r25

	mov summ, r30	; sum = a
	add summ, r29	; C##sum = a + b (C: carry flag; ##: concatenated)
	rol r26	; save carry
	mov r21, r29	; subtrahend = b
	add r21, r31	; C##subtrahend = b + c
	sbrc r21, 0	; if one of the bits to shift out is 1,
	sbr r21, 1	; carry will be set as a result of the asr below
	ror r21	; subtrahend = trunc((b + c) / 2) (conceptionally)
	asr r21	; subtrahend = trunc((b + c) / 4) (conceptionally)
	sbc summ, r21 ; sum = 4(a + b) / 4 - ceil((b + c) / 4) (hopefully)
	sbci r26, 0
	ror r26
	ror summ ; sum = (4a + 3b -c) / 8 (hopefully)
	;sum tiene respuesta que quiero imprimir

  
   rcall bin_ascii_converterA
   rcall printA
   rjmp stop


stop:
     rjmp stop

;hex to dec
bin_ascii_converterA : 
         ldi den, 10
		 ldi r27, 0
		 ldi r28,0
		 ldi r18,0
		 ldi uno,0x01
		 mov num, summ
         rcall divideB
	     ori num, 0x30;equivalente a sumar 30 para dejar en ascii
		 sts HDIG, num ;se guarda el ascii del ddigito alto
		 mov num, quo
		 rcall divideB
		 ori num, 0x30
		 sts LDIG, num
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
	  ; ldi r20, 0x00
	   ldi r28, 0x00
       ldi r30, 2 ; 
       lds r16, HDIG
	   push r16
	   lds r17, LDIG
	   push r17
	   ;lds r20, SDIG
	   ;push r20
	   ;lds r28, UDIG
	   ;push r28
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
