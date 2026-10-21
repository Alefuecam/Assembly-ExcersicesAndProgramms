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
; Textos para despliegue
txtn	BYTE micr, milf, "Teclee caracter: ", minul
suma BYTE "Caracter:", minul
adios BYTE micr, milf, "ADIOS.", micr, milf, minul
   
    

.CODE
; Procedimiento principal; inicia main()
main PROC
	; para simular un switch se puede usar un IFELSE, PERO una caracteristica del switch es que no se evaluan todos los casos
	;en este caso podemos hacer que evalue hasta encontrar el caso, no es excatamente lo mismo
	mov edx,0
	
		mov EDX, OFFSET txtn
		call WriteString
		call ReadChar        ; Dato en AL
		call WriteChar
		call Crlf
		myWriteStr suma
		.IF AL=='D';
			
			 dec AL
			 call WriteChar
			 
			jmp ALE
		.ELSEIF AL=='G' ;hasta aqui funciona
			inc AL
			call WriteChar
			 jmp ALE
		.ELSE
			call WriteChar
		.ENDIF
	 
	ALE:
		myWriteStr adios
	
    EXIT

main ENDP
; Termina el procedimiento principal

; Pueden agregarse más procedimientos

; Termina el area de Ensamble
END main