;
; Tarea1.asm
;
; Created: 8/22/2023 1:13:42 PM
; Author : alefu
;
; la multiplicacion debe dar como resultado algo entre 0-9
;

; Replace with your application code
.include "./m328Pdef.inc"
ldi r30, 0x02; quiero un ciclo de dos vueltas
ldi r21, 0xd0; c2 de 30
ldi r28, 0x30; para regersar a ascii
ldi r20, 0x00
init:
call serial_init
	ldi r19, 0x0a
	push r19
	ldi r19, 0x3e; simbolo ascii de >
	call serial_transmit
loop:
	call serial_receive
	call serial_transmit
	cpi r19, 0x0a
	breq tal
	push r19
	rjmp loop
tal:
	pop r19
	mov r29, r19; paso a r29 segundo valor
	pop r19
	mov r18, r19; paso a r18 primer valor
	add r29, r21; los paso a su valor 'real' en hexa sumando el c2 de 0x30
	add r18, r21
Multi: ;inicio ciclo que suma n veces algo, n siendo el primer valor que se metio
	add r20, r29; r20 fue inicliazado como cero
	dec r18
	brne Multi
	add r20, r28; r20 contiene el valor en hexa, si le sumo 30h lo paso a ascii y se puede imprimir
	mov r19, r20
	call serial_transmit; iprimo lo que haya en r19
	; el grn problema es que el resulatdo de la multiplicacion no puede ser mayor a 9. o sea 3*3 se puede 3*4 no
	; esto porque te va a regresar un valor ascii fuera del 0-9
	
over:
	rjmp over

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
sbrs r16, 5; skip if bit in register is set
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
