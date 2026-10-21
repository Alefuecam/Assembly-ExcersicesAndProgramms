TITLE EjerBIa, primer ejercicio
; Uso de macro condicionales selectivas y repetitivas.

; Irvine Library procedures and functions
INCLUDE Irvine32.inc

; SÍMBOLOS
micr = 0Dh
milf = 0Ah
minul = 00h

.DATA
n	SDWORD ?
termi   SDWORD 0
; Textos para despliegue
txtn	BYTE micr, milf, "Teclee el dato N: ", minul
txtstpt1	BYTE "Termino [", minul
txtstpt2	BYTE "] :", minul
error BYTE micr, milf, "ERROR. TRY AGAIN, out of range N: ", minul
resul BYTE micr, milf, "SUMA TOTAL SERIE: ", minul
adios BYTE micr, milf, "ADIOS.", micr, milf, minul

.CODE
main PROC
	
	mov EDX, OFFSET txtn
	.REPEAT
		call WriteString
		call ReadInt ; Dato en EAX, sin signo
		
		.IF SDWORD PTR EAX < 1
			mov EDX, OFFSET error
			call WriteString
			call WriteInt
			call Crlf
			mov EDX, OFFSET txtn
		.ENDIF
	.UNTIL SDWORD PTR EAX  > 0

	MOV n, EAX
	MOV EAX, 1
	MOV EBX, 0
	.WHILE n >= EAX
		MOV EDX, OFFSET txtstpt1
		Call WriteString
		Call WriteInt
		MOV EDX, OFFSET txtstpt2
		Call WriteString
		
		ADD termi, EAX

		MOV ECX, 1
		AND ECX, EAX
		.IF ECX == 0 ; PAR
			ADD EBX, termi
			XCHG EAX,termi
			Call WriteInt
			XCHG EAX,termi
		.ELSE
			NEG termi
			ADD EBX, termi
			XCHG EAX,termi
			Call WriteInt
			XCHG EAX,termi
			NEG termi
		.ENDIF
		Call Crlf

		INC EAX
	.ENDW
	
	; ???
	MOV EDX, OFFSET resul
	Call WriteString
	MOV EAX, EBX
	call WriteInt
	call crlf

	mov EDX, OFFSET adios
	call WriteString
	EXIT
main ENDP

END main