;
; AssemblerApplication3.asm
;
; Created: 8/18/2023 1:49:19 PM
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
;El siguiente codigo multiplica dos numeros dados en formato ascii, es decir '2' se da en 32h
;Si se resta 30h a un numero ACII en hexa qse convierye dicho valor a su valor deseado. Esto porque los digitos 0 a9 son 30h a 39h en ASCii
;El numero 30 tiene que ser convertido a su complemento 2 o simplemente usar el 0xD0
;despues se usa un ciclo para sumar A veces el numero B 
.include "./m328Pdef.inc"
.ORG 0x00
		Ldi r20, 0x00
		ldi r16, 0x32 ; usamos de ejemplo el numero '2'
		ldi r17, 0x09 ; usamos el numero '9'
		LDI r18, 0xd0; uso el c2 de 30
		ADD r16, r18; convierto '2' a 0x02
		add r17,r18; convirto '9' a 0x09
Again:  add r20, r16; iniciia ciclo
		Dec r17
		BRNE Again; branch si r17 no es cero
		STS 0x15,r20; guardo en localidad de memoria 0x15 el valor 
OVER:
	RJMP OVER


