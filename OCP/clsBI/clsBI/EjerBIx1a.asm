TITLE EjerBIa, primer ejercicio
; Uso de macro condicionales selectivas y repetitivas.

; Irvine Library procedures and functions
INCLUDE Irvine32.inc
INCLUDE ejerBHmcrs.asm


; SÍMBOLOS
micr = 0Dh
milf = 0Ah
minul = 00h

.DATA
n	DWORD ?
var sdword ?
;i sdword 1
; Textos para despliegue
txtn	BYTE micr, milf, "Teclee el dato N: ", minul
txtst	BYTE "Siguiente termino [", minul
error BYTE micr, milf, "ERROR. TRY AGAIN, out of range N: ", minul
menos BYTE "]: ", minul
suma BYTE micr, milf, "suma total: ", minul
adios BYTE micr, milf, "ADIOS.", micr, milf, minul

.CODE
main PROC
	mov ebx,0
	;mov edx,0
	;mov ecx,0
	ALE:
		myWriteStr txtn
		call ReadInt       ; Dato en EAX, sin signo
		call Crlf
		mov n,eax
		.IF SDWORD PTR eax<1
			myWriteStr error
			call WriteInt
			jmp ALE
		.ELSE ;
			mov ecx, 1
			mov eax,0
			.WHILE ecx<=n 
				add eax,ecx
				myWriteStr txtst
				mov var, eax
				mov eax,ecx
				call WriteInt
				myWriteStr menos
				mov eax,var
				inc ecx	
				TEST ecx,00000001b ; para ver si par o impar, and no destructivo
				jz oddValue ;si es par no niego
					call WriteInt 
					call crlf
					jmp aux
				oddValue: ;es impar por lo tanto lo niego
					neg eax
					call WriteInt
					call crlf
				aux:
					add ebx,eax
					mov eax,var	
			.ENDW
		.ENDIF
	myWriteStr suma
	mov eax,ebx
	call WriteInt
	call crlf
				
	myWriteStr adios
	
	EXIT
main ENDP

END main