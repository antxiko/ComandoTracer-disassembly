; ==========================================================================
; COMANDO TRACER - MSX (Dinamic) - lleva dos ficheros debajo de la BIOS y del BASIC
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ce20


; ======================================================================
; CODIGO 0xce20..0xce81  (97 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LLEVA DOS FICHEROS DEBAJO DE LA BIOS Y DEL BASIC =====
; Va al final del segundo BIN. El cargador lo llama dos veces. La primera, con el segundo fichero recien cargado: lleva 0x8E20-0xCE1F a la RAM de la
; pagina 1 (0x4000). La segunda, con el tercero en 0xA5AE: antes copia los primeros 6.030 bytes de la BIOS a 0x8E20, justo delante, y lo lleva todo a
; la RAM de la pagina 0. Asi el juego puede llamar a la BIOS y tener RAM a la vez. Hacen falta 64 KB.
; ----------------------------------------------------------------------
traslada:
	di			;ce20
	ld a,(0ce81h)		;ce21   ; 0x40 la primera vez
	and a			;ce24
	jp nz,traslada_2		;ce25   ; la primera vez no hace falta la BIOS
	ld hl,00000h		;ce28   ; desde el principio de la BIOS
	ld de,08e20h		;ce2b   ; justo delante de los sprites
	ld bc,0178eh		;ce2e   ; 6.030 bytes
	ldir		;ce31
traslada_2:
	ld b,000h		;ce33   ; pagina 0
	call que_ranura_hay		;ce35
	ld (0f931h),a		;ce38   ; guarda la ranura de la BIOS
	ld b,001h		;ce3b   ; pagina 1
	call que_ranura_hay		;ce3d
	ld (0f933h),a		;ce40   ; guarda la ranura del BASIC
	xor a			;ce43   ; la RAM de la pagina 0
	ld (0cf24h),a		;ce44   ; guarda la pagina que se cambia
	call busca_ram		;ce47
	ld a,(0f934h)		;ce4a   ; la ranura que se prueba, donde la mira BASIC
	ld (0f932h),a		;ce4d   ; guarda la RAM de la pagina 0
	ld a,040h		;ce50   ; la RAM de la pagina 1
	ld (0cf24h),a		;ce52   ; guarda la pagina que se cambia
	call busca_ram		;ce55
	call mueve		;ce58   ; con las dos puestas, copia
	ld a,(0f931h)		;ce5b   ; la ranura de la BIOS
	ld hl,00000h		;ce5e   ; y vuelve a poner la BIOS
	call pon_la_ranura		;ce61
	ld hl,04000h		;ce64   ; y el BASIC
	ld a,(0f933h)		;ce67   ; la ranura del BASIC
	call pon_la_ranura		;ce6a
	ei			;ce6d
	ret			;ce6e
mueve:		; 16 KB desde 0x8E20
	ld hl,08e20h		;ce6f   ; el segundo fichero, o la BIOS y el tercero
	ld bc,04000h		;ce72   ; 16.384
	ld a,(0ce81h)		;ce75   ; la primera pagina de destino: 0x40 en la primera llamada, 0 en la segunda
	ld d,a			;ce78
	ld e,c			;ce79   ; E, 0
	ldir		;ce7a
	xor a			;ce7c   ; la proxima vez, a la pagina 0
	ld (0ce81h),a		;ce7d   ; guarda la primera pagina de destino: 0x40 en la primera llamada, 0 en la segunda
	ret			;ce80

; ----------------------------------------------------------------------
; DATOS destino: La pagina de destino: 0x40 y despues 0
;   0xce81..0xce82  (1 bytes)
DATA_destino:
	defb 040h	; ce81

; ======================================================================
; CODIGO 0xce82..0xcf24  (162 bytes)
; ======================================================================


que_ranura_hay:		; B, la pagina: devuelve la ranura que tiene puesta
	in a,(0a8h)		;ce82   ; las ranuras puestas
	inc b			;ce84
	push bc			;ce85
que_ranura_hay_1:
	dec b			;ce86
	jr z,que_ranura_hay_3		;ce87   ; baja sus dos bits
que_ranura_hay_2:
	rrca			;ce89
	rrca			;ce8a
	jr que_ranura_hay_1		;ce8b
que_ranura_hay_3:
	and 003h		;ce8d   ; la primaria
	ld e,a			;ce8f
	ld d,000h		;ce90
	ld hl,0fcc1h		;ce92   ; si cada ranura primaria esta ampliada
	add hl,de			;ce95
	ld e,a			;ce96
	ld a,(hl)			;ce97   ; si esta ampliada, el bit 7
	and 080h		;ce98
	or e			;ce9a
	ld e,a			;ce9b
	inc hl			;ce9c   ; cuatro mas alla, su registro secundario
	inc hl			;ce9d
	inc hl			;ce9e
	inc hl			;ce9f
	ld a,(hl)			;cea0
	pop bc			;cea1
que_ranura_hay_3_1:
	dec b			;cea2
	jr z,que_ranura_hay_5		;cea3
que_ranura_hay_4:
	rrca			;cea5
	rrca			;cea6
	jr que_ranura_hay_3_1		;cea7
que_ranura_hay_5:
	rlca			;cea9   ; la secundaria, a los bits 2 y 3
	rlca			;ceaa
	and 00ch		;ceab
	or e			;cead
	ret			;ceae
busca_ram:		; De la ranura 3 a la 0, y en las ampliadas, cada una de las cuatro
	ld a,003h		;ceaf   ; la ultima
busca_ram_2:
	ld (0cf25h),a		;ceb1   ; guarda la ranura primaria que se prueba
	ld e,a			;ceb4
	ld d,000h		;ceb5
	ld hl,0fcc1h		;ceb7   ; si cada ranura primaria esta ampliada
	add hl,de			;ceba
	bit 7,(hl)		;cebb   ; ampliada
	jr nz,busca_ram_en_la_ampliada		;cebd
	ld a,(0cf24h)		;cebf   ; la pagina que se cambia
	ld h,a			;cec2
	ld l,000h		;cec3
	ld a,(0cf25h)		;cec5   ; la ranura primaria que se prueba
	ld (0f934h),a		;cec8   ; guarda la ranura que se prueba, donde la mira BASIC
	call pon_la_ranura		;cecb   ; la pone y prueba
	call hay_ram		;cece
	ret z			;ced1   ; si es RAM, ya esta
busca_ram_3:
	ld a,(0cf25h)		;ced2   ; la ranura primaria que se prueba
	sub 001h		;ced5   ; la anterior
	jr nc,busca_ram_2		;ced7
	ld (0f934h),a		;ced9   ; guarda la ranura que se prueba, donde la mira BASIC
	ret			;cedc
busca_ram_en_la_ampliada:
	xor a			;cedd
busca_ram_en_la_ampliada_2:
	ld (0cf26h),a		;cede   ; guarda la ranura secundaria que se prueba
	rlca			;cee1   ; la secundaria, a los bits 2 y 3
	rlca			;cee2
	and 00ch		;cee3
	set 7,a		;cee5   ; y el bit 7: ampliada
	ld e,a			;cee7
	ld a,(0cf25h)		;cee8   ; la ranura primaria que se prueba
	or e			;ceeb
	ld e,a			;ceec
	ld a,(0cf24h)		;ceed   ; la pagina que se cambia
	ld h,a			;cef0
	ld l,000h		;cef1
	ld a,e			;cef3
	ld (0f934h),a		;cef4   ; guarda la ranura que se prueba, donde la mira BASIC
	call pon_la_ranura		;cef7
	call hay_ram		;cefa
	ret z			;cefd   ; si es RAM, ya esta
	ld a,(0cf26h)		;cefe   ; la ranura secundaria que se prueba
	inc a			;cf01
	cp 004h		;cf02   ; cuatro
	jr c,busca_ram_en_la_ampliada_2		;cf04
	jr busca_ram_3		;cf06
hay_ram:		; Copia dieciseis bytes de esta busqueda y mira si se han quedado
	ld a,(0cf24h)		;cf08   ; la pagina que se cambia
	ld d,a			;cf0b
	ld e,000h		;cf0c
	ld hl,busca_ram		;cf0e
	ld bc,00010h		;cf11   ; dieciseis
	push hl			;cf14
	push de			;cf15
	ldir		;cf16   ; los copia
	pop de			;cf18
	pop hl			;cf19
	ld b,010h		;cf1a
hay_ram_2:
	ld a,(de)			;cf1c   ; lo que se lee
	cp (hl)			;cf1d   ; lo que se ha escrito
	ret nz			;cf1e   ; no es RAM
	inc hl			;cf1f
	inc de			;cf20
	djnz hay_ram_2		;cf21
	ret			;cf23

; ----------------------------------------------------------------------
; DATOS variables: Pagina, ranura primaria y secundaria que se prueban
;   0xcf24..0xcf27  (3 bytes)
DATA_variables:
	defb 000h	; cf24
	defb 000h	; cf25
	defb 000h	; cf26

; ======================================================================
; CODIGO 0xcf27..0xcfa0  (121 bytes)
; ======================================================================


pon_la_ranura:
	call calcula_la_ranura		;cf27
	jp m,pon_la_ranura_ampliada		;cf2a   ; el bit 7: la ranura esta ampliada
	in a,(0a8h)		;cf2d   ; las ranuras puestas
	and c			;cf2f   ; quita las de esa pagina
	or b			;cf30   ; pone la nueva
	out (0a8h),a		;cf31
	ret			;cf33
pon_la_ranura_ampliada:
	push hl			;cf34
	call escribe_la_ampliada		;cf35
	ld c,a			;cf38
	ld b,000h		;cf39
	ld a,l			;cf3b
	and h			;cf3c
	or d			;cf3d
	ld hl,0fcc5h		;cf3e   ; la copia que guarda el sistema
	add hl,bc			;cf41
	ld (hl),a			;cf42
	pop hl			;cf43
	ld a,c			;cf44
	jr pon_la_ranura		;cf45
calcula_la_ranura:
	di			;cf47
	push af			;cf48
	ld a,h			;cf49   ; la direccion: su pagina, en los dos bits altos
	rlca			;cf4a
	rlca			;cf4b
	and 003h		;cf4c
	ld e,a			;cf4e
	ld a,0c0h		;cf4f   ; una mascara con esa pagina
calcula_la_ranura_2:
	rlca			;cf51
	rlca			;cf52
	dec e			;cf53
	jp p,calcula_la_ranura_2		;cf54
	ld e,a			;cf57
	cpl			;cf58   ; la mascara, al reves
	ld c,a			;cf59
	pop af			;cf5a
	push af			;cf5b
	and 003h		;cf5c   ; la ranura primaria
	inc a			;cf5e
	ld b,a			;cf5f
	ld a,0abh		;cf60   ; 0x55 por cada una: la ranura, repetida en las cuatro paginas
calcula_la_ranura_3:
	add a,055h		;cf62
	djnz calcula_la_ranura_3		;cf64
	ld d,a			;cf66
	and e			;cf67   ; se queda con los dos bits de la pagina
	ld b,a			;cf68
	pop af			;cf69
	and a			;cf6a
	ret			;cf6b
escribe_la_ampliada:
	push af			;cf6c
	ld a,d			;cf6d
	and 0c0h		;cf6e   ; los dos bits altos
	ld c,a			;cf70
	pop af			;cf71
	push af			;cf72
	ld d,a			;cf73
	in a,(0a8h)		;cf74   ; las que hay ahora
	ld b,a			;cf76
	and 03fh		;cf77
	or c			;cf79
	out (0a8h),a		;cf7a   ; pone esa ranura en la pagina 3
	ld a,d			;cf7c
	rrca			;cf7d   ; la secundaria
	rrca			;cf7e
	and 003h		;cf7f
	ld d,a			;cf81
	ld a,0abh		;cf82
escribe_la_ampliada_2:
	add a,055h		;cf84
	dec d			;cf86
	jp p,escribe_la_ampliada_2		;cf87
	and e			;cf8a   ; se queda con los dos bits de la pagina
	ld d,a			;cf8b
	ld a,e			;cf8c
	cpl			;cf8d   ; la mascara, al reves
	ld h,a			;cf8e
	ld a,(0ffffh)		;cf8f   ; el registro se lee cambiado
	cpl			;cf92
	ld l,a			;cf93
	and h			;cf94   ; quita la de esa pagina
	or d			;cf95   ; pone la nueva
	ld (0ffffh),a		;cf96
	ld a,b			;cf99
	out (0a8h),a		;cf9a   ; y devuelve la pagina 3
	pop af			;cf9c
	and 003h		;cf9d
	ret			;cf9f

; ----------------------------------------------------------------------
; DATOS resto: Un ret de mas, detras del final
;   0xcfa0..0xcfa1  (1 bytes)
DATA_resto:
	defb 0c9h	; cfa0
