TITLE *MASM Template (Ejercicio.asm)*

; Descripcion:
;   Mi programa asm.

; Libreria de Funciones de Irvine
INCLUDE Irvine32.inc
INCLUDE ejerBHmcrs.asm

; SÍMBOLOS
micr = 0Dh
milf = 0Ah
minul = 00h

.DATA
    ; Directivas de almacenamineto y tipos de datos
n	sDWORD ? ;OJO aqui es diferente al primero porque si acepto "0"
; Textos para despliegue
txtn	BYTE micr, milf, "Teclee el dato N: ", minul
txtst	BYTE "Siguiente termino: ", minul
error BYTE "!):No definido", minul
uno BYTE "(", minul
dos BYTE  "!):", minul
suma BYTE micr, milf, "(", minul
adios BYTE micr, milf, "ADIOS.", micr, milf, minul
   
    

.CODE
; Procedimiento principal; inicia main()
main PROC

	mov edx,0
	ALE:
		mov EDX, OFFSET txtn
		call WriteString
		call ReadInt        ; Dato en EAX, OJO ReadInt si acepta cn signo, ReadDec no tiene signo
		call Crlf
		mov n,eax
		.IF n<0;aqui puedo usar algo que use Z
			myWriteStr uno
			call WriteInt
			myWriteStr error
			
			jmp ALE
		.ELSE ;
			mov ecx, 1
			mov eax,1 ;aprovecho que imul usa eax
			.WHILE ecx<=n 
				imul ecx
				inc ecx
			.ENDW
		.ENDIF
	 
	myWriteStr suma
	push eax
	dec ecx
	mov eax,ecx
	call WriteDec;puedo uar sin problema porque espero valor positivo
	pop eax
	myWriteStr dos
	call WRiteInt
	myWriteStr adios
	
    EXIT

main ENDP
; Termina el procedimiento principal

; Pueden agregarse más procedimientos

; Termina el area de Ensamble
END main