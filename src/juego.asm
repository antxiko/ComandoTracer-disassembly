; ==========================================================================
; COMANDO TRACER - MSX (Dinamic) - el programa
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09901


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
ld8ceh:	equ 0x0d8ce
ld900h:	equ 0x0d900

; ======================================================================
; CODIGO 0x9901..0x9af7  (502 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PRINCIPIO =====
; Lo carga el quinto BLOAD y lo arranca 240 DEFUSR=&H9901:A=USR(0). Debajo, en la RAM de la pagina 0, hay una copia de los primeros 6.030 bytes
; de la BIOS y los sprites (sprites.asm); en la de la pagina 1, los fondos, las letras y la musica (datos.asm). El escenario se arma en un bufer de
; 32 bytes por linea (0x7400-0x7FFF) y se vuelca entero en cada vuelta. Las letras y los rotulos guardan el color como atributos del Spectrum.
; ----------------------------------------------------------------------
empieza:		; La direccion de arranque de la cabecera
	di			;9901   ; nada de interrupciones hasta que la tabla este puesta
	ld de,0d18eh		;9902   ; la interrupcion de los menus
	call pon_la_interrupcion		;9905
	call ram_en_las_paginas_0_y_1		;9908   ; RAM en las paginas 0 y 1
	ld hl,09cf3h		;990b   ; los dieciseis bytes que las busquedas de RAM (0xCF08 y 0xD5B1) han machacado
	ld de,04000h		;990e   ; el principio de la franja del suelo de Zorax
	ld bc,00010h		;9911   ; no son del todo los de antes: el de 0x4008 era 0xAE y queda 0xB0
	ldir		;9914   ; los copia
	ld hl,09cb3h		;9916   ; el punto de mira y la marca de la cabina
	ld de,03800h		;9919   ; los dos primeros sprites del VDP
	ld bc,00040h		;991c   ; dos sprites de 16x16
	call 0005ch		;991f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	call prepara_las_direcciones		;9922   ; prepara la lista de direcciones de los volcados
	call titulos		;9925   ; los titulos
	ld (09af7h),sp		;9928   ; guarda la pila del principio, para volver al menu desde cualquier sitio
vuelve_al_menu:		; Tambien al acabar la partida y al pulsar REINICIO
	xor a			;992c   ; los tres planetas enteros
	ld (0c367h),a		;992d   ; guarda 0xFF: Zorax destruido
	ld (0c368h),a		;9930   ; los tres planetas, enteros
	ld (0c369h),a		;9933   ; guarda 0xFF: Grisum destruido
	ld (0cd01h),a		;9936   ; guarda 0xFF: las tres ranuras de la cabina estan completas
	call menu		;9939   ; el menu: vuelve al pulsar 0
	call borra_la_pantalla		;993c
	call pinta_la_pantalla		;993f   ; el marco de la pantalla de juego
elige_planeta:		; Una partida nueva, o el siguiente planeta
	xor a			;9942
	ld (0a806h),a		;9943   ; guarda vueltas que le quedan a la explosion del tanque; 0, vivo
	ld (0b312h),a		;9946   ; guarda 0: el reloj no corre
	ld (0b225h),a		;9949   ; guarda 0xFF: invulnerable
	ld (0b224h),a		;994c   ; guarda 0xFF: disparo continuo
	ld (0a980h),a		;994f   ; guarda el tipo del segundo enemigo, el unico sitio donde salen los objetos
	dec a			;9952   ; 0xFF
	ld (0ccfeh),a		;9953   ; guarda el parpadeo de la plataforma en el radar; 0xFF, aun no se puede despegar
	ld hl,00000h		;9956
	ld (0b222h),hl		;9959   ; guarda vueltas que le quedan a la ayuda
	ld (0b313h),hl		;995c   ; el reloj, sin congelar
	call los_planetas		;995f   ; la pantalla de los tres planetas: carga el que se elige
	call reparte_las_estrellas		;9962   ; las estrellas
	call pon_las_fichas		;9965   ; las fichas de todo lo que hay en el planeta
	call prepara_los_cascotes		;9968   ; los cascotes
	call gira_la_llanura		;996b   ; la llanura, un punto a la derecha
	call primer_cuadro		;996e   ; el primer cuadro
bucle:		; Una vuelta del juego
	call lee_los_mandos		;9971   ; lee las teclas o la palanca
	ld a,(0a806h)		;9974   ; explotando no se manda
	and a			;9977   ; vivo: que mande el jugador
	jp z,bucle_1		;9978   ; sigue
	ld a,0ffh		;997b   ; 0xFF: las cinco sueltas
	ld (0d53bh),a		;997d   ; ninguna tecla
	ld (0d53ch),a		;9980   ; guarda las teclas de la vuelta anterior
bucle_1:
	call corre_la_llanura		;9983   ; el suelo corre
	ld a,(0a831h)		;9986   ; la velocidad del tanque partida por dos
	sra a		;9989   ; parado, espera para no ir mas deprisa
	jp z,espera_parado		;998b   ; quieto: no hay nada que mover
	push af			;998e
	call p,fondo_a_la_izquierda		;998f   ; hacia la izquierda
	pop af			;9992
	call m,fondo_a_la_derecha		;9993   ; hacia la derecha
	jp pinta_la_vuelta		;9996
espera_parado:		; Parado no se mueve el fondo: gasta el mismo tiempo
	ld bc,003e8h		;9999
espera_parado_1:
	dec bc			;999c   ; mil vueltas de nada
	ld a,b			;999d
	or c			;999e
	jp nz,espera_parado_1		;999f   ; otra
pinta_la_vuelta:
	call marcador		;99a2   ; el marcador
	call pinta_el_fondo		;99a5   ; el fondo lejano
	call pinta_la_llanura		;99a8   ; la llanura
	call pinta_las_estrellas		;99ab   ; las estrellas
	call pinta_todo		;99ae   ; todo lo que se mueve
	ld a,(0ba98h)		;99b1   ; por que punto va la franja del suelo
	ld b,a			;99b4   ; donde va el suelo
	ld a,(0a831h)		;99b5   ; la velocidad del tanque partida por dos
	sra a		;99b8
	add a,b			;99ba   ; lo mismo que avanza el tanque
	and 01fh		;99bb   ; el sitio nuevo
	ld (0ba98h),a		;99bd   ; guarda por que punto va la franja del suelo
	call pinta_el_suelo		;99c0   ; la franja del suelo
	call balas_contra_el_tanque		;99c3   ; balas contra el tanque
	call enemigos_contra_el_tanque		;99c6   ; enemigos contra el tanque
	call disparos_contra_los_enemigos		;99c9   ; disparos contra los enemigos
	call mueve_todo		;99cc   ; mueve todas las fichas
	call mueve_los_cascotes		;99cf   ; los cascotes
	call disparan_los_enemigos		;99d2   ; los enemigos disparan
	call sitio_en_la_pantalla		;99d5   ; donde cae cada ficha en la pantalla
	call dibujo_de_cada_una		;99d8   ; que dibujo lleva cada una
	call dibujo_de_los_cascotes		;99db
	call dispara_el_tanque		;99de   ; el tanque dispara
	call cuenta_la_explosion		;99e1   ; el tanque explotando
	halt			;99e4   ; una interrupcion por vuelta, como poco
	ld bc,0020dh		;99e5   ; y otra espera, siempre igual
pinta_la_vuelta_1:
	dec bc			;99e8   ; 525 vueltas
	ld a,b			;99e9
	or c			;99ea
	jp nz,pinta_la_vuelta_1		;99eb   ; otra
	call vuelca_los_colores		;99ee   ; los colores del fondo
	call vuelca_los_dibujos		;99f1   ; los dibujos
	call pausa		;99f4   ; la pausa
	ld a,(0bd84h)		;99f7   ; la tecla de reinicio
	call tecla_pulsada		;99fa
	jp nz,bucle		;99fd   ; no se ha pulsado
	call guarda_el_marco		;9a00   ; REINICIO: guarda el marco y al menu
	jp vuelve_al_menu		;9a03
cuenta_la_explosion:		; Mientras el tanque explota; al acabar, si no quedan vidas, GAME OVER
	ld a,(0a806h)		;9a06   ; vueltas que le quedan a la explosion del tanque; 0, vivo
	and a			;9a09   ; esta vivo
	ret z			;9a0a
	dec a			;9a0b   ; una vuelta menos
	ld (0a806h),a		;9a0c   ; guarda vueltas que le quedan a la explosion del tanque; 0, vivo
	cp 00ch		;9a0f   ; ya casi ha acabado
	ret nz			;9a11   ; aun no
	ld a,(0b3f2h)		;9a12   ; las vidas que quedan
	and a			;9a15   ; quedan vidas
	ret p			;9a16   ; le quedan: el juego sigue
	pop hl			;9a17   ; no vuelve al bucle
	jp fin_de_la_partida		;9a18
primer_cuadro:		; Pinta el escenario entero sin que se vea y despues lo ensena
	halt			;9a1b
	ld hl,058a0h		;9a1c   ; esconde el centro: el nombre 0, vacio, de la fila 5 a la 19
	ld bc,001e0h		;9a1f   ; 480 casillas
	xor a			;9a22   ; el nombre 0
	call rellena_vram		;9a23
repinta_todo:		; Tambien al salir de una cabina
	call pinta_la_llanura		;9a26
	call colores_de_la_llanura		;9a29   ; los colores de la llanura
	call colores_del_suelo		;9a2c   ; los colores de la franja del suelo
	call colores_del_cielo		;9a2f   ; los colores del cielo
	call pinta_el_suelo		;9a32
	call pinta_el_fondo		;9a35
	call vuelca_los_dibujos		;9a38
	call vuelca_los_colores		;9a3b
	halt			;9a3e
	jp pon_los_nombres		;9a3f   ; los nombres, y sale
pausa:
	ld a,(0bd85h)		;9a42   ; la tecla de pausa
	call tecla_pulsada		;9a45
	ret nz			;9a48   ; no se ha pulsado: sigue
	ld hl,0b0c0h		;9a49   ; mientras dura, la otra interrupcion
	ld (09798h),hl		;9a4c   ; guarda la rutina de la interrupcion
	ld a,(0b312h)		;9a4f   ; 0: el reloj no corre
	push af			;9a52
	xor a			;9a53   ; para el reloj
	ld (0b312h),a		;9a54   ; guarda 0: el reloj no corre
	call espera_a_los_efectos		;9a57   ; espera a que acaben los efectos
pausa_suelta:		; A que suelte la tecla
	ld a,(0bd85h)		;9a5a   ; la tecla de pausa
	call tecla_pulsada		;9a5d
	jp z,pausa_suelta		;9a60   ; sigue pulsada
pausa_pulsa:		; A que la vuelva a pulsar
	ld a,(0bd85h)		;9a63   ; la tecla de pausa
	call tecla_pulsada		;9a66
	jp nz,pausa_pulsa		;9a69   ; sigue suelta
pausa_suelta_2:		; Y a que la suelte
	ld a,(0bd85h)		;9a6c   ; la tecla de pausa
	call tecla_pulsada		;9a6f
	jp z,pausa_suelta_2		;9a72   ; sigue pulsada
	pop af			;9a75   ; el reloj, como estaba
	ld (0b312h),a		;9a76   ; guarda 0: el reloj no corre
	ld hl,0d18eh		;9a79
	ld (09798h),hl		;9a7c   ; guarda la rutina de la interrupcion
	halt			;9a7f
	ret			;9a80
fondo_a_la_izquierda:		; El tanque va a la izquierda: el fondo se corre un punto a la derecha
	call corre_el_fondo_a_la_derecha		;9a81   ; un punto a la derecha
	ld hl,(0ba94h)		;9a84   ; por que punto va el fondo lejano
	dec hl			;9a87   ; una columna de puntos menos
	ld a,h			;9a88   ; 256 columnas de ocho puntos
	and 007h		;9a89
	ld h,a			;9a8b
	ld (0ba94h),hl		;9a8c   ; guarda por que punto va el fondo lejano
	ld a,l			;9a8f   ; el punto dentro de la columna
	and 007h		;9a90   ; el punto dentro de la columna
	jp z,columna_izquierda		;9a92   ; en el limite de una columna, tambien los colores
	dec a			;9a95   ; esta en el primero
	ret nz			;9a96   ; no toca dibujar
	ld e,003h		;9a97   ; en el siguiente punto, dibuja la columna que va a entrar
	call pinta_una_columna		;9a99
	ret			;9a9c
columna_izquierda:
	ld a,073h		;9a9d   ; la rutina de la columna escribira en 0x73xx: fuera del bufer
	ld (0b7dch),a		;9a9f   ; escribe dentro de la instruccion de 0xB7DB
	ld e,004h		;9aa2   ; la columna 4, solo para saber sus colores
	call pinta_una_columna		;9aa4   ; calcula los colores de la columna 4
	ld a,08ah		;9aa7   ; el numero de siempre
	ld (0b7dch),a		;9aa9   ; la deja como estaba
	ld e,003h		;9aac   ; la columna 3
	call guarda_los_colores		;9aae   ; guarda los colores
	jp corre_los_colores_a_la_derecha		;9ab1   ; y corre los demas
fondo_a_la_derecha:		; El tanque va a la derecha: el fondo se corre un punto a la izquierda
	call corre_el_fondo_a_la_izquierda		;9ab4   ; un punto a la izquierda
	ld hl,(0ba94h)		;9ab7   ; por que punto va el fondo lejano
	inc hl			;9aba   ; una columna de puntos mas
	ld a,h			;9abb
	and 007h		;9abc
	ld h,a			;9abe
	ld (0ba94h),hl		;9abf   ; guarda por que punto va el fondo lejano
	ld a,l			;9ac2   ; el punto dentro de la columna
	and 007h		;9ac3   ; el punto dentro de la columna
	cp 001h		;9ac5   ; solo al empezar una columna
	ret nz			;9ac7   ; a media columna
	ld e,01eh		;9ac8   ; la columna que entra por la derecha
	call pinta_una_columna		;9aca
	ld e,01eh		;9acd   ; la columna 30
	call guarda_los_colores		;9acf   ; sus colores
	jp corre_los_colores_a_la_izquierda		;9ad2   ; corre los demas
corre_la_llanura:		; Las 40 lineas de la llanura son un byte cada una, repetido: basta con girarlo
	ld a,(0a831h)		;9ad5   ; la velocidad del tanque partida por dos
	sra a		;9ad8   ; parado: la llanura no se mueve
	ret z			;9ada   ; parado: se queda como esta
	ld b,028h		;9adb   ; cuarenta lineas
	ld hl,09af9h		;9add   ; las 40 lineas de la llanura
	jp p,llanura_a_la_derecha		;9ae0   ; negativo, a un lado; positivo, al otro
llanura_a_la_izquierda:
	rlc (hl)		;9ae3   ; un punto a la izquierda, y lo que sale entra por el otro lado
	inc hl			;9ae5   ; la linea siguiente
	djnz llanura_a_la_izquierda		;9ae6
	ret			;9ae8
llanura_a_la_derecha:
	rrc (hl)		;9ae9   ; un punto a la derecha
	inc hl			;9aeb
	djnz llanura_a_la_derecha		;9aec
	ret			;9aee
gira_la_llanura:
	ld hl,09af9h		;9aef   ; las 40 lineas de la llanura
	ld b,028h		;9af2
	jp llanura_a_la_derecha		;9af4

; ----------------------------------------------------------------------
; DATOS pila_guardada: La pila del principio
;   0x9af7..0x9af9  (2 bytes)
DATA_pila_guardada:
	defw 00000h	; 9af7

; ----------------------------------------------------------------------
; DATOS escenario: Del planeta en el que se esta: 40 lineas de llanura, 24
;   colores del cielo, tres bytes que nadie lee, cinco colores de la llanura,
;   dos que nadie lee y 16 colores del suelo
;   0x9af9..0x9b53  (90 bytes)
DATA_escenario:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9af9  ........................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b21  ........................
	defb 000h,000h,000h	; 9b39
	defb 000h,000h,000h,000h,000h	; 9b3c
	defb 000h,000h	; 9b41
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9b43  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9b4b  ........

; ----------------------------------------------------------------------
; DATOS escenario_zorax: Lo mismo, de Zorax
;   0x9b53..0x9bad  (90 bytes)
DATA_escenario_zorax:
	defb 04ch,042h,0a8h,004h,021h,000h,048h,001h,040h,004h,000h,020h,001h,008h,000h,042h,000h,040h,002h,010h,080h,002h,000h,000h,000h,0feh,055h,000h,000h,055h,000h,055h,000h,055h,000h,055h,000h,055h,000h,000h	; 9b53  LB..!.H.@.. ...B.@........U..U.U.U.U.U..
	defb 00fh,00fh,007h,007h,005h,007h,005h,005h,00dh,005h,00dh,00dh,008h,00dh,008h,008h,006h,008h,006h,000h,006h,000h,000h,006h	; 9b7b  ........................
	defb 07dh,06bh,043h	; 9b93
	defb 006h,006h,006h,047h,007h	; 9b96
	defb 047h,003h	; 9b9b
	defb 050h,070h,0f0h,0f0h,070h,050h,040h,040h	; 9b9d  Pp..pP@@
	defb 060h,060h,060h,080h,080h,0d0h,0d0h,090h	; 9ba5  ```.....

; ----------------------------------------------------------------------
; DATOS escenario_alfard: Lo mismo, de Alfard
;   0x9bad..0x9c07  (90 bytes)
DATA_escenario_alfard:
	defb 081h,042h,024h,018h,018h,024h,042h,081h,081h,042h,024h,018h,018h,024h,042h,081h,081h,042h,024h,018h,018h,024h,042h,081h,081h,002h,080h,0aah,080h,080h,0aah,094h,0beh,0beh,0beh,094h,0aah,080h,000h,000h	; 9bad  .B$..$B..B$..$B..B$..$B.................
	defb 00fh,00fh,00fh,007h,00fh,007h,007h,005h,007h,005h,005h,007h,005h,005h,005h,005h,004h,005h,004h,000h,004h,000h,000h,004h	; 9bd5  ........................
	defb 07dh,069h,041h	; 9bed
	defb 007h,047h,047h,006h,046h	; 9bf0
	defb 044h,045h	; 9bf5
	defb 030h,030h,020h,020h,0c0h,0c0h,0c0h,0c0h	; 9bf7  00  ....
	defb 040h,040h,040h,050h,050h,070h,070h,0f0h	; 9bff  @@@PPpp.

; ----------------------------------------------------------------------
; DATOS escenario_grisum: Lo mismo, de Grisum
;   0x9c07..0x9c61  (90 bytes)
DATA_escenario_grisum:
	defb 0f8h,0f1h,0e3h,0c7h,08fh,01fh,03eh,07ch,0f8h,0f1h,0e3h,0c7h,08fh,01fh,03eh,07ch,000h,000h,0aah,000h,0aah,0ffh,0aah,000h,0f8h,0f1h,022h,044h,088h,011h,03eh,07ch,0f8h,0f1h,0e3h,0c7h,08fh,015h,02ah,000h	; 9c07  ......>|......>|.........."D..>|......*.
	defb 00fh,00fh,00fh,00bh,00fh,00bh,00bh,00ah,009h,00ah,009h,009h,008h,009h,008h,008h,006h,008h,006h,000h,006h,000h,000h,006h	; 9c2f  ........................
	defb 07eh,072h,042h	; 9c47
	defb 045h,045h,047h,007h,047h	; 9c4a
	defb 005h,044h	; 9c4f
	defb 040h,050h,070h,0f0h,0f0h,070h,050h,040h	; 9c51  @Pp..pP@
	defb 0c0h,0c0h,0c0h,020h,020h,030h,030h,0b0h	; 9c59  ...  00.

; ----------------------------------------------------------------------
; DATOS resto_escenario: Ocho colores mas, que nadie lee
;   0x9c61..0x9c69  (8 bytes)
DATA_resto_escenario:
	defb 050h,070h,0f0h,0f0h,070h,050h,040h,040h	; 9c61  Pp..pP@@

; ----------------------------------------------------------------------
; DATOS escenario_cabina: La llanura y los colores del suelo de las cabinas
;   0x9c69..0x9cb1  (72 bytes)
DATA_escenario_cabina:
	defb 000h,055h,000h,0ffh,055h,0aah,000h,0ffh,0aah,055h,000h,000h,0ffh,0aah,055h,000h,000h,000h,0ffh,055h,0aah,055h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c69  .U..U....U....U....U.U..................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c91  ........................
	defb 000h,000h,000h	; 9ca9
	defb 002h,006h,007h,007h,007h	; 9cac

; ----------------------------------------------------------------------
; DATOS resto_cabina: Dos ceros
;   0x9cb1..0x9cb3  (2 bytes)
DATA_resto_cabina:
	defb 000h,000h	; 9cb1

; ----------------------------------------------------------------------
; DATOS sprites_vdp: Los dos unicos sprites del VDP, de 16x16: el punto de
;   mira y el cilindro puesto
;   0x9cb3..0x9cf3  (64 bytes)
DATA_sprites_vdp:
	defb 000h,001h,002h,005h,005h,00bh,01ah,029h	; 9cb3  .......)
	defb 07bh,06bh,06fh,00ch,005h,004h,004h,000h	; 9cbb  {ko.....
	defb 000h,080h,040h,0a0h,020h,010h,018h,094h	; 9cc3  ..@. ...
	defb 0deh,0d6h,0f6h,030h,0a0h,020h,020h,000h	; 9ccb  ...0.  .
	defb 000h,000h,000h,037h,04fh,06fh,0efh,0a0h	; 9cd3  ...7Oo..
	defb 0ffh,0afh,055h,040h,03fh,000h,000h,000h	; 9cdb  ..U@?...
	defb 000h,000h,000h,0b8h,064h,040h,04eh,04eh	; 9ce3  ....d@NN
	defb 0ceh,0ceh,040h,024h,0f8h,000h,000h,000h	; 9ceb  ..@$....

; ----------------------------------------------------------------------
; DATOS suelo_corregido: El principio del suelo de Zorax, que la busqueda de
;   RAM machaca: 0x990B lo repone
;   0x9cf3..0x9d03  (16 bytes)
DATA_suelo_corregido:
	defb 055h,055h,055h,054h	; 9cf3
	defb 0ffh,0f7h,0fdh,0f6h	; 9cf7
	defb 0b0h,0efh,0f9h,0fah	; 9cfb
	defb 097h,01fh,0feh,0e2h	; 9cff

; ======================================================================
; CODIGO 0x9d03..0xa7c0  (2749 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== TODO LO QUE HAY EN EL PLANETA =====
; Cada cosa es una ficha de 16 bytes: X (0-8191, el planeta da la vuelta), Y, velocidad, tipo, X en la pantalla, dibujo y contadores.
; 0xA8EA la llama; 0xA8FA tres disparos; 0xA92A tres balas enemigas; 0xA95A el tanque; 0xA96A cinco enemigos; 0xA9BA cinco cascotes;
; 0x8000 treinta y dos cosas fijas, una cada 256 puntos: cabinas, la plataforma y piedras.
; ----------------------------------------------------------------------
pon_las_fichas:
	xor a			;9d03
	ld (0a804h),a		;9d04   ; guarda vueltas hasta poder disparar otra vez
	dec a			;9d07   ; ninguna tecla
	ld (0d53bh),a		;9d08   ; guarda las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	ld hl,0a8eah		;9d0b   ; las dieciocho fichas que se mueven
	ld bc,00120h		;9d0e
	xor a			;9d11   ; 288 bytes
	call rellena		;9d12
	ld hl,08000h		;9d15   ; las treinta y dos fijas
	ld bc,00200h		;9d18   ; 512 bytes
	xor a			;9d1b   ; y a cero
	call rellena		;9d1c
	ld hl,0cd12h		;9d1f   ; las claves de las cabinas
	ld b,00ah		;9d22   ; diez cabinas
pon_las_claves:		; Las tres ranuras de cada cabina: rojo, verde y blanco, siempre en ese orden
	ld (hl),002h		;9d24   ; rojo
	inc l			;9d26   ; verde
	ld (hl),004h		;9d27
	inc l			;9d29
	ld (hl),007h		;9d2a   ; blanco
	inc l			;9d2c
	djnz pon_las_claves		;9d2d
	ld hl,0a8f9h		;9d2f   ; el numero de cada ficha
	ld de,00010h		;9d32   ; 16 bytes por ficha
numera_las_moviles:
	ld (hl),a			;9d35   ; su numero
	add hl,de			;9d36
	inc a			;9d37   ; el siguiente
	cp 00dh		;9d38   ; del 1 al 12
	jp nz,numera_las_moviles		;9d3a   ; hasta el 12
	ld hl,0800fh		;9d3d   ; detras van las fijas
numera_las_fijas:
	ld (hl),a			;9d40   ; su numero
	add hl,de			;9d41
	inc a			;9d42   ; el siguiente
	cp 02dh		;9d43   ; del 13 al 44
	jp nz,numera_las_fijas		;9d45   ; hasta el 44
	ld ix,0a95ah		;9d48   ; la X del tanque en el planeta
	ld (ix+005h),0ffh		;9d4c   ; 0xFF: esta; 0: no
	ld hl,000e8h		;9d50   ; X 232: en la pantalla, siempre en la 108
	ld (ix+000h),l		;9d53   ; su X en el planeta, parte baja
	ld (ix+001h),h		;9d56   ; su X en el planeta, parte alta
	ld (ix+002h),080h		;9d59   ; en el suelo
	ld (ix+00bh),0ffh		;9d5d   ; en el suelo
	ld (ix+008h),0ffh		;9d61   ; su X en la pantalla; 0xFF, fuera
	ld a,001h		;9d65   ; tipo 1
	ld (0a8f0h),a		;9d67   ; guarda el tipo de la llama del escape
	ld ix,0a8fah		;9d6a   ; los tres disparos del tanque
	ld b,003h		;9d6e   ; tres disparos
	ld de,00010h		;9d70   ; 16 bytes por ficha
	ld hl,024ceh		;9d73   ; el dibujo del disparo
tipo_disparos:
	ld (ix+006h),002h		;9d76   ; tipo 2
	ld (ix+009h),l		;9d7a   ; su dibujo, parte baja
	ld (ix+00ah),h		;9d7d   ; su dibujo, parte alta
	add ix,de		;9d80   ; la ficha siguiente
	djnz tipo_disparos		;9d82
	ld b,003h		;9d84   ; tres balas
tipo_balas:
	ld (ix+006h),003h		;9d86   ; tipo 3
	add ix,de		;9d8a   ; la ficha siguiente
	djnz tipo_balas		;9d8c
	ld ix,0a96ah		;9d8e   ; los cinco enemigos
	ld b,005h		;9d92   ; cinco enemigos
	ld de,00010h		;9d94   ; 16 bytes por ficha
nacen_los_enemigos:
	exx			;9d97
	call nace_otro		;9d98   ; el primero de cada sitio, al azar
	ld (ix+008h),0ffh		;9d9b   ; su X en la pantalla; 0xFF, fuera
	exx			;9d9f
	add ix,de		;9da0   ; la ficha siguiente
	djnz nacen_los_enemigos		;9da2
	ld ix,08000h		;9da4   ; las cosas fijas
	ld de,00010h		;9da8   ; 16 bytes por ficha
	xor a			;9dab
reparte_las_fijas:		; Una cada 256 puntos: el byte alto de la X es el numero
	ld (ix+001h),a		;9dac   ; su X en el planeta, parte alta
	add ix,de		;9daf   ; la ficha siguiente
	inc a			;9db1   ; 256 puntos mas alla
	cp 020h		;9db2   ; hasta la vuelta entera
	jp nz,reparte_las_fijas		;9db4   ; hasta las 32
	ld ix,08000h		;9db7   ; la primera de las 32 cosas fijas
	ld a,(0c36ah)		;9dbb   ; la distancia entre cabinas y cuantas hay, segun el planeta
	dec a			;9dbe   ; los planetas van del 1 al 3
	sla a		;9dbf
	ld e,a			;9dc1
	ld d,000h		;9dc2
	ld hl,0a7c0h		;9dc4   ; dos bytes por planeta
	add hl,de			;9dc7   ; su pareja de datos
	ld e,(hl)			;9dc8   ; la distancia, en bytes
	inc hl			;9dc9
	ld b,(hl)			;9dca   ; cuantas
	xor a			;9dcb
pon_las_cabinas:
	ld (ix+002h),078h		;9dcc   ; en el suelo
	ld (ix+005h),0ffh		;9dd0   ; 0xFF: esta; 0: no
	ld (ix+006h),004h		;9dd4   ; una cabina
	ld (ix+008h),0ffh		;9dd8   ; su X en la pantalla; 0xFF, fuera
	ld (ix+00bh),a		;9ddc   ; su numero
	add ix,de		;9ddf   ; la ficha siguiente
	inc a			;9de1   ; el numero siguiente
	djnz pon_las_cabinas		;9de2
	push ix		;9de4
	pop hl			;9de6
	and a			;9de7   ; la ultima no es una cabina
	sbc hl,de		;9de8   ; una atras
	push hl			;9dea
	pop ix		;9deb
	ld (ix+006h),005h		;9ded   ; es la plataforma
	ld ix,08000h		;9df1   ; la primera de las 32 cosas fijas
	ld b,010h		;9df5   ; dieciseis huecos
	ld de,00020h		;9df7   ; uno si y otro no
pon_las_piedras:		; En los sitios pares que han quedado libres, una piedra a una altura al azar
	ld a,(ix+005h)		;9dfa   ; 0xFF: esta; 0: no
	inc a			;9dfd   ; hay una cabina
	jp z,pon_las_piedras_sigue		;9dfe   ; ocupado
	exx			;9e01   ; al azar
	call azar		;9e02
	ld a,l			;9e05
	and 006h		;9e06   ; cuatro alturas: 80, 96, 112 y 128
	add a,00ah		;9e08   ; de 10 a 16, de dos en dos, por ocho
	sla a		;9e0a
	sla a		;9e0c
	sla a		;9e0e
	ld (ix+002h),a		;9e10   ; su Y
	exx			;9e13
	ld (ix+005h),0ffh		;9e14   ; 0xFF: esta; 0: no
	ld (ix+006h),006h		;9e18   ; una piedra
	ld (ix+008h),0ffh		;9e1c   ; su X en la pantalla; 0xFF, fuera
pon_las_piedras_sigue:
	add ix,de		;9e20
	djnz pon_las_piedras		;9e22
	ret			;9e24
mueve_todo:
	ld ix,0a95ah		;9e25   ; primero el tanque
	call mueve_segun_el_tipo		;9e29
	ld ix,0a8eah		;9e2c   ; despues las trece moviles
	ld b,00dh		;9e30   ; las fichas 0 a 12; la 7, el tanque, se salta
	ld de,00010h		;9e32   ; 16 bytes por ficha
mueve_una:
	exx			;9e35
	call mueve_si_no_es_el_tanque		;9e36
	exx			;9e39
	add ix,de		;9e3a   ; la ficha siguiente
	djnz mueve_una		;9e3c
	ld a,(0a804h)		;9e3e   ; vueltas hasta poder disparar otra vez
	and a			;9e41   ; la espera ya ha acabado
	ret z			;9e42   ; un disparo cada dos vueltas
	dec a			;9e43
	ld (0a804h),a		;9e44   ; guarda vueltas hasta poder disparar otra vez
	ret			;9e47
mueve_si_no_es_el_tanque:
	ld a,(ix+00fh)		;9e48   ; el numero de su ficha
	cp 007h		;9e4b   ; el tanque es la ficha 7
	ret z			;9e4d   ; ya se ha movido
mueve_segun_el_tipo:
	ld a,(ix+006h)		;9e4e   ; su tipo
	sla a		;9e51   ; dos bytes por tipo
	ld l,a			;9e53
	ld h,000h		;9e54
	ld de,0a7c6h		;9e56   ; la rutina de cada tipo
	add hl,de			;9e59   ; la casilla de su tipo
	ld a,(hl)			;9e5a   ; la direccion de la rutina
	inc hl			;9e5b
	ld h,(hl)			;9e5c
	ld l,a			;9e5d
salta_a_hl:
	jp (hl)			;9e5e   ; y salta
tanque:		; Tipo 0. La tecla pulsada es un bit a 0
	ld a,(0d53bh)		;9e5f   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	ld c,a			;9e62   ; cinco bits: uno por mando
	rr c		;9e63
	call nc,tanque_a_la_derecha		;9e65   ; derecha
	rr c		;9e68
	call nc,tanque_a_la_izquierda		;9e6a   ; izquierda
	rr c		;9e6d
	call nc,tanque_abajo		;9e6f   ; abajo
	rr c		;9e72
	call nc,tanque_salta		;9e74   ; arriba
	call tanque_vertical		;9e77   ; el salto
	push ix		;9e7a
	call el_tanque_y_lo_fijo		;9e7c   ; las cabinas, las piedras y la plataforma
	pop ix		;9e7f
	call tanque_frena		;9e81   ; la inercia
	call tanque_dibujo		;9e84   ; su dibujo
	ld a,(ix+003h)		;9e87   ; lo que avanza en X
	sra a		;9e8a   ; la mitad
	ld (0a831h),a		;9e8c   ; guarda la velocidad del tanque partida por dos
	sra a		;9e8f   ; la cuarta parte: lo que avanza de verdad
	call resta_a_la_x		;9e91
	ld de,000ech		;9e94   ; la pantalla empieza 236 puntos antes
	and a			;9e97   ; desde el borde izquierdo
	sbc hl,de		;9e98
	ld a,h			;9e9a
	and 01fh		;9e9b   ; el planeta da la vuelta a los 8.192
	ld h,a			;9e9d
	ld (0a802h),hl		;9e9e   ; guarda la X del planeta que cae a la izquierda de la pantalla
	ret			;9ea1
tanque_a_la_derecha:		; El suelo corre a la izquierda: velocidad negativa
	ld a,(0d53bh)		;9ea2   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	and 003h		;9ea5   ; las dos a la vez: nada
	ret z			;9ea7   ; las dos apretadas: ni acelera ni frena
	ld (ix+00eh),000h		;9ea8   ; hacia donde mira: 0, a la derecha
	ld a,(ix+003h)		;9eac   ; lo que avanza en X
	and 0fch		;9eaf   ; multiplo de cuatro
	cp 0e0h		;9eb1   ; el tope: 32
	ret z			;9eb3   ; ya va a tope
	sub 004h		;9eb4   ; acelera de cuatro en cuatro
	ld (ix+003h),a		;9eb6   ; lo que avanza en X
	ret			;9eb9
tanque_a_la_izquierda:
	ld a,(0d53bh)		;9eba   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	and 003h		;9ebd   ; las dos a la vez: nada
	ret z			;9ebf   ; ninguna de las dos
	ld (ix+00eh),0ffh		;9ec0   ; hacia donde mira: 0, a la derecha
	ld a,(ix+003h)		;9ec4   ; lo que avanza en X
	and 0fch		;9ec7
	cp 020h		;9ec9   ; el tope: 32
	jp nc,tanque_a_la_izquierda_tope		;9ecb   ; si no iba ya mas deprisa
tanque_a_la_izquierda_acelera:
	add a,004h		;9ece   ; hacia el otro lado
	ld (ix+003h),a		;9ed0   ; lo que avanza en X
	ret			;9ed3
tanque_a_la_izquierda_tope:
	and a			;9ed4   ; negativa: venia hacia la derecha
	jp m,tanque_a_la_izquierda_acelera		;9ed5   ; aun va hacia la derecha: que frene
	ld (ix+003h),020h		;9ed8   ; lo que avanza en X
	ret			;9edc
tanque_salta:		; Solo desde el suelo o al ir a posarse
	ld a,(ix+00bh)		;9edd   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	and a			;9ee0   ; en el suelo
	jp m,tanque_salta_ya		;9ee1
	cp 02ch		;9ee4   ; 0x2C: acaba de caer
	ret nz			;9ee6   ; en el aire: no
tanque_salta_ya:
	ld (ix+00bh),000h		;9ee7   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	ret			;9eeb
tanque_abajo:		; Abajo es entrar: en la plataforma o en una cabina
	ld a,(0b0a3h)		;9eec   ; 0xFF: el tanque esta encima de la plataforma
	and a			;9eef   ; no esta en la plataforma
	jp z,tanque_abajo_cabina		;9ef0   ; no: puede ser una cabina
	ld a,(0ccfeh)		;9ef3   ; el parpadeo de la plataforma en el radar; 0xFF, aun no se puede despegar
	and a			;9ef6
	jp p,planeta_acabado		;9ef7   ; ya se puede despegar: planeta acabado
	ld (ix+003h),018h		;9efa   ; todavia no: la plataforma lo echa de un salto
	ld (ix+00bh),00eh		;9efe   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	ld a,(ix+00eh)		;9f02   ; hacia donde mira: 0, a la derecha
	and a			;9f05   ; sale hacia atras: mirando a la derecha, a la izquierda
	ret p			;9f06   ; miraba a la derecha
	ld (ix+003h),0e8h		;9f07   ; lo que avanza en X
	ret			;9f0b
tanque_abajo_cabina:
	ld a,(0b0a4h)		;9f0c   ; 0xFF: el tanque esta delante de una cabina
	and a			;9f0f
	push bc			;9f10
	call nz,cabina		;9f11   ; entra en la cabina
	pop bc			;9f14
	ret			;9f15
tanque_vertical:		; La altura va por pasos: cuatro pasos de cada escalon de 0xA822
	ld a,(ix+00bh)		;9f16   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	and a			;9f19   ; en el suelo
	jp m,tanque_en_el_suelo		;9f1a   ; no hay salto que mover
	cp 039h		;9f1d   ; el rebote ha acabado
	jp nc,tanque_en_el_suelo		;9f1f   ; ya se ha posado
	cp 02bh		;9f22   ; cae a tope
	jp z,tanque_vertical_paso		;9f24   ; en el tope de la caida no pasa de ahi
	inc (ix+00bh)		;9f27   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
tanque_vertical_paso:
	srl a		;9f2a   ; cuatro vueltas por escalon
	srl a		;9f2c
	ld l,a			;9f2e
	ld h,000h		;9f2f   ; el escalon
	ld de,0a822h		;9f31   ; los escalones del salto
	add hl,de			;9f34
	ld a,(hl)			;9f35   ; cuanto sube o baja
	add a,(ix+002h)		;9f36   ; su Y
	ld (ix+002h),a		;9f39   ; ha llegado al suelo
	cp 081h		;9f3c   ; no ha llegado al suelo
	jp c,tanque_techo		;9f3e   ; sigue en el aire
	ld (ix+002h),080h		;9f41   ; su Y
	ld (ix+00bh),02ch		;9f45   ; rebota
	ret			;9f49
tanque_techo:		; Por encima de la linea 64 no se sube
	cp 040h		;9f4a   ; el techo
	ret nc			;9f4c   ; no lo toca
	ld (ix+002h),040h		;9f4d   ; su Y
	ld (ix+00bh),018h		;9f51   ; empieza a caer
	ret			;9f55
tanque_en_el_suelo:		; Si debajo no hay nada, cae
	ld a,(ix+002h)		;9f56   ; su Y
	cp 080h		;9f59   ; el suelo es la linea 128
	ld (ix+00bh),0ffh		;9f5b   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	ret z			;9f5f   ; a media caida
	ld (ix+00bh),01ch		;9f60   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	ret			;9f64
tanque_frena:		; Sin tecla de lado, pierde un punto de velocidad por vuelta
	ld a,(0d53bh)		;9f65   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	and 003h		;9f68   ; hay una tecla de lado, y solo una
	dec a			;9f6a
	ret z			;9f6b
	dec a			;9f6c
	ret z			;9f6d
	ld a,(ix+003h)		;9f6e   ; lo que avanza en X
	and a			;9f71   ; quieto
	ret z			;9f72
	jp m,tanque_frena_2		;9f73
	dec (ix+003h)		;9f76   ; lo que avanza en X
	ret			;9f79
tanque_frena_2:
	inc (ix+003h)		;9f7a   ; lo que avanza en X
	ret			;9f7d
tanque_dibujo:
	ld a,(ix+00bh)		;9f7e   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	srl a		;9f81   ; dos vueltas por paso
	cp 016h		;9f83   ; encogido, al posarse
	jp z,tanque_encogido		;9f85   ; si, encogido
	cp 01ch		;9f88   ; encogido, al empezar a caer
	jp z,tanque_encogido		;9f8a   ; si, encogido
	ld a,(ix+003h)		;9f8d   ; lo que avanza en X
	and a			;9f90   ; quieto: no mueve las orugas
	jp z,tanque_dibujo_2		;9f91   ; parado
	ld a,(ix+00ch)		;9f94   ; el paso de las orugas
	inc a			;9f97   ; ocho pasos
	and 007h		;9f98   ; vuelve al primero
	ld (ix+00ch),a		;9f9a   ; el paso de las orugas
tanque_dibujo_2:
	ld c,(ix+00ch)		;9f9d   ; el paso de las orugas
	res 0,c		;9fa0   ; dos vueltas por dibujo
	ld a,(ix+00eh)		;9fa2   ; hacia donde mira: 0, a la derecha
	and a			;9fa5   ; mira a la derecha
	jp p,tanque_dibujo_3		;9fa6
	ld a,008h		;9fa9   ; los de mirar a la izquierda, detras
	add a,c			;9fab   ; ocho bytes mas alla
	ld c,a			;9fac
tanque_dibujo_3:
	ld b,000h		;9fad
	ld hl,0a83ah		;9faf   ; los ocho dibujos del tanque
	add hl,bc			;9fb2
	ld a,(hl)			;9fb3   ; el dibujo
	ld (ix+009h),a		;9fb4   ; su dibujo, parte baja
	inc hl			;9fb7
	ld a,(hl)			;9fb8
	ld (ix+00ah),a		;9fb9   ; su dibujo, parte alta
	ret			;9fbc
tanque_encogido:
	ld a,(ix+00eh)		;9fbd   ; hacia donde mira: 0, a la derecha
	and a			;9fc0   ; mirando a la derecha
	ld hl,0190eh		;9fc1
	jp p,tanque_encogido_2		;9fc4   ; encogido a la derecha
	ld hl,01aeeh		;9fc7   ; encogido a la izquierda
tanque_encogido_2:
	ld (ix+009h),l		;9fca   ; su dibujo, parte baja
	ld (ix+00ah),h		;9fcd   ; su dibujo, parte alta
	ret			;9fd0
llama:		; Tipo 1: la del escape; solo mientras se pulsa hacia un lado
	ld iy,0a95ah		;9fd1   ; la X del tanque en el planeta
	ld a,(0d53bh)		;9fd5   ; las dos teclas de lado
	and 003h		;9fd8   ; los dos bits de lado
	jp z,llama_apagada		;9fda   ; ninguna: apagada
	rra			;9fdd   ; derecha
	jp nc,llama_mirando_a_la_derecha		;9fde
	rra			;9fe1   ; izquierda
	jp nc,llama_mirando_a_la_izquierda		;9fe2
llama_apagada:
	ld (ix+005h),000h		;9fe5   ; 0xFF: esta; 0: no
	ret			;9fe9
llama_mirando_a_la_derecha:
	ld a,(iy+00eh)		;9fea   ; hacia donde mira: 0, a la derecha
	and a			;9fed   ; mira al reves: aun esta girando
	jp m,llama_apagada		;9fee   ; aun no ha girado
	ld (ix+005h),0ffh		;9ff1   ; 0xFF: esta; 0: no
	ld a,(ix+007h)		;9ff5   ; la llama, corta o larga
	xor 001h		;9ff8   ; una vuelta larga y otra corta
	ld (ix+007h),a		;9ffa   ; la llama, corta o larga
	ld (ix+008h),064h		;9ffd   ; a la izquierda del tanque
	ld c,004h		;a001   ; cuatro puntos por debajo de su Y
	call llama_mas_abajo		;a003   ; encogido, mas abajo
	ld a,(iy+002h)		;a006   ; su Y
	add a,c			;a009   ; y ese es su sitio
	ld (ix+002h),a		;a00a   ; su Y
	jp llama_dibujo		;a00d
llama_mirando_a_la_izquierda:
	ld a,(iy+00eh)		;a010   ; hacia donde mira: 0, a la derecha
	and a			;a013   ; mira al reves
	jp p,llama_apagada		;a014   ; aun no ha girado
	ld (ix+005h),0ffh		;a017   ; 0xFF: esta; 0: no
	ld a,(ix+007h)		;a01b   ; la llama, corta o larga
	xor 001h		;a01e   ; la otra
	ld (ix+007h),a		;a020   ; la llama, corta o larga
	ld (ix+008h),080h		;a023   ; a su derecha
	ld c,004h		;a027   ; cuatro puntos por debajo de su Y
	call llama_mas_abajo		;a029
	ld a,(iy+002h)		;a02c   ; su Y
	add a,c			;a02f
	ld (ix+002h),a		;a030   ; su Y
llama_dibujo:
	ld a,(iy+00eh)		;a033   ; hacia donde mira: 0, a la derecha
	and a			;a036
	ld hl,0a832h		;a037   ; los dos dibujos de la llama, mirando a la derecha
	jp p,llama_dibujo_2		;a03a   ; mira a la derecha
	ld hl,0a836h		;a03d   ; los dos dibujos de la llama, mirando a la izquierda
llama_dibujo_2:
	ld a,(ix+007h)		;a040   ; la llama, corta o larga
	and a			;a043   ; la corta
	jp z,llama_dibujo_3		;a044
	inc hl			;a047   ; la larga: dos bytes mas alla
	inc hl			;a048
llama_dibujo_3:
	ld a,(hl)			;a049
	ld (ix+009h),a		;a04a   ; su dibujo, parte baja
	inc hl			;a04d
	ld a,(hl)			;a04e
	ld (ix+00ah),a		;a04f   ; su dibujo, parte alta
	ret			;a052
llama_mas_abajo:
	ld a,(iy+00bh)		;a053   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	srl a		;a056   ; 0x2C o 0x2D: encogido
	cp 016h		;a058
	jp z,llama_mas_abajo_2		;a05a
	cp 01ch		;a05d   ; 0x38: encogido
	ret nz			;a05f
llama_mas_abajo_2:
	inc c			;a060   ; dos puntos mas
	inc c			;a061
	ret			;a062
disparo:		; Tipo 2: el del tanque. Dura doce vueltas y cae cada vez mas deprisa
	ld a,(ix+005h)		;a063   ; 0xFF: esta; 0: no
	and a			;a066   ; no esta en vuelo
	ret z			;a067   ; nada que mover
	ld a,(ix+00bh)		;a068   ; su contador
	cp 00ch		;a06b   ; doce vueltas
	jp z,disparo_fuera		;a06d   ; se acabo
	srl a		;a070   ; cae la cuarta parte de lo que lleva volando
	srl a		;a072
	add a,(ix+002h)		;a074   ; su Y
	ld (ix+002h),a		;a077   ; su Y
	inc (ix+00bh)		;a07a   ; su contador
	ld a,(ix+008h)		;a07d   ; va por la pantalla, no por el planeta
	add a,(ix+003h)		;a080   ; lo que avanza en X
	ld (ix+008h),a		;a083   ; su X en la pantalla; 0xFF, fuera
	ret			;a086
disparo_fuera:
	ld (ix+005h),000h		;a087   ; 0xFF: esta; 0: no
	ret			;a08b
bala:		; Tipo 3: la de un enemigo. Sube y cae como el salto del tanque, y rebota en el suelo
	ld a,(ix+005h)		;a08c   ; 0xFF: esta; 0: no
	and a			;a08f   ; no hay bala
	ret z			;a090   ; nada que mover
	ld a,(ix+003h)		;a091   ; lo que avanza en X
	call suma_a_la_x		;a094
	ld a,(ix+00bh)		;a097   ; su contador
	cp 039h		;a09a   ; se acabo
	jp nc,bala_fuera		;a09c   ; se quita
	srl a		;a09f   ; cuatro vueltas por escalon
	srl a		;a0a1
	ld e,a			;a0a3
	ld d,000h		;a0a4   ; el escalon
	ld hl,0a822h		;a0a6   ; los escalones del salto
	add hl,de			;a0a9
	ld a,(hl)			;a0aa
	add a,(ix+002h)		;a0ab   ; su Y
	ld (ix+002h),a		;a0ae   ; su Y
	cp 089h		;a0b1   ; en el suelo
	jp nc,bala_rebota		;a0b3   ; rebota
	ld a,(ix+00bh)		;a0b6   ; su contador
	cp 02bh		;a0b9   ; a tope de caida, no pasa de ahi
	ret z			;a0bb
	inc a			;a0bc
	ld (ix+00bh),a		;a0bd   ; su contador
	ret			;a0c0
bala_fuera:
	ld (ix+005h),000h		;a0c1   ; 0xFF: esta; 0: no
	ret			;a0c5
bala_rebota:
	ld (ix+002h),088h		;a0c6   ; su Y
	ld (ix+00bh),02ch		;a0ca   ; su contador
	ret			;a0ce
objeto_que_ondula:		; Tipos 8 y 10: el reloj y la ayuda
	ld a,(ix+003h)		;a0cf   ; lo que avanza en X
	call suma_a_la_x		;a0d2
	ld a,(ix+00bh)		;a0d5   ; su contador
	srl a		;a0d8   ; dos vueltas por paso
	ld l,a			;a0da
	ld h,000h		;a0db
	ld de,0a80ah		;a0dd   ; una onda de dieciseis pasos
	add hl,de			;a0e0
	ld a,(hl)			;a0e1   ; cuanto sube o baja
	add a,(ix+002h)		;a0e2   ; su Y
	ld (ix+002h),a		;a0e5   ; su Y
	ld a,(ix+00bh)		;a0e8   ; su contador
	inc a			;a0eb   ; una vuelta de 32
	and 01fh		;a0ec
	ld (ix+00bh),a		;a0ee   ; su contador
	ret			;a0f1
objeto_que_sube:		; Tipos 7 y 9: la energia y los cilindros
	ld a,(ix+002h)		;a0f2   ; su Y
	sub 002h		;a0f5   ; dos puntos por vuelta
	ld (ix+002h),a		;a0f7   ; su Y
	cp 048h		;a0fa   ; se queda en la linea 72
	jp nc,objeto_quieto		;a0fc   ; aun sube
	add a,002h		;a0ff   ; se pasaba: la deja donde estaba
	ld (ix+002h),a		;a101   ; su Y
objeto_quieto:
	ld (ix+003h),000h		;a104   ; lo que avanza en X
	ld a,(ix+003h)		;a108   ; lo que avanza en X
	jp suma_a_la_x		;a10b
asoma_y_se_esconde:		; Tipos 11 (Zorax) y 22 (Grisum)
	ld a,(ix+003h)		;a10e   ; lo que avanza en X
	call suma_a_la_x		;a111
	ld a,(ix+00bh)		;a114   ; su contador
	and a			;a117   ; ya toca bajar
	jp z,asoma_y_se_esconde_2		;a118   ; se acabo la espera
	dec a			;a11b
	ld (ix+00bh),a		;a11c   ; su contador
	ld a,(ix+002h)		;a11f   ; sube hasta el suelo
	cp 080h		;a122   ; fuera del todo
	ret z			;a124
	sub 002h		;a125   ; dos puntos por vuelta
	ld (ix+002h),a		;a127   ; su Y
	ret			;a12a
asoma_y_se_esconde_2:
	ld a,(ix+002h)		;a12b   ; su Y
	cp 090h		;a12e   ; escondido: nace otro
	jp z,nace_otro		;a130   ; fuera: que nazca otro
	add a,002h		;a133   ; dos puntos por vuelta
	ld (ix+002h),a		;a135   ; su Y
	ret			;a138
cae_a_su_altura:		; Tipo 12 (Zorax): cruza y, a la altura del tanque, se deja caer
	ld a,(ix+00bh)		;a139   ; su contador
	and a			;a13c   ; ha acabado el amago
	jp z,cae_acelerando		;a13d   ; a caer
	bit 3,a		;a140   ; ocho vueltas de amago
	jp z,se_para_y_apunta		;a142   ; en las ocho primeras vueltas
	ld a,(ix+008h)		;a145   ; su X en la pantalla; 0xFF, fuera
	srl a		;a148   ; en columnas
	srl a		;a14a
	srl a		;a14c
	cp 00dh		;a14e   ; aun no esta a su altura
	jp z,se_para_y_apunta		;a150   ; ya esta a su altura
avanza_segun_su_velocidad:
	ld a,(ix+003h)		;a153   ; lo que avanza en X
	jp suma_a_la_x		;a156
se_para_y_apunta:
	dec (ix+00bh)		;a159   ; su contador
	ld a,(0a95dh)		;a15c   ; la velocidad del tanque
	neg		;a15f   ; la velocidad del tanque, al reves y a la cuarta parte: lo sigue
	sra a		;a161   ; a la cuarta parte
	sra a		;a163
	ld (ix+003h),a		;a165   ; lo que avanza en X
	jp avanza_segun_su_velocidad		;a168
cae_acelerando:		; Tambien los tipos 18 al hundirse
	inc (ix+00ch)		;a16b   ; su otro contador
	ld a,(ix+00ch)		;a16e   ; cada cuatro vueltas, un punto mas
	srl a		;a171   ; cuatro vueltas por escalon
	srl a		;a173
	ld e,a			;a175
	ld d,000h		;a176   ; el escalon
	ld hl,0ab5dh		;a178   ; la caida, a partir del 0
	add hl,de			;a17b
	ld a,(hl)			;a17c   ; lo que cae
	add a,(ix+002h)		;a17d   ; su Y
	ld (ix+002h),a		;a180   ; su Y
	cp 090h		;a183   ; en el suelo: nace otro
	jp c,avanza_segun_su_velocidad		;a185   ; aun cae
	jp nace_otro		;a188
salta_al_acercarse:		; Tipo 13 (Zorax): corre por el suelo
	ld a,(ix+003h)		;a18b   ; lo que avanza en X
	call suma_a_la_x		;a18e
	ld a,(ix+00bh)		;a191   ; su contador
	and a			;a194   ; en pleno salto
	jp p,salta_al_acercarse_3		;a195   ; esta saltando
	ld b,(ix+008h)		;a198   ; su X en la pantalla; 0xFF, fuera
	srl b		;a19b   ; en columnas
	srl b		;a19d
	srl b		;a19f
	ld a,(ix+003h)		;a1a1   ; lo que avanza en X
	and a			;a1a4   ; corre hacia la izquierda
	jp p,salta_al_acercarse_2		;a1a5   ; no: corre hacia la derecha
	ld a,b			;a1a8
	cp 014h		;a1a9   ; a la izquierda del tanque, a esa distancia justa
	ret nz			;a1ab   ; ni una columna mas ni una menos
	ld a,(0a95ch)		;a1ac   ; la Y del tanque
	cp 070h		;a1af   ; con el tanque por encima de la linea 112 no salta
	ret c			;a1b1   ; el tanque esta demasiado alto
	ld (ix+00bh),000h		;a1b2   ; su contador
	ret			;a1b6
salta_al_acercarse_2:
	ld a,b			;a1b7
	cp 006h		;a1b8   ; seis columnas: corre hacia la derecha
	ret nz			;a1ba
	ld a,(0a95ch)		;a1bb   ; la Y del tanque
	cp 070h		;a1be   ; la linea 112
	ret c			;a1c0
	ld (ix+00bh),000h		;a1c1   ; su contador
	ret			;a1c5
salta_al_acercarse_3:		; El salto: los mismos escalones que el del tanque
	srl a		;a1c6   ; dos vueltas por escalon
	ld l,a			;a1c8
	ld h,000h		;a1c9
	ld de,0a822h		;a1cb   ; el escalon
	add hl,de			;a1ce
	ld a,(hl)			;a1cf   ; lo que sube o baja
	add a,(ix+002h)		;a1d0   ; su Y
	ld (ix+002h),a		;a1d3   ; su Y
	ld a,(ix+00bh)		;a1d6   ; su contador
	inc a			;a1d9
	cp 01dh		;a1da   ; 29 vueltas dura el salto
	jp z,salta_al_acercarse_4		;a1dc   ; fin del salto
	ld (ix+00bh),a		;a1df   ; su contador
	ret			;a1e2
salta_al_acercarse_4:
	ld (ix+00bh),0ffh		;a1e3   ; su contador
	ret			;a1e7
persigue:		; Tipos 14 (Zorax) y 20 (Grisum): va hacia el tanque
	ld a,(ix+003h)		;a1e8   ; lo que avanza en X
	sra a		;a1eb   ; la cuarta parte
	sra a		;a1ed
	call suma_a_la_x		;a1ef
	ld a,(ix+004h)		;a1f2   ; lo que avanza en Y
	sra a		;a1f5   ; a la cuarta parte
	sra a		;a1f7
	add a,(ix+002h)		;a1f9   ; su Y
	ld (ix+002h),a		;a1fc   ; su Y
	ld iy,0a95ah		;a1ff   ; la X del tanque en el planeta
	call persigue_en_y		;a203
	call persigue_en_x		;a206
	ld a,(ix+002h)		;a209   ; su Y
	cp 041h		;a20c   ; la linea 64
	jp nc,persigue_2		;a20e   ; no se sale
	ld (ix+002h),040h		;a211   ; no sale por arriba
persigue_2:
	cp 090h		;a215   ; ni por debajo del suelo
	ret c			;a217
	ld (ix+002h),090h		;a218   ; su Y
	ret			;a21c
persigue_en_y:
	ld a,(ix+002h)		;a21d   ; su Y
	cp (iy+002h)		;a220   ; su Y
	jp c,persigue_en_y_2		;a223   ; el tanque esta mas abajo
	ld a,(ix+004h)		;a226   ; lo que avanza en Y
	cp 0f8h		;a229   ; ocho como mucho
	ret z			;a22b   ; ya va a tope
	dec a			;a22c   ; hacia arriba
	ld (ix+004h),a		;a22d   ; lo que avanza en Y
	ret			;a230
persigue_en_y_2:
	ld a,(ix+004h)		;a231   ; lo que avanza en Y
	cp 008h		;a234
	ret z			;a236
	inc a			;a237   ; hacia abajo
	ld (ix+004h),a		;a238   ; lo que avanza en Y
	ret			;a23b
persigue_en_x:
	ld a,(ix+008h)		;a23c   ; su X en la pantalla; 0xFF, fuera
	cp (iy+008h)		;a23f   ; su X en la pantalla; 0xFF, fuera
	jp c,persigue_en_x_2		;a242   ; el tanque esta mas a la derecha
	ld a,(ix+003h)		;a245   ; lo que avanza en X
	cp 0f8h		;a248   ; ocho como mucho
	ret z			;a24a   ; ya va a tope
	dec a			;a24b   ; hacia la izquierda
	ld (ix+003h),a		;a24c   ; lo que avanza en X
	ret			;a24f
persigue_en_x_2:
	ld a,(ix+003h)		;a250   ; lo que avanza en X
	cp 008h		;a253
	ret z			;a255
	inc a			;a256   ; hacia la derecha
	ld (ix+003h),a		;a257   ; lo que avanza en X
	ret			;a25a
bota:		; Tipo 17 (Alfard): va dando botes
	ld a,(ix+003h)		;a25b   ; lo que avanza en X
	call suma_a_la_x		;a25e
	ld a,(ix+00bh)		;a261   ; su contador
	srl a		;a264   ; cuatro vueltas por escalon
	srl a		;a266
	ld e,a			;a268
	ld d,000h		;a269   ; el escalon
	ld hl,0a822h		;a26b   ; los escalones del salto
	add hl,de			;a26e
	ld a,(hl)			;a26f   ; lo que sube o baja
	add a,(ix+002h)		;a270   ; su Y
	ld (ix+002h),a		;a273   ; su Y
	ld a,(ix+00bh)		;a276   ; 44 pasos por bote
	inc a			;a279
	cp 02ch		;a27a   ; el bote acaba
	ld (ix+00bh),a		;a27c   ; su contador
	ret nz			;a27f
	ld (ix+00bh),000h		;a280   ; su contador
	ret			;a284
va_y_viene:		; Tipos 16 (Alfard) y 21 (Grisum): acelera hacia un lado un rato al azar y luego hacia el otro
	dec (ix+00bh)		;a285   ; su contador
	jp m,cambia_de_lado		;a288   ; cambia de lado
	ld l,(ix+00ch)		;a28b   ; su otro contador
	ld h,(ix+00dh)		;a28e   ; su otro contador, parte alta
	call salta_a_hl		;a291   ; 0xA29E o 0xA2A9
	ld a,(ix+003h)		;a294   ; lo que avanza en X
	sra a		;a297   ; a la cuarta parte
	sra a		;a299
	jp suma_a_la_x		;a29b
acelera_a_la_izquierda:
	ld a,(ix+003h)		;a29e   ; lo que avanza en X
	cp 0f0h		;a2a1   ; 16 como mucho
	ret z			;a2a3
	dec a			;a2a4
	ld (ix+003h),a		;a2a5   ; lo que avanza en X
	ret			;a2a8
acelera_a_la_derecha:
	ld a,(ix+003h)		;a2a9   ; lo que avanza en X
	cp 010h		;a2ac   ; 16 como mucho
	ret z			;a2ae
	inc a			;a2af
	ld (ix+003h),a		;a2b0   ; lo que avanza en X
	ret			;a2b3
cambia_de_lado:
	ld a,(0d486h)		;a2b4   ; el azar, parte alta
	and 01fh		;a2b7   ; entre 16 y 31 vueltas
	set 4,a		;a2b9   ; dieciseis como poco
	ld (ix+00bh),a		;a2bb   ; su contador
	ld e,(ix+00ch)		;a2be   ; su otro contador
	ld d,(ix+00dh)		;a2c1   ; su otro contador, parte alta
	ld hl,acelera_a_la_izquierda		;a2c4   ; la que no estaba
	and a			;a2c7   ; cual de las dos llevaba
	sbc hl,de		;a2c8
	ld hl,acelera_a_la_derecha		;a2ca
	jp z,cambia_de_lado_2		;a2cd
	ld hl,acelera_a_la_izquierda		;a2d0
cambia_de_lado_2:
	ld (ix+00ch),l		;a2d3   ; su otro contador
	ld (ix+00dh),h		;a2d6   ; su otro contador, parte alta
	ret			;a2d9
sube_ondulando:		; Tipo 18 (Alfard): sube haciendo eses y se deja caer
	ld a,(ix+00bh)		;a2da   ; su contador
	inc a			;a2dd
	jp z,cae_acelerando		;a2de   ; ya ha llegado arriba: cae
	ld e,(ix+00ch)		;a2e1   ; su otro contador
	srl e		;a2e4   ; cuatro vueltas por paso
	srl e		;a2e6
	ld d,000h		;a2e8
	ld hl,0a80ah		;a2ea   ; la onda, ahora de lado
	add hl,de			;a2ed   ; la onda
	ld a,(hl)			;a2ee
	call suma_a_la_x		;a2ef
	ld a,(ix+00ch)		;a2f2   ; su otro contador
	inc a			;a2f5   ; el paso siguiente
	and 03fh		;a2f6   ; una vuelta de 64
	ld (ix+00ch),a		;a2f8   ; su otro contador
	ld a,(ix+002h)		;a2fb   ; su Y
	dec a			;a2fe   ; un punto por vuelta
	ld (ix+002h),a		;a2ff   ; su Y
	cp 040h		;a302   ; arriba del todo
	ret nz			;a304
	ld (ix+00bh),0ffh		;a305   ; su contador
	ld (ix+00ch),000h		;a309   ; su otro contador
	ld (ix+003h),000h		;a30d   ; lo que avanza en X
	ret			;a311
va_y_viene_botando:		; Tipos 15 (Alfard) y 19 (Grisum): va y viene y rebota entre dos alturas
	call va_y_viene		;a312
	ld a,(ix+004h)		;a315   ; lo que avanza en Y
	add a,(ix+002h)		;a318   ; su Y
	ld (ix+002h),a		;a31b   ; su Y
	cp 042h		;a31e   ; el techo
	jp c,va_y_viene_botando_2		;a320   ; lo toca
	cp 088h		;a323   ; el suelo
	ret c			;a325
va_y_viene_botando_2:
	ld a,(ix+004h)		;a326   ; lo que avanza en Y
	neg		;a329   ; hacia el otro lado
	ld (ix+004h),a		;a32b   ; lo que avanza en Y
	ret			;a32e
explosion:		; Tipo 23
	ld a,(ix+00ch)		;a32f   ; su otro contador
	cp 006h		;a332   ; seis cuadros
	call z,explosion_en_otro_sitio		;a334   ; a los seis cuadros, otro estallido
	ld a,(ix+006h)		;a337   ; su tipo
	cp 017h		;a33a   ; el que ha vuelto a nacer ya no es una explosion
	ret nz			;a33c   ; ha nacido otra cosa: no es explosion
	ld e,(ix+00ch)		;a33d   ; su otro contador
	sla e		;a340   ; dos bytes por cuadro
	ld d,000h		;a342
	ld hl,0a7f6h		;a344   ; el dibujo de cada cuadro
	add hl,de			;a347   ; el sitio de su dibujo
	ld a,(hl)			;a348   ; el dibujo
	ld (ix+009h),a		;a349   ; su dibujo, parte baja
	inc hl			;a34c
	ld a,(hl)			;a34d
	ld (ix+00ah),a		;a34e   ; su dibujo, parte alta
	inc (ix+00ch)		;a351   ; su otro contador
	ret			;a354
explosion_en_otro_sitio:		; Cerca del tanque, al azar
	call azar		;a355
	ld iy,0a95ah		;a358   ; la X del tanque en el planeta
	ld a,l			;a35c   ; hasta 16 puntos arriba o abajo
	and 01fh		;a35d   ; entre 0 y 31
	add a,(iy+002h)		;a35f   ; su Y
	sub 010h		;a362   ; menos 16
	ld (ix+002h),a		;a364   ; su Y
	ld a,h			;a367   ; y a los lados
	and 01fh		;a368   ; entre 0 y 31
	add a,(iy+008h)		;a36a   ; su X en la pantalla; 0xFF, fuera
	sub 00ch		;a36d   ; menos 12
	ld (ix+008h),a		;a36f   ; su X en la pantalla; 0xFF, fuera
	ld a,(ix+002h)		;a372   ; su Y
	cp 040h		;a375   ; no por encima de la linea 64
	jp nc,explosion_en_otro_sitio_2		;a377
	ld (ix+002h),040h		;a37a   ; su Y
explosion_en_otro_sitio_2:
	ld (ix+005h),0ffh		;a37e   ; 0xFF: esta; 0: no
	ld (ix+006h),017h		;a382   ; su tipo
	ld (ix+00ch),000h		;a386   ; su otro contador
	dec (ix+00bh)		;a38a   ; su contador
	jp m,nace_otro		;a38d   ; al decimo estallido, un enemigo nuevo
	ret			;a390
explota_el_tanque:		; Los cinco enemigos pasan a ser estallidos a su alrededor
	ld a,(0a806h)		;a391   ; vueltas que le quedan a la explosion del tanque; 0, vivo
	and a			;a394   ; ya esta explotando
	ret nz			;a395
	ld ix,0a96ah		;a396   ; la ficha 8: el primer enemigo
	ld de,00010h		;a39a   ; 16 bytes por ficha
	ld b,005h		;a39d   ; cinco sitios
	ld c,000h		;a39f   ; el retraso del primero
explota_el_tanque_2:
	ld (ix+00bh),00ah		;a3a1   ; diez estallidos cada uno
	ld (ix+00ch),000h		;a3a5   ; su otro contador
	exx			;a3a9
	push ix		;a3aa
	call explosion_en_otro_sitio		;a3ac
	call explosion		;a3af
	exx			;a3b2
	pop ix		;a3b3
	ld (ix+00ch),c		;a3b5   ; empiezan descompasados
	inc c			;a3b8
	add ix,de		;a3b9   ; la ficha siguiente
	djnz explota_el_tanque_2		;a3bb
	ld a,041h		;a3bd   ; 65 vueltas
	ld (0a806h),a		;a3bf   ; guarda vueltas que le quedan a la explosion del tanque; 0, vivo
	ret			;a3c2
dispara_el_tanque:
	ld iy,0a95ah		;a3c3   ; la X del tanque en el planeta
	ld a,(0b224h)		;a3c7   ; 0xFF: disparo continuo
	inc a			;a3ca   ; 0xFF: continuo
	jp z,dispara_el_tanque_2		;a3cb   ; con el disparo continuo no hace falta soltar la tecla
	ld a,(0d53ch)		;a3ce   ; las teclas de la vuelta anterior
	bit 4,a		;a3d1   ; si no, tiene que venir de estar suelta
	ret z			;a3d3   ; no la ha soltado
dispara_el_tanque_2:
	ld (ix+00bh),000h		;a3d4   ; su contador
	ld a,(0d53bh)		;a3d8   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	bit 4,a		;a3db   ; no esta pulsado
	ret nz			;a3dd
	ld ix,0a8fah		;a3de   ; la ficha 1: el primer disparo
	ld de,00010h		;a3e2   ; 16 bytes por ficha
	ld b,003h		;a3e5   ; tres disparos como mucho
busca_disparo_libre:
	ld a,(ix+005h)		;a3e7   ; 0xFF: esta; 0: no
	and a			;a3ea   ; este esta libre
	jp z,disparo_nuevo		;a3eb
	add ix,de		;a3ee   ; la ficha siguiente
	djnz busca_disparo_libre		;a3f0
	ret			;a3f2
disparo_nuevo:
	ld a,(0a804h)		;a3f3   ; vueltas hasta poder disparar otra vez
	and a			;a3f6   ; aun no
	ret nz			;a3f7
	ld a,002h		;a3f8   ; dos vueltas entre disparo y disparo
	ld (0a804h),a		;a3fa   ; guarda vueltas hasta poder disparar otra vez
	ld (ix+005h),0ffh		;a3fd   ; 0xFF: esta; 0: no
	ld (ix+00bh),000h		;a401   ; su contador
	ld a,(iy+00eh)		;a405   ; hacia donde mira: 0, a la derecha
	and a			;a408   ; hacia la derecha
	jp p,disparo_nuevo_derecha		;a409
	ld (ix+003h),0f8h		;a40c   ; hacia la izquierda, ocho puntos por vuelta
	ld (ix+008h),068h		;a410   ; su X en la pantalla; 0xFF, fuera
	jp disparo_nuevo_2		;a414
disparo_nuevo_derecha:
	ld (ix+003h),008h		;a417   ; lo que avanza en X
	ld (ix+008h),078h		;a41b   ; su X en la pantalla; 0xFF, fuera
disparo_nuevo_2:
	ld a,(iy+002h)		;a41f   ; su Y
	ld (ix+002h),a		;a422   ; su Y
	ld e,005h		;a425
	jp suena		;a427
disparan_los_enemigos:		; En el planeta 1 hay una bala a la vez; en el 2, dos; en el 3, tres
	ld a,(0c36ah)		;a42a   ; el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	ld b,a			;a42d   ; tantas como el numero de planeta
	ld ix,0a92ah		;a42e   ; la ficha 4: la primera bala
	ld de,00010h		;a432   ; 16 bytes por ficha
busca_bala_libre:
	ld a,(ix+005h)		;a435   ; 0xFF: esta; 0: no
	and a			;a438   ; esta libre
	jp z,bala_nueva		;a439
	add ix,de		;a43c   ; la ficha siguiente
	djnz busca_bala_libre		;a43e
	ret			;a440
bala_nueva:
	call azar		;a441
	ld a,l			;a444
	and 030h		;a445   ; una de las cuatro ultimas fichas de enemigo: la primera no dispara nunca
	add a,090h		;a447
	ld e,a			;a449   ; su ficha
	ld d,000h		;a44a
	ld iy,0a8eah		;a44c   ; la ficha 0: la llama
	add iy,de		;a450   ; la ficha siguiente
	ld a,(iy+006h)		;a452   ; su tipo
	cp 017h		;a455
	ret z			;a457   ; esta estallando
	sub 00bh		;a458
	ret m			;a45a   ; hasta el tipo 10 son objetos: no disparan
	ld l,(iy+000h)		;a45b   ; su X en el planeta, parte baja
	ld h,(iy+001h)		;a45e   ; su X en el planeta, parte alta
	inc hl			;a461   ; sale de su centro
	inc hl			;a462   ; cuatro puntos a la derecha
	inc hl			;a463
	inc hl			;a464
	ld a,h			;a465
	and 01fh		;a466
	ld h,a			;a468
	ld (ix+000h),l		;a469   ; su X en el planeta, parte baja
	ld (ix+001h),h		;a46c   ; su X en el planeta, parte alta
	ld a,(iy+002h)		;a46f   ; su Y
	add a,004h		;a472   ; cuatro puntos mas abajo
	ld (ix+002h),a		;a474   ; su Y
	ld (ix+005h),0ffh		;a477   ; 0xFF: esta; 0: no
	call azar		;a47b
	ld c,h			;a47e
	ld a,l			;a47f   ; al azar: hacia un lado, de 1 a 4 puntos por vuelta
	and 00eh		;a480   ; ocho velocidades
	ld l,a			;a482
	ld h,000h		;a483
	ld de,0a81ah		;a485   ; la que toca
	add hl,de			;a488
	ld a,(hl)			;a489
	ld (ix+003h),a		;a48a   ; lo que avanza en X
	ld (ix+006h),003h		;a48d   ; su tipo
	ld (ix+00bh),014h		;a491   ; empieza en lo alto
	push iy		;a495
	ld e,007h		;a497
	ld a,(iy+008h)		;a499   ; solo suena si se ve
	inc a			;a49c
	call nz,suena		;a49d
	pop iy		;a4a0
	ld a,(iy+002h)		;a4a2   ; su Y
	cp 078h		;a4a5   ; desde lo alto, cae
	ret c			;a4a7
	ld a,c			;a4a8   ; desde abajo, sube antes
	and 007h		;a4a9
	ld (ix+00bh),a		;a4ab   ; su contador
	ret			;a4ae
resta_a_la_x:
	neg		;a4af
suma_a_la_x:		; La X de la ficha, mas A con signo, dando la vuelta al planeta
	ld l,(ix+000h)		;a4b1   ; su X en el planeta, parte baja
	ld h,(ix+001h)		;a4b4   ; su X en el planeta, parte alta
	ld e,a			;a4b7   ; el signo
	ld d,000h		;a4b8
	and a			;a4ba
	jp m,suma_a_la_x_negativa		;a4bb   ; a la izquierda
	add hl,de			;a4be
	jp guarda_la_x		;a4bf
suma_a_la_x_negativa:
	ld a,e			;a4c2   ; cuanto
	neg		;a4c3
	ld e,a			;a4c5
	and a			;a4c6   ; resta
	sbc hl,de		;a4c7
guarda_la_x:
	ld a,h			;a4c9   ; 8.192 puntos de planeta
	and 01fh		;a4ca
	ld h,a			;a4cc
	ld (ix+000h),l		;a4cd   ; su X en el planeta, parte baja
	ld (ix+001h),h		;a4d0   ; su X en el planeta, parte alta
	ret			;a4d3
sitio_en_la_pantalla:		; De las balas, el tanque, los enemigos y la cosa fija mas cercana
	ld ix,0a92ah		;a4d4   ; la ficha 4: la primera bala
	ld de,00010h		;a4d8   ; 16 bytes por ficha
	ld b,009h		;a4db   ; nueve fichas
sitio_en_la_pantalla_2:
	exx			;a4dd
	call sitio_de_una		;a4de
	exx			;a4e1
	add ix,de		;a4e2   ; la ficha siguiente
	djnz sitio_en_la_pantalla_2		;a4e4
	call la_cosa_fija_de_delante		;a4e6
	jp sitio_de_una		;a4e9
la_cosa_fija_de_delante:		; La que cae a la altura del tanque: solo se mueve, se mira y se pinta una
	ld ix,08000h		;a4ec   ; la primera de las 32 cosas fijas
	ld hl,(0a95ah)		;a4f0   ; la X del tanque en el planeta
	ld de,00094h		;a4f3   ; 148 puntos a su derecha
	add hl,de			;a4f6   ; la X de lo que hay delante
	ld a,h			;a4f7
	and 01fh		;a4f8
	ld e,a			;a4fa
	ld d,000h		;a4fb   ; 256 puntos por ficha
	sla e		;a4fd   ; dieciseis bytes por ficha
	sla e		;a4ff
	sla e		;a501
	sla e		;a503
	rl d		;a505
	add ix,de		;a507   ; la ficha siguiente
	ret			;a509
sitio_de_una:
	ld a,(ix+005h)		;a50a   ; 0xFF: esta; 0: no
	and a			;a50d   ; no hay nada
	ret z			;a50e
	ld a,(ix+006h)		;a50f   ; su tipo
	cp 017h		;a512   ; las explosiones van por la pantalla
	ret z			;a514
	ld l,(ix+000h)		;a515   ; su X en el planeta, parte baja
	ld h,(ix+001h)		;a518   ; su X en el planeta, parte alta
	push hl			;a51b
	ld de,(0a802h)		;a51c   ; la X del planeta que cae a la izquierda de la pantalla
	and a			;a520   ; desde el borde izquierdo
	sbc hl,de		;a521
	pop hl			;a523   ; lo que hay desde el borde izquierdo
	jp nc,sitio_de_una_2		;a524
	ld a,h			;a527
	add a,020h		;a528   ; da la vuelta
	ld h,a			;a52a
sitio_de_una_2:
	and a			;a52b   ; desde el borde izquierdo
	sbc hl,de		;a52c
	ld a,h			;a52e
	cp 002h		;a52f   ; mas de 512 puntos: lejos
	jp nc,demasiado_lejos		;a531
	ld de,00080h		;a534   ; la pantalla empieza a 128
	and a			;a537
	sbc hl,de		;a538
	ld a,h			;a53a
	and a			;a53b
	ld (ix+008h),0ffh		;a53c   ; no se ve
	ret nz			;a540   ; a la izquierda de la pantalla
	ld a,l			;a541
	cp 0e0h		;a542   ; tampoco
	ret nc			;a544
	ld (ix+008h),a		;a545   ; su X en la pantalla; 0xFF, fuera
	ret			;a548
demasiado_lejos:		; Nace otra cosa en su lugar
	call nace_otro		;a549
	jp sitio_de_una		;a54c
dibujo_de_cada_una:
	ld b,009h		;a54f
	ld de,00010h		;a551   ; 16 bytes por ficha
	ld ix,0a92ah		;a554   ; la ficha 4: la primera bala
dibujo_de_cada_una_2:
	exx			;a558
	call dibujo_de_una		;a559
	exx			;a55c
	add ix,de		;a55d   ; la ficha siguiente
	djnz dibujo_de_cada_una_2		;a55f
	call la_cosa_fija_de_delante		;a561
dibujo_de_una:
	ld a,(ix+005h)		;a564   ; 0xFF: esta; 0: no
	and a			;a567   ; no esta
	ret z			;a568
	ld a,(ix+00fh)		;a569   ; el numero de su ficha
	cp 007h		;a56c
	ret z			;a56e   ; el tanque se elige el suyo
	ld a,(ix+006h)		;a56f   ; su tipo
	cp 017h		;a572
	ret z			;a574
	ld a,(ix+006h)		;a575   ; las explosiones, tambien
	sub 003h		;a578   ; los tipos empiezan en el 3
	ld hl,0a84ah		;a57a   ; los cuatro dibujos de cada tipo
	sla a		;a57d   ; ocho bytes por tipo: cuatro dibujos
	sla a		;a57f   ; ocho bytes por tipo
	sla a		;a581
	ld e,a			;a583
	ld d,000h		;a584
	add hl,de			;a586
	ld a,(ix+008h)		;a587   ; su X en la pantalla; 0xFF, fuera
	and 006h		;a58a   ; cual de los cuatro: segun la X de la pantalla, el dibujo ya corrido dos puntos
	ld e,a			;a58c
	ld d,000h		;a58d
	add hl,de			;a58f
	ld a,(hl)			;a590   ; el dibujo
	inc hl			;a591
	ld h,(hl)			;a592
	ld l,a			;a593
	ld de,06c0dh		;a594   ; la tabla lleva las direcciones con 0x6C0D de mas
	sbc hl,de		;a597
	ld a,l			;a599
	ld (ix+009h),a		;a59a   ; su dibujo, parte baja
	inc hl			;a59d
	ld a,h			;a59e
	ld (ix+00ah),a		;a59f   ; su dibujo, parte alta
	ret			;a5a2
pinta_todo:		; Del fondo hacia delante: cascotes, disparos, tanque, balas, enemigos y la cosa fija
	ld ix,0a9bah		;a5a3   ; el primer cascote
	ld b,005h		;a5a7
	ld de,00010h		;a5a9   ; 16 bytes por ficha
pinta_cascotes:
	exx			;a5ac
	call pinta_una		;a5ad
	exx			;a5b0
	add ix,de		;a5b1   ; la ficha siguiente
	djnz pinta_cascotes		;a5b3
	ld ix,0a8eah		;a5b5   ; la ficha 0: la llama
	ld b,004h		;a5b9
	ld de,00010h		;a5bb   ; 16 bytes por ficha
pinta_disparos:
	exx			;a5be
	call pinta_una		;a5bf
	exx			;a5c2
	add ix,de		;a5c3   ; la ficha siguiente
	djnz pinta_disparos		;a5c5
	ld ix,0a95ah		;a5c7   ; la X del tanque en el planeta
	call pinta_una		;a5cb
	ld ix,0a92ah		;a5ce   ; la ficha 4: la primera bala
	ld de,00010h		;a5d2   ; 16 bytes por ficha
	ld b,003h		;a5d5
pinta_balas:
	exx			;a5d7
	call pinta_una		;a5d8
	exx			;a5db
	add ix,de		;a5dc   ; la ficha siguiente
	djnz pinta_balas		;a5de
	ld ix,0a96ah		;a5e0   ; la ficha 8: el primer enemigo
	ld b,005h		;a5e4
	ld de,00010h		;a5e6   ; 16 bytes por ficha
pinta_enemigos:
	exx			;a5e9
	call pinta_una		;a5ea
	exx			;a5ed
	add ix,de		;a5ee   ; la ficha siguiente
	djnz pinta_enemigos		;a5f0
	call la_cosa_fija_de_delante		;a5f2
pinta_una:		; El tamano sale del numero de ficha
	ld a,(ix+005h)		;a5f5   ; 0xFF: esta; 0: no
	and a			;a5f8   ; no esta
	ret z			;a5f9
	ld a,(ix+008h)		;a5fa   ; su X en la pantalla; 0xFF, fuera
	inc a			;a5fd
	ret z			;a5fe
	ld a,(ix+00fh)		;a5ff   ; fuera de la pantalla
	and a			;a602   ; numero 0xFF
	jp m,pinta_16x4		;a603   ; los cascotes: 16x4
	cp 004h		;a606
	jp c,pinta_8x8		;a608   ; la llama y los disparos: 8x8
	cp 007h		;a60b
	jp c,pinta_16x8		;a60d   ; las balas: 16x8
	cp 00dh		;a610
	jp c,pinta_24x16		;a612   ; el tanque y los enemigos: 24x16
	ld h,(ix+008h)		;a615   ; lo fijo: 32x24
	ld l,(ix+002h)		;a618   ; su Y
	res 0,l		;a61b   ; linea par
	call sitio_en_el_bufer		;a61d
	ex de,hl			;a620
	ld l,(ix+009h)		;a621   ; su dibujo, parte baja
	ld h,(ix+00ah)		;a624   ; su dibujo, parte alta
	di			;a627
	ld (0a66dh),sp		;a628   ; escribe dentro de la instruccion de 0xA66C
	ld sp,hl			;a62c   ; la pila apunta al dibujo
	ex de,hl			;a62d   ; doce parejas de lineas
	ld b,00ch		;a62e

; ----------------------------------------------------------------------
; Mascara y dibujo se sacan con la pila: una pareja por byte. La segunda linea de cada dos va al reves, para no tener que volver al principio.
; ----------------------------------------------------------------------
pinta_32x24:
	pop de			;a630
	ld a,(hl)			;a631   ; lo que hay en el bufer|quita lo que tapa la mascara|pone el dibujo|| la columna siguiente
	and e			;a632
	or d			;a633
	ld (hl),a			;a634
	inc l			;a635
	pop de			;a636
	ld a,(hl)			;a637
	and e			;a638
	or d			;a639
	ld (hl),a			;a63a
	inc l			;a63b
	pop de			;a63c
	ld a,(hl)			;a63d
	and e			;a63e
	or d			;a63f
	ld (hl),a			;a640
	inc l			;a641
	pop de			;a642
	ld a,(hl)			;a643
	and e			;a644
	or d			;a645
	ld (hl),a			;a646
	ld a,l			;a647
	add a,020h		;a648   ; 32 bytes por linea
	ld l,a			;a64a
	pop de			;a64b
	ld a,(hl)			;a64c
	and e			;a64d
	or d			;a64e
	ld (hl),a			;a64f
	dec l			;a650   ; la segunda linea, de derecha a izquierda
	pop de			;a651
	ld a,(hl)			;a652
	and e			;a653
	or d			;a654
	ld (hl),a			;a655
	dec l			;a656
	pop de			;a657
	ld a,(hl)			;a658
	and e			;a659
	or d			;a65a
	ld (hl),a			;a65b
	dec l			;a65c
	pop de			;a65d
	ld a,(hl)			;a65e
	and e			;a65f
	or d			;a660
	ld (hl),a			;a661
	ld a,l			;a662
	add a,020h		;a663
	ld l,a			;a665
	jp nc,pinta_32x24_2		;a666   ; dos lineas hechas
	inc h			;a669   ; y otra
pinta_32x24_2:
	djnz pinta_32x24		;a66a
	ld sp,00000h		;a66c   ; la pila de antes: la escribe 0xA628
	ei			;a66f
	ret			;a670
pinta_24x16:
	ld a,(ix+00fh)		;a671   ; el numero de su ficha
	cp 007h		;a674
	jp nz,pinta_24x16_2		;a676   ; el tanque: si es invulnerable, parpadea
	ld a,(0b225h)		;a679   ; 0xFF: invulnerable
	inc a			;a67c   ; 0xFF: invulnerable
	jp nz,pinta_24x16_2		;a67d
	ld a,(0a809h)		;a680   ; parpadeo de lo invulnerable
	inc a			;a683
	ld (0a809h),a		;a684   ; guarda parpadeo de lo invulnerable
	bit 1,a		;a687   ; dos vueltas si y dos no
	ret z			;a689
pinta_24x16_2:
	ld a,(ix+006h)		;a68a   ; su tipo
	and a			;a68d   ; los enemigos se ven siempre
	jp nz,pinta_24x16_3		;a68e
	ld a,(0a806h)		;a691   ; vueltas que le quedan a la explosion del tanque; 0, vivo
	and a			;a694
	ret nz			;a695   ; explotando, el tanque no se pinta
pinta_24x16_3:
	ld h,(ix+008h)		;a696   ; su X en la pantalla; 0xFF, fuera
	ld l,(ix+002h)		;a699   ; su Y
	res 0,l		;a69c
	call sitio_en_el_bufer		;a69e
	ex de,hl			;a6a1
	ld l,(ix+009h)		;a6a2   ; su dibujo, parte baja
	ld h,(ix+00ah)		;a6a5   ; su dibujo, parte alta
	di			;a6a8
	ld (0a6e2h),sp		;a6a9   ; escribe dentro de la instruccion de 0xA6E1
	ld sp,hl			;a6ad   ; la pila apunta al dibujo
	ex de,hl			;a6ae
	ld b,008h		;a6af   ; ocho parejas de lineas
pinta_24x16_4:
	pop de			;a6b1
	ld a,(hl)			;a6b2   ; lo que hay|quita lo que tapa|pone el dibujo||la columna siguiente
	and e			;a6b3
	or d			;a6b4
	ld (hl),a			;a6b5
	inc l			;a6b6
	pop de			;a6b7
	ld a,(hl)			;a6b8
	and e			;a6b9
	or d			;a6ba
	ld (hl),a			;a6bb
	inc l			;a6bc
	pop de			;a6bd
	ld a,(hl)			;a6be
	and e			;a6bf
	or d			;a6c0
	ld (hl),a			;a6c1
	ld a,l			;a6c2
	add a,020h		;a6c3   ; la linea siguiente
	ld l,a			;a6c5
	pop de			;a6c6
	ld a,(hl)			;a6c7
	and e			;a6c8
	or d			;a6c9
	ld (hl),a			;a6ca
	dec l			;a6cb
	pop de			;a6cc   ; de derecha a izquierda
	ld a,(hl)			;a6cd
	and e			;a6ce
	or d			;a6cf
	ld (hl),a			;a6d0
	dec l			;a6d1
	pop de			;a6d2
	ld a,(hl)			;a6d3
	and e			;a6d4
	or d			;a6d5
	ld (hl),a			;a6d6
	ld a,l			;a6d7
	add a,020h		;a6d8   ; la linea siguiente
	ld l,a			;a6da
	jp nc,pinta_24x16_5		;a6db
	inc h			;a6de
pinta_24x16_5:
	djnz pinta_24x16_4		;a6df
	ld sp,00000h		;a6e1   ; la pila de antes: la escribe 0xA6A9
	ei			;a6e4
	ret			;a6e5
pinta_8x8:
	ld a,(ix+00fh)		;a6e6   ; el numero de su ficha
	and a			;a6e9
	jp nz,pinta_8x8_2		;a6ea
	ld a,(0b225h)		;a6ed   ; la llama tambien parpadea
	inc a			;a6f0
	jp nz,pinta_8x8_2		;a6f1
	ld a,(0a809h)		;a6f4   ; parpadeo de lo invulnerable
	inc a			;a6f7
	bit 1,a		;a6f8   ; dos vueltas si y dos no... pero no guarda la cuenta
	ret z			;a6fa
pinta_8x8_2:
	ld h,(ix+008h)		;a6fb   ; su X en la pantalla; 0xFF, fuera
	ld l,(ix+002h)		;a6fe   ; su Y
	res 0,l		;a701
	call sitio_en_el_bufer		;a703
	ex de,hl			;a706
	ld l,(ix+009h)		;a707   ; su dibujo, parte baja
	ld h,(ix+00ah)		;a70a   ; su dibujo, parte alta
	di			;a70d
	ld (0a72fh),sp		;a70e   ; escribe dentro de la instruccion de 0xA72E
	ld sp,hl			;a712   ; la pila apunta al dibujo
	ex de,hl			;a713
	ld b,004h		;a714   ; cuatro parejas de lineas
pinta_8x8_3:
	pop de			;a716
	ld a,(hl)			;a717   ; lo que hay|quita lo que tapa|pone el dibujo
	and e			;a718
	or d			;a719
	ld (hl),a			;a71a
	ld a,l			;a71b
	add a,020h		;a71c   ; la linea siguiente
	ld l,a			;a71e
	pop de			;a71f
	ld a,(hl)			;a720
	and e			;a721
	or d			;a722
	ld (hl),a			;a723
	ld a,l			;a724
	add a,020h		;a725   ; la linea siguiente
	ld l,a			;a727
	jp nc,pinta_8x8_4		;a728
	inc h			;a72b
pinta_8x8_4:
	djnz pinta_8x8_3		;a72c
	ld sp,00000h		;a72e   ; la pila de antes: la escribe 0xA70E
	ei			;a731
	ret			;a732
pinta_16x8:
	ld h,(ix+008h)		;a733   ; su X en la pantalla; 0xFF, fuera
	ld l,(ix+002h)		;a736   ; su Y
	res 0,l		;a739
	call sitio_en_el_bufer		;a73b
	ex de,hl			;a73e
	ld l,(ix+009h)		;a73f   ; su dibujo, parte baja
	ld h,(ix+00ah)		;a742   ; su dibujo, parte alta
	di			;a745
	ld (0a773h),sp		;a746   ; escribe dentro de la instruccion de 0xA772
	ld sp,hl			;a74a   ; la pila apunta al dibujo
	ex de,hl			;a74b
	ld b,004h		;a74c   ; cuatro parejas de lineas
pinta_16x8_2:
	pop de			;a74e
	ld a,(hl)			;a74f   ; lo que hay|quita lo que tapa|pone el dibujo||la columna siguiente
	and e			;a750
	or d			;a751
	ld (hl),a			;a752
	inc l			;a753
	pop de			;a754
	ld a,(hl)			;a755
	and e			;a756
	or d			;a757
	ld (hl),a			;a758
	ld a,l			;a759
	add a,020h		;a75a   ; la linea siguiente
	ld l,a			;a75c
	pop de			;a75d
	ld a,(hl)			;a75e
	and e			;a75f
	or d			;a760
	ld (hl),a			;a761
	dec l			;a762   ; de derecha a izquierda
	pop de			;a763
	ld a,(hl)			;a764
	and e			;a765
	or d			;a766
	ld (hl),a			;a767
	ld a,l			;a768
	add a,020h		;a769   ; la linea siguiente
	ld l,a			;a76b
	jp nc,pinta_16x8_3		;a76c
	inc h			;a76f
pinta_16x8_3:
	djnz pinta_16x8_2		;a770
	ld sp,00000h		;a772   ; la pila de antes: la escribe 0xA746
	ei			;a775
	ret			;a776
pinta_16x4:
	ld a,(ix+00bh)		;a777   ; su contador
	and a			;a77a
	ret m			;a77b   ; por encima del bufer
	ld h,(ix+008h)		;a77c   ; su X en la pantalla; 0xFF, fuera
	ld l,(ix+002h)		;a77f   ; su Y
	res 0,l		;a782   ; linea par
	call sitio_en_el_bufer		;a784
	ex de,hl			;a787
	ld l,(ix+009h)		;a788   ; su dibujo, parte baja
	ld h,(ix+00ah)		;a78b   ; su dibujo, parte alta
	di			;a78e
	ld (0a7bch),sp		;a78f   ; escribe dentro de la instruccion de 0xA7BB
	ld sp,hl			;a793   ; la pila apunta al dibujo
	ex de,hl			;a794
	ld b,002h		;a795   ; dos parejas de lineas
pinta_16x4_2:
	pop de			;a797
	ld a,(hl)			;a798   ; lo que hay|quita lo que tapa|pone el dibujo||la columna siguiente
	and e			;a799
	or d			;a79a
	ld (hl),a			;a79b
	inc l			;a79c
	pop de			;a79d
	ld a,(hl)			;a79e
	and e			;a79f
	or d			;a7a0
	ld (hl),a			;a7a1
	ld a,l			;a7a2
	add a,020h		;a7a3   ; la linea siguiente
	ld l,a			;a7a5
	pop de			;a7a6
	ld a,(hl)			;a7a7
	and e			;a7a8
	or d			;a7a9
	ld (hl),a			;a7aa
	dec l			;a7ab   ; de derecha a izquierda
	pop de			;a7ac
	ld a,(hl)			;a7ad
	and e			;a7ae
	or d			;a7af
	ld (hl),a			;a7b0
	ld a,l			;a7b1
	add a,020h		;a7b2   ; la linea siguiente
	ld l,a			;a7b4
	jp nc,pinta_16x4_3		;a7b5
	inc h			;a7b8
pinta_16x4_3:
	djnz pinta_16x4_2		;a7b9
	ld sp,00000h		;a7bb   ; la pila de antes: la escribe 0xA78F
	ei			;a7be
	ret			;a7bf

; ----------------------------------------------------------------------
; DATOS cabinas_por_planeta: De Alfard, Zorax y Grisum: distancia entre
;   cabinas (en fichas de 16 bytes) y cuantas, contando la plataforma
;   0xa7c0..0xa7c6  (6 bytes)
DATA_cabinas_por_planeta:
	defb 040h,007h	; a7c0
	defb 030h,009h	; a7c2
	defb 030h,00bh	; a7c4

; ----------------------------------------------------------------------
; DATOS rutinas_por_tipo: Tipos 0 a 23. Del 4 al 6 no se mueven
;   0xa7c6..0xa7f6  (48 bytes)
DATA_rutinas_por_tipo:
	defw 09e5fh,09fd1h,0a063h,0a08ch,00000h,00000h,00000h,0a0f2h	; a7c6
	defw 0a0cfh,0a0f2h,0a0cfh,0a10eh,0a139h,0a18bh,0a1e8h,0a312h	; a7d6
	defw 0a285h,0a25bh,0a2dah,0a312h,0a1e8h,0a285h,0a10eh,0a32fh	; a7e6

; ----------------------------------------------------------------------
; DATOS cuadros_explosion: Los seis cuadros de la explosion
;   0xa7f6..0xa802  (12 bytes)
DATA_cuadros_explosion:
	defw 03d1eh,03d7eh,03ddeh,03e3eh,03e9eh,03efeh	; a7f6

; ----------------------------------------------------------------------
; DATOS variables_1: La X de la pantalla, la espera del disparo, uno que nadie
;   usa, la explosion del tanque, la cuenta de objetos, el color y el parpadeo
;   0xa802..0xa80a  (8 bytes)
DATA_variables_1:
	defw 00000h	; a802
	defb 000h	; a804
	defb 000h	; a805
	defb 000h	; a806
	defb 000h	; a807
	defb 000h	; a808
	defb 000h	; a809

; ----------------------------------------------------------------------
; DATOS onda: Una vuelta de la onda
;   0xa80a..0xa81a  (16 bytes)
DATA_onda:
	defb 0fch,0fdh,0feh,0ffh,000h,001h,002h,003h,004h,003h,002h,001h,000h,0ffh,0feh,0fdh	; a80a  ................

; ----------------------------------------------------------------------
; DATOS velocidades: Las ocho velocidades al azar
;   0xa81a..0xa822  (8 bytes)
DATA_velocidades:
	defb 0fch,0fdh,0feh,0ffh,001h,002h,003h,004h	; a81a  ........

; ----------------------------------------------------------------------
; DATOS escalones_del_salto: Lo que sube o baja en cada escalon del salto; los
;   cuatro ultimos, el rebote
;   0xa822..0xa831  (15 bytes)
DATA_escalones_del_salto:
	defb 0fbh,0fch,0fdh,0feh,0ffh,000h,001h,002h,003h,004h,005h,0ffh,000h,001h,000h	; a822  ...............

; ----------------------------------------------------------------------
; DATOS velocidad: La velocidad del tanque partida por dos
;   0xa831..0xa832  (1 bytes)
DATA_velocidad:
	defb 000h	; a831

; ----------------------------------------------------------------------
; DATOS dibujos_llama: Los de la llama: a la derecha y a la izquierda, corta y
;   larga
;   0xa832..0xa83a  (8 bytes)
DATA_dibujos_llama:
	defw 024deh,024eeh	; a832
	defw 024feh,0250eh	; a836

; ----------------------------------------------------------------------
; DATOS dibujos_rodar: Los del tanque: cuatro a la derecha y cuatro a la
;   izquierda
;   0xa83a..0xa84a  (16 bytes)
DATA_dibujos_rodar:
	defw 0178eh,017eeh,0184eh,018aeh	; a83a
	defw 0196eh,019ceh,01a2eh,01a8eh	; a842

; ----------------------------------------------------------------------
; DATOS dibujos_por_tipo: Cuatro por tipo, del 3 al 22. Llevan 0x6C0D de mas:
;   las direcciones que tendrian los sprites cargados en 0x839B, no aqui
;   0xa84a..0xa8ea  (160 bytes)
DATA_dibujos_por_tipo:
	defw 0905bh,0907bh,0909bh,090bbh	; a84a
	defw 0875bh,0881bh,088dbh,0899bh	; a852
	defw 08a5bh,08b1bh,08bdbh,08c9bh	; a85a
	defw 08d5bh,08e1bh,08edbh,08f9bh	; a862
	defw 0912bh,0918bh,091ebh,0924bh	; a86a
	defw 092abh,0930bh,0936bh,093cbh	; a872
	defw 0942bh,0948bh,094ebh,0954bh	; a87a
	defw 095abh,0960bh,0966bh,096cbh	; a882
	defw 0972bh,0978bh,097ebh,0984bh	; a88a
	defw 098abh,0990bh,0996bh,099cbh	; a892
	defw 09a2bh,09a8bh,09aebh,09b4bh	; a89a
	defw 09babh,09c0bh,09c6bh,09ccbh	; a8a2
	defw 09d2bh,09d8bh,09debh,09e4bh	; a8aa
	defw 09eabh,09f0bh,09f6bh,09fcbh	; a8b2
	defw 0a02bh,0a08bh,0a0ebh,0a14bh	; a8ba
	defw 0a1abh,0a20bh,0a26bh,0a2cbh	; a8c2
	defw 0a32bh,0a38bh,0a3ebh,0a44bh	; a8ca
	defw 0a4abh,0a50bh,0a56bh,0a5cbh	; a8d2
	defw 0a62bh,0a68bh,0a6ebh,0a74bh	; a8da
	defw 0a7abh,0a80bh,0a86bh,0a8cbh	; a8e2

; ----------------------------------------------------------------------
; DATOS fichas: Trece fichas de 16 bytes: la llama, tres disparos, tres balas,
;   el tanque y cinco enemigos
;   0xa8ea..0xa9ba  (208 bytes)
DATA_fichas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a90a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a91a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a92a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a93a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a94a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a95a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a96a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a97a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a98a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a99a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9aa  ................

; ----------------------------------------------------------------------
; DATOS fichas_cascotes: Cinco cascotes
;   0xa9ba..0xaa0a  (80 bytes)
DATA_fichas_cascotes:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9fa  ................

; ----------------------------------------------------------------------
; DATOS fichas_de_sobra: Sitio para tres mas, que nadie usa
;   0xaa0a..0xaa3a  (48 bytes)
DATA_fichas_de_sobra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa2a  ................

; ======================================================================
; CODIGO 0xaa3a..0xab4f  (277 bytes)
; ======================================================================


prepara_los_cascotes:
	ld b,005h		;aa3a   ; cinco cascotes
	ld de,00010h		;aa3c   ; 16 bytes por ficha
	ld ix,0a9bah		;aa3f   ; el primer cascote
prepara_los_cascotes_2:
	ld (ix+00fh),0ffh		;aa43   ; numero 0xFF: cascote
	add ix,de		;aa47   ; la ficha siguiente
	djnz prepara_los_cascotes_2		;aa49
	ret			;aa4b
suelta_cascotes:		; Los cinco, desde donde esta la ficha IX
	ld a,(ix+008h)		;aa4c   ; su X en la pantalla; 0xFF, fuera
	inc a			;aa4f   ; fuera de la pantalla
	ret z			;aa50   ; no se ve: nada
	push ix		;aa51
	pop iy		;aa53
	ld ix,0a9bah		;aa55   ; el primer cascote
	ld de,00010h		;aa59   ; 16 bytes por ficha
	ld b,005h		;aa5c   ; cinco cascotes
	ld hl,0ab4fh		;aa5e   ; las velocidades de los cinco cascotes
suelta_cascotes_2:
	call un_cascote		;aa61
	add ix,de		;aa64   ; la ficha siguiente
	djnz suelta_cascotes_2		;aa66
	push iy		;aa68
	pop ix		;aa6a
	ret			;aa6c
un_cascote:
	ld a,(iy+002h)		;aa6d   ; su Y
	add a,00ch		;aa70   ; desde su centro
	ld (ix+002h),a		;aa72   ; su Y
	push hl			;aa75
	push de			;aa76
	ld h,(iy+001h)		;aa77   ; su X en el planeta, parte alta
	ld l,(iy+000h)		;aa7a   ; su X en el planeta, parte baja
	ld de,00007h		;aa7d   ; y siete puntos a la derecha
	add hl,de			;aa80
	ld (ix+000h),l		;aa81   ; su X en el planeta, parte baja
	ld (ix+001h),h		;aa84   ; su velocidad, de 0xAB4F
	pop de			;aa87
	pop hl			;aa88
	ld a,(hl)			;aa89   ; en horizontal
	ld (ix+003h),a		;aa8a   ; lo que avanza en X
	inc hl			;aa8d
	ld a,(hl)			;aa8e   ; en vertical
	ld (ix+004h),a		;aa8f   ; lo que avanza en Y
	ld (ix+005h),0ffh		;aa92   ; 0xFF: esta; 0: no
	ld (ix+00ch),000h		;aa96   ; su otro contador
	inc hl			;aa9a
	ret			;aa9b
mueve_los_cascotes:
	call mueve_los_cascotes_2		;aa9c
	jp sitio_de_los_cascotes		;aa9f
dibujo_de_los_cascotes:
	ld ix,0a9bah		;aaa2   ; el primer cascote
	ld b,005h		;aaa6
	ld de,00010h		;aaa8   ; 16 bytes por ficha
dibujo_de_los_cascotes_2:
	exx			;aaab
	call dibujo_de_un_cascote		;aaac
	exx			;aaaf
	add ix,de		;aab0   ; la ficha siguiente
	djnz dibujo_de_los_cascotes_2		;aab2
	ret			;aab4
dibujo_de_un_cascote:
	ld a,(ix+005h)		;aab5   ; 0xFF: esta; 0: no
	and a			;aab8   ; no esta
	ret z			;aab9
	ld a,(ix+008h)		;aaba   ; su X en la pantalla; 0xFF, fuera
	and 006h		;aabd   ; segun la X, ya corrido
	ld l,a			;aabf   ; dos bytes por dibujo
	ld h,000h		;aac0
	ld de,0ab6eh		;aac2   ; los cuatro dibujos del cascote
	add hl,de			;aac5
	ld a,(hl)			;aac6   ; dos bytes por dibujo
	ld (ix+009h),a		;aac7   ; su dibujo, parte baja
	inc hl			;aaca
	ld a,(hl)			;aacb
	ld (ix+00ah),a		;aacc   ; su dibujo, parte alta
	ret			;aacf
mueve_los_cascotes_2:
	ld ix,0a9bah		;aad0   ; el primer cascote
	ld de,00010h		;aad4   ; 16 bytes por ficha
	ld b,005h		;aad7   ; cinco cascotes
mueve_los_cascotes_3:
	exx			;aad9
	call mueve_un_cascote		;aada
	exx			;aadd
	add ix,de		;aade   ; la ficha siguiente
	djnz mueve_los_cascotes_3		;aae0
	ret			;aae2
mueve_un_cascote:
	ld a,(ix+005h)		;aae3   ; 0xFF: esta; 0: no
	and a			;aae6   ; no esta
	ret z			;aae7
	ld a,(ix+004h)		;aae8   ; lo que avanza en Y
	add a,(ix+002h)		;aaeb   ; su Y
	ld c,a			;aaee
	ld a,(ix+00ch)		;aaef   ; su otro contador
	srl a		;aaf2   ; la caida, de 0xAB59: cada dos vueltas, un escalon
	ld e,a			;aaf4   ; el escalon
	ld d,000h		;aaf5
	ld hl,0ab59h		;aaf7   ; la caida de los cascotes
	add hl,de			;aafa
	ld a,(hl)			;aafb   ; lo que cae
	add a,c			;aafc
	ld (ix+002h),a		;aafd   ; su Y
	ld a,(ix+003h)		;ab00   ; y su velocidad
	call suma_a_la_x		;ab03
	ld (ix+00bh),000h		;ab06   ; su contador
	ld a,(ix+00ch)		;ab0a   ; su otro contador
	cp 017h		;ab0d   ; para el escalon 23, a esperar el suelo
	jp z,mueve_un_cascote_2		;ab0f   ; llega al ultimo escalon
	cp 029h		;ab12   ; 41 vueltas y desaparece
	jp z,cascote_fuera		;ab14   ; 41 vueltas: desaparece
	inc (ix+00ch)		;ab17   ; su otro contador
mueve_un_cascote_2:
	ld a,(ix+002h)		;ab1a   ; su Y
	cp 040h		;ab1d   ; el techo
	jp c,cascote_escondido		;ab1f   ; se ha salido por arriba: no se pinta
	cp 08dh		;ab22   ; el suelo
	ret c			;ab24   ; aun no ha llegado al suelo
	ld (ix+00ch),018h		;ab25   ; un botecito
	ld (ix+002h),08ch		;ab29   ; su Y
	ld (ix+004h),000h		;ab2d   ; lo que avanza en Y
	ret			;ab31
cascote_fuera:
	ld (ix+005h),000h		;ab32   ; 0xFF: esta; 0: no
	ret			;ab36
cascote_escondido:
	ld (ix+00bh),0ffh		;ab37   ; su contador
	ret			;ab3b
sitio_de_los_cascotes:
	ld b,005h		;ab3c   ; cinco cascotes
	ld ix,0a9bah		;ab3e   ; el primer cascote
	ld de,00010h		;ab42   ; 16 bytes por ficha
sitio_de_los_cascotes_2:
	exx			;ab45
	call sitio_de_una		;ab46
	exx			;ab49
	add ix,de		;ab4a   ; la ficha siguiente
	djnz sitio_de_los_cascotes_2		;ab4c
	ret			;ab4e

; ----------------------------------------------------------------------
; DATOS velocidad_cascotes: Velocidad en X y en Y de cada uno
;   0xab4f..0xab59  (10 bytes)
DATA_velocidad_cascotes:
	defb 000h,0fdh	; ab4f
	defb 002h,0feh	; ab51
	defb 003h,000h	; ab53
	defb 0fdh,000h	; ab55
	defb 0feh,0feh	; ab57

; ----------------------------------------------------------------------
; DATOS caida: Lo que caen los cascotes; desde 0xAB5D, tambien los enemigos
;   que se hunden
;   0xab59..0xab6e  (21 bytes)
DATA_caida:
	defb 0fch,0fdh,0feh,0ffh,000h,001h,002h,003h,004h,005h,006h,007h,0feh,0ffh,000h,001h,002h,0ffh,000h,001h,000h	; ab59  .....................

; ----------------------------------------------------------------------
; DATOS dibujos_cascote: Sus cuatro dibujos
;   0xab6e..0xab76  (8 bytes)
DATA_dibujos_cascote:
	defw 0ab76h,0ab86h,0ab96h,0aba6h	; ab6e  -> DATA_cascote 0xab86 0xab96 0xaba6

; ----------------------------------------------------------------------
; DATOS cascote: El cascote, 16x4, corrido 0, 2, 4 y 6 puntos: mascara y
;   dibujo
;   0xab76..0xabb6  (64 bytes)
DATA_cascote:
	defb 00fh,000h,0ffh,000h,0ffh,000h,00fh,060h,00fh,060h,0ffh,000h,0ffh,000h,00fh,000h	; ab76  .......`.`......
	defb 0c3h,000h,0ffh,000h,0ffh,000h,0c3h,018h,0c3h,018h,0ffh,000h,0ffh,000h,0c3h,000h	; ab86  ................
	defb 0f0h,000h,0ffh,000h,0ffh,000h,0f0h,006h,0f0h,006h,0ffh,000h,0ffh,000h,0f0h,000h	; ab96  ................
	defb 0fch,000h,03fh,000h,03fh,080h,0fch,001h,0fch,001h,03fh,080h,03fh,000h,0fch,000h	; aba6  ..?.?.....?.?...

; ----------------------------------------------------------------------
; DATOS nacen_objetos: Donde nacen los objetos: energia, reloj, cilindro y
;   ayuda
;   0xabb6..0xabbe  (8 bytes)
DATA_nacen_objetos:
	defw 0aea4h,0aeafh,0aeb6h,0aed9h	; abb6  -> nace_energia nace_reloj nace_cilindro nace_ayuda

; ----------------------------------------------------------------------
; DATOS nacen_enemigos: Los cuatro enemigos del planeta: 0xC118, 0xC150 y
;   0xC188 los copian de los tres siguientes
;   0xabbe..0xabc6  (8 bytes)
DATA_nacen_enemigos:
	defw 00000h,00000h,00000h,00000h	; abbe

; ----------------------------------------------------------------------
; DATOS enemigos_alfard: Alfard: tipos 15, 16, 17 y 18
;   0xabc6..0xabce  (8 bytes)
DATA_enemigos_alfard:
	defw 0afb4h,0af81h,0af73h,0af9fh	; abc6  -> nace_tipo_15 nace_tipo_16 nace_tipo_17 nace_tipo_18

; ----------------------------------------------------------------------
; DATOS enemigos_zorax: Zorax: tipos 11, 12, 13 y 14
;   0xabce..0xabd6  (8 bytes)
DATA_enemigos_zorax:
	defw 0aefdh,0af10h,0af3ch,0af59h	; abce  -> nace_tipo_11 nace_tipo_12 nace_tipo_13 nace_tipo_14

; ----------------------------------------------------------------------
; DATOS enemigos_grisum: Grisum: tipos 19, 20, 21 y 22
;   0xabd6..0xabde  (8 bytes)
DATA_enemigos_grisum:
	defw 0afcah,0afd4h,0afdbh,0afedh	; abd6  -> nace_tipo_19 nace_tipo_20 nace_tipo_21 nace_tipo_22

; ----------------------------------------------------------------------
; DATOS da_cada_objeto: Lo que hace cada objeto al recogerla
;   0xabde..0xabe6  (8 bytes)
DATA_da_cada_objeto:
	defw 0b030h,0b049h,0b055h,0b07fh	; abde  -> recoge_energia recoge_reloj recoge_cilindro recoge_ayuda

; ======================================================================
; CODIGO 0xabe6..0xad17  (305 bytes)
; ======================================================================


balas_contra_el_tanque:
	ld a,(0b225h)		;abe6   ; 0xFF: invulnerable
	inc a			;abe9
	ret z			;abea   ; invulnerable
	ld a,(0a806h)		;abeb   ; vueltas que le quedan a la explosion del tanque; 0, vivo
	and a			;abee   ; explotando no se choca
	ret nz			;abef   ; explotando
	ld iy,0a95ah		;abf0   ; la X del tanque en el planeta
	ld ix,0a92ah		;abf4   ; la ficha 4: la primera bala
	ld de,00010h		;abf8   ; 16 bytes por ficha
	ld b,003h		;abfb   ; tres balas
balas_contra_el_tanque_2:
	exx			;abfd
	call bala_contra_el_tanque		;abfe
	exx			;ac01
	add ix,de		;ac02   ; la ficha siguiente
	djnz balas_contra_el_tanque_2		;ac04
	ret			;ac06
bala_contra_el_tanque:
	ld a,(ix+005h)		;ac07   ; 0xFF: esta; 0: no
	and a			;ac0a   ; no hay bala
	ret z			;ac0b
	ld a,(ix+002h)		;ac0c   ; su Y
	add a,004h		;ac0f   ; 4 por debajo
	cp (iy+002h)		;ac11   ; su Y
	ret c			;ac14   ; pasa por encima
	sub 014h		;ac15   ; 16 por encima
	cp (iy+002h)		;ac17   ; su Y
	ret nc			;ac1a   ; pasa por debajo
	ld a,(ix+008h)		;ac1b   ; su X en la pantalla; 0xFF, fuera
	cp 064h		;ac1e   ; a su altura en X, entre 100 y 123
	ret c			;ac20   ; aun no ha llegado
	cp 07ch		;ac21   ; 124: ya ha pasado
	ret nc			;ac23   ; ya ha pasado
	ld a,(0b3ceh)		;ac24   ; un punto de energia menos
	inc a			;ac27
	ld (0b3ceh),a		;ac28   ; guarda la energia que queda por quitar
	ld (ix+005h),000h		;ac2b   ; 0xFF: esta; 0: no
	ld e,003h		;ac2f   ; efecto 3: dano
	call suena		;ac31
	jp suelta_cascotes		;ac34   ; y saltan cascotes
enemigos_contra_el_tanque:
	ld iy,0a95ah		;ac37   ; la X del tanque en el planeta
	ld ix,0a96ah		;ac3b   ; cinco enemigos
	ld b,005h		;ac3f   ; cinco enemigos
	ld de,00010h		;ac41   ; 16 bytes por ficha
enemigos_contra_el_tanque_2:
	exx			;ac44
	call enemigo_contra_el_tanque		;ac45
	exx			;ac48
	add ix,de		;ac49   ; la ficha siguiente
	djnz enemigos_contra_el_tanque_2		;ac4b
	ret			;ac4d
enemigo_contra_el_tanque:
	ld a,(ix+005h)		;ac4e   ; 0xFF: esta; 0: no
	and a			;ac51   ; no esta
	ret z			;ac52
	ld a,(ix+006h)		;ac53   ; su tipo
	cp 017h		;ac56   ; una explosion no hace dano
	ret z			;ac58
	ld a,(ix+002h)		;ac59   ; su Y
	add a,00ch		;ac5c   ; 12 por debajo
	cp (iy+002h)		;ac5e   ; su Y
	ret c			;ac61   ; pasa por encima
	sub 018h		;ac62   ; 12 por encima
	cp (iy+002h)		;ac64   ; su Y
	ret nc			;ac67   ; pasa por debajo
	ld a,(ix+008h)		;ac68   ; su X en la pantalla; 0xFF, fuera
	cp 05ch		;ac6b   ; entre 92 y 123
	ret c			;ac6d   ; a la izquierda
	cp 07ch		;ac6e   ; 124: ya ha pasado
	ret nc			;ac70   ; a la derecha
	ld a,(ix+006h)		;ac71   ; su tipo
	sub 007h		;ac74   ; tipos 7 a 10
	cp 004h		;ac76   ; de 7 a 10
	jp c,recoge_objeto		;ac78   ; es un objeto: se recoge
	ld a,(0b225h)		;ac7b   ; invulnerable: los atraviesa
	inc a			;ac7e
	ret z			;ac7f
	ld a,(0a806h)		;ac80   ; vueltas que le quedan a la explosion del tanque; 0, vivo
	and a			;ac83   ; ya esta explotando
	ret nz			;ac84
	ld a,(0b3ceh)		;ac85   ; un punto de energia menos
	inc a			;ac88   ; un punto mas que quitar
	ld (0b3ceh),a		;ac89   ; guarda la energia que queda por quitar
	push iy		;ac8c
	call suelta_cascotes		;ac8e
	ld e,003h		;ac91   ; efecto 3: dano
	call suena		;ac93
	pop iy		;ac96
	jp nace_otro		;ac98   ; y en su sitio nace otro
disparos_contra_los_enemigos:
	ld iy,0a8fah		;ac9b   ; tres disparos
	ld b,003h		;ac9f   ; tres disparos
	ld de,00010h		;aca1   ; 16 bytes por ficha
disparos_contra_los_enemigos_2:
	push bc			;aca4
	push de			;aca5
	call un_disparo_contra_todos		;aca6
	pop de			;aca9
	pop bc			;acaa
	add iy,de		;acab   ; la ficha siguiente
	djnz disparos_contra_los_enemigos_2		;acad
	ret			;acaf
un_disparo_contra_todos:
	ld ix,0a96ah		;acb0   ; la ficha 8: el primer enemigo
	ld de,00010h		;acb4   ; 16 bytes por ficha
	ld b,005h		;acb7   ; cinco enemigos
un_disparo_contra_todos_2:
	exx			;acb9
	call disparo_contra_enemigo		;acba
	exx			;acbd
	add ix,de		;acbe   ; la ficha siguiente
	djnz un_disparo_contra_todos_2		;acc0
	ret			;acc2
disparo_contra_enemigo:
	ld a,(ix+005h)		;acc3   ; 0xFF: esta; 0: no
	and a			;acc6   ; no esta
	ret z			;acc7
	ld a,(ix+006h)		;acc8   ; su tipo
	cp 017h		;accb   ; ya esta estallando
	ret z			;accd
	ld a,(iy+005h)		;acce   ; 0xFF: esta; 0: no
	and a			;acd1   ; el disparo no esta en vuelo
	ret z			;acd2
	ld a,(ix+002h)		;acd3   ; su Y
	add a,00ch		;acd6   ; doce puntos de margen
	cp (iy+002h)		;acd8   ; 12 por debajo
	ret c			;acdb   ; pasa por encima
	sub 010h		;acdc   ; 4 por encima
	cp (iy+002h)		;acde   ; su Y
	ret nc			;ace1   ; pasa por debajo
	ld a,(ix+008h)		;ace2   ; su X en la pantalla; 0xFF, fuera
	add a,00ch		;ace5   ; 12 a la derecha
	cp (iy+008h)		;ace7   ; su X en la pantalla; 0xFF, fuera
	ret c			;acea   ; pasa por la derecha
	sub 010h		;aceb
	cp (iy+008h)		;aced   ; 4 a la izquierda
	ret nc			;acf0   ; aun no ha llegado
	ld a,(ix+006h)		;acf1   ; su tipo
	sub 00bh		;acf4   ; los tipos 7 a 10 son objetos
	ret m			;acf6   ; a esos no les hace nada
	ld e,a			;acf7   ; desde el tipo 11
	ld d,000h		;acf8
	ld hl,0ad17h		;acfa   ; los puntos de cada tipo
	add hl,de			;acfd   ; sus puntos
	ld l,(hl)			;acfe   ; de 10 a 120
	ld h,000h		;acff
	ld (iy+005h),000h		;ad01   ; el disparo se gasta
	push iy		;ad05
	call suma_puntos		;ad07
	call suelta_cascotes		;ad0a
	ld e,004h		;ad0d   ; efecto 4: enemigo destruido e inicial puesta
	call suena		;ad0f
	pop iy		;ad12
	jp nace_otro		;ad14   ; y en su sitio nace otro

; ----------------------------------------------------------------------
; DATOS puntos_por_tipo: Lo que da cada enemigo, del tipo 11 al 22
;   0xad17..0xad23  (12 bytes)
DATA_puntos_por_tipo:
	defb 032h,03ch,046h,050h	; ad17
	defb 00ah,014h,01eh,028h	; ad1b
	defb 05ah,064h,06eh,078h	; ad1f

; ======================================================================
; CODIGO 0xad23..0xaed5  (434 bytes)
; ======================================================================


el_tanque_y_lo_fijo:		; Piedras, cabinas y la plataforma se pisan y frenan
	ld iy,0a95ah		;ad23   ; la X del tanque en el planeta
	call la_cosa_fija_de_delante		;ad27
	xor a			;ad2a   ; de momento, ni una cosa ni otra
	ld (0b0a4h),a		;ad2b   ; guarda 0xFF: el tanque esta delante de una cabina
	ld (0b0a3h),a		;ad2e   ; guarda 0xFF: el tanque esta encima de la plataforma
	ld a,(ix+006h)		;ad31   ; su tipo
	cp 004h		;ad34   ; una cabina
	jp z,delante_de_la_cabina		;ad36   ; una cabina: solo se pisa el techo, y se entra
	call pisa_lo_fijo		;ad39
	call da_con_la_cabeza		;ad3c
	jp tropieza_con_lo_fijo		;ad3f
pisa_lo_fijo:
	ld a,(ix+008h)		;ad42   ; su X en la pantalla; 0xFF, fuera
	inc a			;ad45   ; fuera de la pantalla
	ret z			;ad46
	ld a,(iy+00bh)		;ad47   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	cp 014h		;ad4a   ; subiendo no se posa
	ret c			;ad4c
	ld a,(ix+002h)		;ad4d   ; la altura del techo, con 16 puntos de margen
	sub 008h		;ad50   ; ocho puntos por encima
	cp (iy+002h)		;ad52   ; su Y
	ret c			;ad55   ; esta mas abajo
	sub 008h		;ad56   ; y otros ocho de margen
	cp (iy+002h)		;ad58   ; su Y
	ret nc			;ad5b   ; esta mas arriba
	ld a,(ix+008h)		;ad5c   ; su X en la pantalla; 0xFF, fuera
	cp 054h		;ad5f   ; entre 84 y 123
	ret c			;ad61   ; a la izquierda
	cp 07ch		;ad62   ; 124: ya la ha pasado
	ret nc			;ad64   ; a la derecha
	ld a,(iy+00bh)		;ad65   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	cp 02ch		;ad68   ; al empezar el rebote
	ret nc			;ad6a   ; rebotando
	cp 01ch		;ad6b   ; encogido o cayendo de lado
	ret z			;ad6d   ; ya cayendo de un borde
	ld (iy+00bh),0ffh		;ad6e   ; de pie
	ld a,(ix+002h)		;ad72   ; su Y
	sub 010h		;ad75   ; encima
	ld (iy+002h),a		;ad77   ; su Y
	ld a,(ix+006h)		;ad7a   ; su tipo
	cp 005h		;ad7d   ; la plataforma
	ret nz			;ad7f   ; una piedra
	ld a,0ffh		;ad80   ; desde aqui, abajo despega
	ld (0b0a3h),a		;ad82   ; esta en la plataforma
	ret			;ad85
tropieza_con_lo_fijo:		; De lado: rebota
	ld a,(ix+008h)		;ad86   ; su X en la pantalla; 0xFF, fuera
	inc a			;ad89   ; fuera de la pantalla
	ret z			;ad8a
	ld a,(ix+002h)		;ad8b   ; su Y
	add a,014h		;ad8e   ; 20 por debajo
	cp (iy+002h)		;ad90   ; esta mas abajo
	ret c			;ad93   ; 12 por encima
	sub 020h		;ad94   ; doce por encima
	cp (iy+002h)		;ad96   ; su Y
	ret nc			;ad99   ; esta mas arriba
	ld a,(ix+008h)		;ad9a   ; su X en la pantalla; 0xFF, fuera
	cp 054h		;ad9d   ; a la izquierda
	ret c			;ad9f
	cp 07ch		;ada0
	ret nc			;ada2   ; a la derecha
	push iy		;ada3
	ld e,006h		;ada5   ; efecto 6: tropezon
	call suena		;ada7
	pop iy		;adaa
	ld a,(iy+003h)		;adac   ; lo que avanza en X
	neg		;adaf   ; sale hacia atras
	ld (iy+003h),a		;adb1   ; lo que avanza en X
	ret m			;adb4   ; iba a la derecha: ahora, a la izquierda
	add a,004h		;adb5   ; con un empujon
	ld (iy+003h),a		;adb7   ; lo que avanza en X
	ret			;adba
da_con_la_cabeza:		; Subiendo por debajo: a caer
	ld a,(ix+008h)		;adbb   ; su X en la pantalla; 0xFF, fuera
	inc a			;adbe   ; fuera de la pantalla
	ret z			;adbf
	ld a,(iy+00bh)		;adc0   ; su altura: 0xFF, en el suelo; hasta 0x15 sube y despues cae; 0x18, cae
	cp 014h		;adc3   ; solo subiendo
	ret nc			;adc5   ; no sube
	ld a,(ix+002h)		;adc6   ; su Y
	add a,018h		;adc9   ; 24 por debajo
	cp (iy+002h)		;adcb   ; su Y
	ret c			;adce   ; esta mas abajo
	sub 010h		;adcf   ; de 8 a 24
	cp (iy+002h)		;add1   ; su Y
	ret nc			;add4   ; esta mas arriba
	ld a,(ix+008h)		;add5   ; su X en la pantalla; 0xFF, fuera
	cp 054h		;add8   ; entre 84 y 123
	ret c			;adda   ; a la izquierda
	cp 07ch		;addb   ; 124: ya la ha pasado
	ret nc			;addd   ; a la derecha
	ld (iy+00bh),018h		;adde   ; empieza a caer
	ld a,(ix+002h)		;ade2   ; su Y
	add a,018h		;ade5   ; lo pone justo debajo
	ld (iy+002h),a		;ade7   ; su Y
	ret			;adea
delante_de_la_cabina:
	call pisa_lo_fijo		;adeb
	ld a,(ix+008h)		;adee   ; su X en la pantalla; 0xFF, fuera
	inc a			;adf1   ; fuera de la pantalla
	ret z			;adf2
	ld a,(iy+002h)		;adf3   ; su Y
	cp 07ch		;adf6   ; tiene que estar en el suelo
	ret c			;adf8   ; en el aire
	ld a,(iy+008h)		;adf9   ; su X en la pantalla; 0xFF, fuera
	sub 00ch		;adfc   ; doce puntos antes
	cp (ix+008h)		;adfe   ; 12 puntos a cada lado
	ret nc			;ae01   ; a su izquierda
	add a,010h		;ae02   ; cuatro despues
	cp (ix+008h)		;ae04   ; su X en la pantalla; 0xFF, fuera
	ret c			;ae07   ; a su derecha
	ld a,0ffh		;ae08   ; puede entrar
	ld (0b0a4h),a		;ae0a   ; guarda 0xFF: el tanque esta delante de una cabina
	ret			;ae0d

; ----------------------------------------------------------------------
; ===== NACE UN ENEMIGO O UNA OBJETO =====
; Hay cinco sitios y siempre estan llenos: cuando algo muere, se recoge o queda a mas de 512 puntos, en su lugar nace otra cosa. No hay que
; matar a nadie para acabar el planeta. Los objetos solo salen en el segundo sitio.
; ----------------------------------------------------------------------
nace_otro:
	ld a,(ix+00fh)		;ae0e   ; el numero de su ficha
	cp 00dh		;ae11   ; un cascote o algo fijo
	jp nc,cascote_quitado		;ae13   ; los cascotes no
	ld a,(ix+006h)		;ae16   ; su tipo
	cp 003h		;ae19   ; las balas no: se quitan
	jp z,bala_quitada		;ae1b   ; una bala
	ld (ix+005h),0ffh		;ae1e   ; 0xFF: esta; 0: no
	call azar		;ae22   ; al azar
	ld c,h			;ae25   ; un numero al azar
	ld b,l			;ae26
	call objeto_o_enemigo		;ae27
	ld a,c			;ae2a   ; otra vez en A
	and 00eh		;ae2b   ; ocho rutinas: cuatro de objetos y cuatro de enemigos
	ld l,a			;ae2d   ; dos bytes por rutina, ocho rutinas
	ld h,000h		;ae2e
	ld de,0abb6h		;ae30   ; la tabla de nacimientos
	add hl,de			;ae33
	ld a,(hl)			;ae34
	inc hl			;ae35   ; la rutina de nacer
	ld h,(hl)			;ae36
	ld l,a			;ae37
	ld c,b			;ae38   ; otro numero al azar en C
	jp (hl)			;ae39   ; y salta
objeto_o_enemigo:		; Bit 3 de C: 1, enemigo; 0, objeto
	ld a,c			;ae3a
	and 006h		;ae3b   ; que objeto seria
	cp 004h		;ae3d   ; los cilindros, siempre que toque
	jp nz,objeto_o_enemigo_2		;ae3f
	jp objeto_o_enemigo_3		;ae42
objeto_o_enemigo_2:		; Los demas, una de cada ocho veces
	ld a,(0a807h)		;ae45   ; cuenta los nacimientos: uno de cada ocho puede ser un objeto
	inc a			;ae48
	and 007h		;ae49   ; una de cada ocho
	ld (0a807h),a		;ae4b   ; guarda cuenta los nacimientos: uno de cada ocho puede ser un objeto
	jp nz,enemigo		;ae4e
objeto_o_enemigo_3:
	ld a,(ix+00fh)		;ae51   ; el numero de su ficha
	res 3,c		;ae54   ; objeto
	cp 009h		;ae56   ; solo la ficha 9, el segundo sitio
	jp nz,enemigo		;ae58
	ld a,c			;ae5b   ; que objeto es
	and 006h		;ae5c
	cp 006h		;ae5e   ; la ayuda
	ret nz			;ae60   ; los otros tres, siempre
	ld hl,(0b222h)		;ae61   ; con una ayuda en marcha no sale otra
	ld a,h			;ae64
	or l			;ae65   ; ninguna en marcha
	ret z			;ae66
enemigo:
	set 3,c		;ae67
	ret			;ae69
bala_quitada:
	ld (ix+005h),000h		;ae6a   ; 0xFF: esta; 0: no
	ret			;ae6e
cascote_quitado:
	ld (ix+008h),0ffh		;ae6f   ; su X en la pantalla; 0xFF, fuera
	pop hl			;ae73   ; vuelve a quien llamo a su rutina
	ret			;ae74
a_un_lado:		; Fuera de la pantalla, por la izquierda o por la derecha
	ld a,(0d485h)		;ae75   ; el azar
	rra			;ae78   ; el bit bajo del azar
	ld hl,0007eh		;ae79   ; a la izquierda
	jp c,a_un_lado_2		;ae7c
	ld hl,00160h		;ae7f   ; a la derecha
a_un_lado_2:
	ld de,(0a802h)		;ae82   ; la X del planeta que cae a la izquierda de la pantalla
	add hl,de			;ae86
	ld (ix+000h),l		;ae87   ; su X en el planeta, parte baja
	ld (ix+001h),h		;ae8a   ; su X en el planeta, parte alta
	ret			;ae8d
en_cualquier_sitio:		; Puede salir delante mismo del tanque
	ld a,(0d485h)		;ae8e   ; el azar
	ld de,(0a802h)		;ae91   ; la X del planeta que cae a la izquierda de la pantalla
	ld hl,0007eh		;ae95   ; dos puntos a la izquierda de la pantalla
	add hl,de			;ae98   ; al azar, 256 puntos
	ld e,a			;ae99
	ld d,000h		;ae9a
	add hl,de			;ae9c
	ld (ix+000h),l		;ae9d   ; su X en el planeta, parte baja
	ld (ix+001h),h		;aea0   ; su X en el planeta, parte alta
	ret			;aea3
nace_energia:		; Tipo 7
	ld (ix+006h),007h		;aea4   ; su tipo
nace_del_suelo:
	ld (ix+002h),090h		;aea8   ; su Y
	jp a_un_lado		;aeac
nace_reloj:		; Tipo 8
	ld (ix+006h),008h		;aeaf   ; su tipo
	jp nace_ondulando		;aeb3
nace_cilindro:		; Tipo 9. Los colores salen por orden: rojo, verde, blanco
	ld (ix+006h),009h		;aeb6   ; su tipo
	ld a,(0a808h)		;aeba   ; el color del ultimo cilindro que ha salido: 0, 1 o 2
	inc a			;aebd   ; el color siguiente
	cp 003h		;aebe   ; tres colores
	jp nz,nace_cilindro_2		;aec0
	xor a			;aec3
nace_cilindro_2:
	ld (0a808h),a		;aec4   ; guarda el color del ultimo cilindro que ha salido: 0, 1 o 2
	ld e,a			;aec7   ; el color
	ld d,000h		;aec8
	ld hl,0aed5h		;aeca   ; los tres colores: 2, 4 y 7
	add hl,de			;aecd
	ld a,(hl)			;aece   ; los numeros de color del Spectrum
	ld (ix+00ch),a		;aecf   ; su otro contador
	jp nace_del_suelo		;aed2

; ----------------------------------------------------------------------
; DATOS colores_de_cilindro: Rojo, verde y blanco, y otra vez blanco
;   0xaed5..0xaed9  (4 bytes)
DATA_colores_de_cilindro:
	defb 002h,004h,007h,007h	; aed5

; ======================================================================
; CODIGO 0xaed9..0xb09c  (451 bytes)
; ======================================================================


nace_ayuda:		; Tipo 10: una de cada cuatro es la invulnerabilidad; las demas, el disparo continuo
	ld (ix+006h),00ah		;aed9   ; su tipo
	ld a,c			;aedd
	and 003h		;aede   ; cuatro posibles
	ld (ix+00ch),a		;aee0   ; su otro contador
nace_ondulando:
	ld (ix+002h),054h		;aee3   ; su Y
	ld a,c			;aee7
	and 010h		;aee8   ; dieciseis pasos de diferencia en la onda
	ld (ix+00bh),a		;aeea   ; su contador
	ld (ix+003h),002h		;aeed   ; dos puntos por vuelta, a un lado o a otro
	rl c		;aef1   ; el bit alto del azar: hacia la derecha
	jp nc,a_un_lado		;aef3
	ld (ix+003h),0feh		;aef6   ; lo que avanza en X
	jp a_un_lado		;aefa
nace_tipo_11:
	ld (ix+006h),00bh		;aefd   ; su tipo
nace_tipo_11_2:
	call nace_corriendo		;af01
	set 3,c		;af04   ; ocho como poco
	ld (ix+00bh),c		;af06   ; lo que espera asomado: 8 vueltas o mas
	ld (ix+002h),090h		;af09   ; su Y
	jp en_cualquier_sitio		;af0d
nace_tipo_12:
	ld (ix+006h),00ch		;af10   ; su tipo
	ld (ix+00ch),000h		;af14   ; su otro contador
	ld (ix+00bh),008h		;af18   ; su contador
	ld a,(ix+00fh)		;af1c   ; la altura depende del sitio: 64, 72, 80, 88 o 96
	sub 008h		;af1f
	sla a		;af21   ; ocho lineas por sitio
	sla a		;af23
	sla a		;af25
	or 040h		;af27   ; desde la linea 64
	ld (ix+002h),a		;af29   ; su Y
	ld (ix+003h),0feh		;af2c   ; lo que avanza en X
	rr c		;af30   ; el bit bajo del azar: hacia la izquierda
	jp nc,a_un_lado		;af32
	ld (ix+003h),002h		;af35   ; lo que avanza en X
	jp a_un_lado		;af39
nace_tipo_13:
	ld (ix+006h),00dh		;af3c   ; su tipo
	call nace_corriendo		;af40
	ld (ix+00bh),0ffh		;af43   ; su contador
	ld a,(ix+003h)		;af47   ; lo que avanza en X
	ld (ix+003h),004h		;af4a   ; lo que avanza en X
	and a			;af4e   ; venia hacia un lado: lo cambia
	jp m,a_un_lado		;af4f   ; sale por un lado y corre hacia el tanque
	ld (ix+003h),0fch		;af52   ; lo que avanza en X
	jp a_un_lado		;af56
nace_tipo_14:
	ld (ix+006h),00eh		;af59   ; su tipo
nace_en_el_aire:
	call nace_corriendo		;af5d
	ld a,c			;af60
	and 03fh		;af61   ; 64 alturas
	add a,048h		;af63   ; entre las lineas 72 y 135
	ld (ix+002h),a		;af65   ; su Y
	ld (ix+003h),000h		;af68   ; lo que avanza en X
	ld (ix+004h),000h		;af6c   ; lo que avanza en Y
	jp a_un_lado		;af70
nace_tipo_17:
	ld (ix+006h),011h		;af73   ; su tipo
	call nace_corriendo		;af77
	ld (ix+00bh),000h		;af7a   ; su contador
	jp a_un_lado		;af7e
nace_tipo_16:
	ld (ix+006h),010h		;af81   ; su tipo
nace_en_el_suelo:
	ld (ix+003h),000h		;af85   ; lo que avanza en X
	ld (ix+002h),080h		;af89   ; su Y
	ld a,c			;af8d
	and 01fh		;af8e   ; hasta 31 vueltas
	ld (ix+00bh),a		;af90   ; su contador
	ld hl,0a29eh		;af93   ; empieza hacia la izquierda
	ld (ix+00ch),l		;af96   ; su otro contador
	ld (ix+00dh),h		;af99   ; su otro contador, parte alta
	jp a_un_lado		;af9c
nace_tipo_18:
	ld (ix+006h),012h		;af9f   ; su tipo
	ld a,c			;afa3
	and 01fh		;afa4   ; hasta 31 vueltas
	ld (ix+00ch),a		;afa6   ; su otro contador
	ld (ix+002h),090h		;afa9   ; su Y
	ld (ix+00bh),000h		;afad   ; su contador
	jp en_cualquier_sitio		;afb1
nace_tipo_15:
	call nace_tipo_16		;afb4
	ld (ix+006h),00fh		;afb7   ; su tipo
nace_botando:
	ld (ix+004h),0feh		;afbb   ; lo que avanza en Y
	ld a,(0d485h)		;afbf   ; 68 o 132
	and 040h		;afc2   ; o 0 o 64
	add a,044h		;afc4
	ld (ix+002h),a		;afc6   ; su Y
	ret			;afc9
nace_tipo_19:
	call nace_tipo_16		;afca
	ld (ix+006h),013h		;afcd   ; su tipo
	jp nace_botando		;afd1
nace_tipo_20:
	ld (ix+006h),014h		;afd4   ; su tipo
	jp nace_en_el_aire		;afd8
nace_tipo_21:
	ld (ix+006h),015h		;afdb   ; su tipo
	call nace_en_el_suelo		;afdf
	ld a,(0d485h)		;afe2   ; el azar
	and 01fh		;afe5   ; entre 0 y 31
	add a,050h		;afe7   ; entre 80 y 111
	ld (ix+002h),a		;afe9   ; su Y
	ret			;afec
nace_tipo_22:
	ld (ix+006h),016h		;afed   ; su tipo
	jp nace_tipo_11_2		;aff1
nace_corriendo:
	ld (ix+002h),080h		;aff4   ; su Y
	ld a,(ix+00fh)		;aff8   ; el numero de su ficha
	ld (ix+00bh),a		;affb   ; su contador
	ld a,c			;affe
	and 007h		;afff   ; ocho velocidades
	ld l,a			;b001   ; de 1 a 4 puntos por vuelta, a un lado o a otro
	ld h,000h		;b002
	ld de,0a81ah		;b004   ; las ocho velocidades al azar
	add hl,de			;b007   ; la que toca
	ld a,(hl)			;b008
	ld (ix+003h),a		;b009   ; lo que avanza en X
	ret			;b00c
recoge_objeto:
	sla a		;b00d   ; A: 0 a 3
	ld l,a			;b00f   ; dos bytes por objeto
	ld h,000h		;b010   ; la rutina de cada una
	ld de,0abdeh		;b012   ; la tabla de lo que da cada objeto
	add hl,de			;b015
	ld a,(hl)			;b016   ; la rutina
	inc hl			;b017
	ld h,(hl)			;b018
	ld l,a			;b019
	push hl			;b01a
	ld hl,0015eh		;b01b   ; 350 puntos
	call suma_puntos		;b01e
	push iy		;b021
	ld e,002h		;b023   ; efecto 2: recoger, elegir planeta y tiempo a puntos
	call suena		;b025
	pop iy		;b028
	pop hl			;b02a
	ld de,0ae0eh		;b02b   ; despues, nace otra cosa en su sitio
	push de			;b02e
	jp (hl)			;b02f   ; y salta
recoge_energia:		; Ocho puntos mas de energia
	ld b,008h		;b030   ; ocho puntos
recoge_energia_2:
	push bc			;b032
	ld a,(0b3cfh)		;b033   ; la energia: 48 como mucho
	cp 030h		;b036   ; llena
	jp z,recoge_energia_3		;b038
	call cambia_un_punto_de_energia		;b03b   ; pinta un punto mas
	ld a,(0b3cfh)		;b03e   ; la energia: 48 como mucho
	inc a			;b041   ; uno mas
	ld (0b3cfh),a		;b042   ; guarda la energia: 48 como mucho
recoge_energia_3:
	pop bc			;b045
	djnz recoge_energia_2		;b046
	ret			;b048
recoge_reloj:		; Si el reloj corre, lo para 750 vueltas
	ld a,(0b312h)		;b049   ; 0: el reloj no corre
	and a			;b04c
	ret z			;b04d   ; aun no corre: no sirve de nada
	ld hl,002eeh		;b04e   ; 750 vueltas
	ld (0b313h),hl		;b051   ; guarda vueltas que el reloj se queda parado
	ret			;b054
recoge_cilindro:
	ld a,(0b09ch)		;b055   ; la ultima ranura ocupada; 0xFF, ninguna
	cp 005h		;b058   ; la sexta
	jp nz,recoge_cilindro_2		;b05a   ; las seis ranuras llenas
	ld hl,0b09eh		;b05d   ; se pierde la primera y las demas se corren
	ld de,0b09dh		;b060   ; las seis ranuras
	ld bc,00005h		;b063   ; cinco bytes
	ldir		;b066
	jp recoge_cilindro_3		;b068   ; una ranura hacia la izquierda
recoge_cilindro_2:
	inc a			;b06b   ; la siguiente libre
	ld (0b09ch),a		;b06c   ; guarda la ultima ranura ocupada; 0xFF, ninguna
recoge_cilindro_3:
	ld e,a			;b06f
	ld d,000h		;b070
	ld iy,0b09dh		;b072   ; las seis ranuras
	add iy,de		;b076   ; su ranura
	ld a,(ix+00ch)		;b078   ; su otro contador
	ld (iy+000h),a		;b07b   ; el color del cilindro: 0, sin cilindro; 1, gastado
	ret			;b07e
recoge_ayuda:
	ld hl,04110h		;b07f   ; el principio de la pantallita
	ld (0b220h),hl		;b082   ; guarda por que linea de la pantallita va el borrado
	ld hl,00300h		;b085   ; 768 vueltas
	ld (0b222h),hl		;b088   ; guarda vueltas que le quedan a la ayuda
	ld a,(ix+00ch)		;b08b   ; su otro contador
	and a			;b08e   ; una de cada cuatro
	ld a,0ffh		;b08f
	jp z,recoge_invulnerable		;b091
	ld (0b224h),a		;b094   ; guarda 0xFF: disparo continuo
	ret			;b097
recoge_invulnerable:
	ld (0b225h),a		;b098   ; guarda 0xFF: invulnerable
	ret			;b09b

; ----------------------------------------------------------------------
; DATOS ultima_ranura: La ultima ranura ocupada
;   0xb09c..0xb09d  (1 bytes)
DATA_ultima_ranura:
	defb 000h	; b09c

; ----------------------------------------------------------------------
; DATOS ranuras: Los seis cilindros que se llevan
;   0xb09d..0xb0a3  (6 bytes)
DATA_ranuras:
	defb 000h,000h,000h,000h,000h,000h	; b09d

; ----------------------------------------------------------------------
; DATOS encima_de: Encima de la plataforma; delante de una cabina
;   0xb0a3..0xb0a5  (2 bytes)
DATA_encima_de:
	defb 000h	; b0a3
	defb 000h	; b0a4

; ======================================================================
; CODIGO 0xb0a5..0xb0ff  (90 bytes)
; ======================================================================


marcador:		; Una vez por vuelta
	call pantallita		;b0a5   ; la pantallita
	call pinta_un_punto		;b0a8   ; una cifra de los puntos
	call quita_energia		;b0ab   ; la energia
	call parpadeos		;b0ae   ; los parpadeos
	call reloj		;b0b1   ; el reloj
	call pinta_velocidad		;b0b4   ; la velocidad
	call aviso_de_cilindro		;b0b7   ; el aviso de cilindro
	call radar		;b0ba   ; el radar
	jp pinta_las_ranuras		;b0bd   ; las ranuras
interrupcion_del_marcador:		; La de la pausa, las cabinas y los menus: una de cada cuatro mueve el marcador
	push af			;b0c0
	in a,(099h)		;b0c1   ; el estado del VDP: apaga su peticion
	and a			;b0c3   ; no viene del VDP
	jp p,interrupcion_del_marcador_2		;b0c4
	ld a,(0b0ffh)		;b0c7   ; cuenta interrupciones de cuatro en cuatro
	inc a			;b0ca
	and 003h		;b0cb   ; una de cada cuatro
	ld (0b0ffh),a		;b0cd   ; guarda cuenta interrupciones de cuatro en cuatro
	jp nz,interrupcion_del_marcador_2		;b0d0
	ex af,af'			;b0d3   ; guarda todos los registros
	push af			;b0d4
	push bc			;b0d5
	push de			;b0d6
	push hl			;b0d7
	push ix		;b0d8
	push iy		;b0da
	call pantallita		;b0dc
	call parpadeos		;b0df
	call reloj		;b0e2
	ld a,(0cd01h)		;b0e5   ; 0xFF: las tres ranuras de la cabina estan completas
	inc a			;b0e8   ; 0xFF: completa
	call z,colores_de_la_completa		;b0e9   ; los colores de la cabina
	ld a,(0d1b5h)		;b0ec   ; 0xFF: los efectos los esta moviendo otro
	and a			;b0ef
	call z,mueve_los_efectos		;b0f0
	pop iy		;b0f3   ; los efectos
	pop ix		;b0f5
	pop hl			;b0f7
	pop de			;b0f8
	pop bc			;b0f9
	pop af			;b0fa
	ex af,af'			;b0fb
interrupcion_del_marcador_2:
	pop af			;b0fc
	ei			;b0fd
	ret			;b0fe

; ----------------------------------------------------------------------
; DATOS cuenta_interrupciones: Una de cada cuatro
;   0xb0ff..0xb100  (1 bytes)
DATA_cuenta_interrupciones:
	defb 000h	; b0ff

; ======================================================================
; CODIGO 0xb100..0xb220  (288 bytes)
; ======================================================================


marcador_a_cero:		; Al empezar la partida
	ld hl,0b57ah		;b100   ; los puntos y su sumando
	ld bc,0000dh		;b103   ; trece bytes
	xor a			;b106
	call rellena		;b107
marcador_del_planeta:		; Al acabar un planeta tambien se entra por aqui: otra vez tres vidas
	call marcador_vacio		;b10a
	call pinta_los_puntos		;b10d
	ld a,003h		;b110   ; tres vidas
	ld (0b3f2h),a		;b112   ; guarda las vidas que quedan
	ld a,001h		;b115   ; empieza como si acabara de explotar: pinta las vidas
	ld (0a806h),a		;b117   ; guarda vueltas que le quedan a la explosion del tanque; 0, vivo
	dec a			;b11a   ; el fondo, quieto
	ld (0a831h),a		;b11b   ; guarda la velocidad del tanque partida por dos
	jp pierde_una_vida		;b11e   ; gasta una y pinta las que quedan
marcador_vacio:
	ld a,0ffh		;b121
	ld (0b09ch),a		;b123   ; las ranuras, vacias
	inc a			;b126   ; a cero
	ld (0b30dh),a		;b127   ; guarda las unidades del reloj, en dieciseisavos de cifra
	ld (0b30eh),a		;b12a   ; guarda las decenas del reloj
	ld (0b30fh),a		;b12d   ; guarda las centenas del reloj
	ld (0b0ffh),a		;b130   ; guarda cuenta interrupciones de cuatro en cuatro
	inc a			;b133   ; 1: ranura sin cilindro
	ld hl,0b09dh		;b134   ; las seis ranuras
	ld bc,00006h		;b137   ; seis ranuras
	call rellena		;b13a
	ld hl,00000h		;b13d   ; ninguna ayuda
	ld (0b222h),hl		;b140   ; sin ayuda
	call energia_llena		;b143   ; energia llena
	call pinta_las_ranuras		;b146
	call reloj		;b149
	ld hl,07590h		;b14c   ; la fila de la velocidad, apagada
	ld b,006h		;b14f   ; seis casillas
marcador_vacio_2:
	ld a,001h		;b151   ; azul, casi negro
	call pinta_un_color		;b153
	djnz marcador_vacio_2		;b156
	ld a,l			;b158
	add a,008h		;b159   ; salta una
	ld l,a			;b15b
	xor a			;b15c
	call pinta_un_color		;b15d   ; el aviso de cilindro, apagado
	jp pinta_los_puntos		;b160
pinta_velocidad:		; Una flecha y hasta cuatro rayas
	ld hl,07590h		;b163   ; fila 21, columna 18
	ld b,006h		;b166   ; seis casillas
pinta_velocidad_2:
	ld a,001h		;b168   ; azul sobre negro: apagada
	call pinta_un_color		;b16a
	djnz pinta_velocidad_2		;b16d
	ld a,(0a831h)		;b16f   ; la velocidad del tanque partida por dos
	ld hl,07590h		;b172   ; la flecha de la izquierda
	and a			;b175   ; cero o positiva: hacia la izquierda
	jp p,pinta_velocidad_3		;b176
	ld hl,075b8h		;b179   ; la de la derecha
	neg		;b17c   ; sin signo
pinta_velocidad_3:
	srl a		;b17e   ; una raya por cada cuatro
	srl a		;b180
	ret z			;b182   ; casi parado: nada
	ld e,a			;b183
	ld a,047h		;b184   ; blanco brillante
	call pinta_un_color		;b186
	ld hl,07598h		;b189   ; las cuatro rayas
	ld a,045h		;b18c   ; celeste brillante
	call pinta_un_color		;b18e
	dec e			;b191
	ret z			;b192   ; una|| otra
	ld a,045h		;b193
	call pinta_un_color		;b195
	dec e			;b198
	ret z			;b199   ; ya estan
	ld a,045h		;b19a
	call pinta_un_color		;b19c
	dec e			;b19f
	ret z			;b1a0
	ld a,045h		;b1a1
	jp pinta_un_color		;b1a3
pantallita:		; Arriba a la izquierda. Sin ayuda en marcha: nieve o el aviso de que hay una ayuda cerca
	ld hl,(0b222h)		;b1a6   ; vueltas que le quedan a la ayuda
	ld a,h			;b1a9
	or l			;b1aa   ; hay ayuda en marcha
	jp nz,pantallita_ayuda		;b1ab
	xor a			;b1ae   ; las ayudas, apagadas
	ld (0b225h),a		;b1af   ; guarda 0xFF: invulnerable
	ld (0b224h),a		;b1b2   ; guarda 0xFF: disparo continuo
	ld iy,0a97ah		;b1b5   ; el segundo sitio, el de los objetos
	ld a,(iy+006h)		;b1b9   ; su tipo
	cp 00ah		;b1bc   ; una ayuda
	jp nz,pantallita_nieve		;b1be   ; no es una ayuda
	ld a,(iy+008h)		;b1c1   ; su X en la pantalla; 0xFF, fuera
	inc a			;b1c4
	jp z,pantallita_nieve		;b1c5   ; no se ve
	ld a,(iy+00ch)		;b1c8   ; su otro contador
	ld h,001h		;b1cb   ; fila 1, columna 2
	ld l,002h		;b1cd
	ld de,0614dh		;b1cf   ; el dibujo de la invulnerabilidad
	and a			;b1d2   ; invulnerable: el primer dibujo
	jp z,pinta_un_dibujo		;b1d3
	ld de,061a0h		;b1d6   ; el del disparo continuo
	and a			;b1d9
	jp pinta_un_dibujo		;b1da
pantallita_nieve:		; Pinta lo que haya en 0x0000-0x1FFF, al azar: la copia de la BIOS y los sprites
	call azar		;b1dd
	ld a,h			;b1e0
	and 01fh		;b1e1   ; una direccion por debajo de 0x2000
	ld h,a			;b1e3
	ld de,04110h		;b1e4   ; la pantallita: fila 1, columna 2
	jp pinta_24x24		;b1e7
pantallita_ayuda:		; Se va borrando: una linea cada 32 vueltas
	ex de,hl			;b1ea
	ld bc,(09798h)		;b1eb   ; la rutina de la interrupcion
	ld hl,0b0c0h		;b1ef
	and a			;b1f2
	sbc hl,bc		;b1f3   ; si es la interrupcion del marcador, no gasta
	ret z			;b1f5   ; en pausa o en una cabina no gasta
	ex de,hl			;b1f6
	dec hl			;b1f7   ; una vuelta menos
	ld (0b222h),hl		;b1f8   ; guarda vueltas que le quedan a la ayuda
	ld a,l			;b1fb
	and 01fh		;b1fc   ; cada 32
	ret nz			;b1fe
	ld hl,(0b220h)		;b1ff   ; solo cada 32
	ld b,003h		;b202   ; tres casillas
pantallita_borra_linea:
	di			;b204
	ld a,l			;b205
	out (099h),a		;b206   ; al VDP, la direccion, parte baja
	ld a,h			;b208
	out (099h),a		;b209   ; la parte alta: para escribir
	xor a			;b20b   ; ocho puntos apagados
	out (098h),a		;b20c   ; a la VRAM
	ei			;b20e
	ld a,l			;b20f
	add a,008h		;b210   ; la casilla de al lado
	ld l,a			;b212   ; la columna siguiente
	djnz pantallita_borra_linea		;b213
	ld a,l			;b215
	sub 018h		;b216   ; vuelve a la primera
	ld l,a			;b218
	call linea_siguiente		;b219   ; la linea siguiente
	ld (0b220h),hl		;b21c   ; guarda por que linea de la pantallita va el borrado
	ret			;b21f

; ----------------------------------------------------------------------
; DATOS ayudas: La linea que se borra, lo que queda, y las dos ayudas
;   0xb220..0xb226  (6 bytes)
DATA_ayudas:
	defw 00000h,00000h	; b220
	defb 000h	; b224
	defb 000h	; b225

; ======================================================================
; CODIGO 0xb226..0xb30d  (231 bytes)
; ======================================================================


pinta_24x24:		; Copia 72 bytes de HL a la VRAM, tres filas de tres casillas
	ld c,003h		;b226   ; tres filas
pinta_24x24_2:
	di			;b228
	ld a,e			;b229
	out (099h),a		;b22a   ; al VDP, la direccion, parte baja
	ld a,d			;b22c
	out (099h),a		;b22d   ; la parte alta: para escribir
	ld b,018h		;b22f   ; 24 bytes
pinta_24x24_3:
	ld a,(hl)			;b231   ; a la pantalla
	inc hl			;b232
	out (098h),a		;b233   ; a la VRAM
	djnz pinta_24x24_3		;b235
	ei			;b237
	inc d			;b238   ; la fila de abajo
	dec c			;b239   ; la fila siguiente
	jp nz,pinta_24x24_2		;b23a
	ret			;b23d

; ----------------------------------------------------------------------
; ===== EL RELOJ =====
; Son tres cifras en un tambor: cada cifra ocupa 16 lineas y gira linea a linea. Cada vuelta baja una linea: 16 vueltas por unidad.
; No corre hasta que se completa la primera cabina (0xCAE0).
; ----------------------------------------------------------------------
reloj:
	ld a,(0b30dh)		;b23e   ; las unidades del reloj, en dieciseisavos de cifra
	and 00fh		;b241   ; a medio girar
	jp nz,reloj_corre		;b243
	ld a,(0b312h)		;b246   ; 0: el reloj no corre
	and a			;b249   ; parado
	jp z,pinta_reloj		;b24a   ; no corre: solo se pinta
	ld hl,(0b313h)		;b24d   ; vueltas que el reloj se queda parado
	ld a,h			;b250
	or l			;b251   ; congelado
	jp z,reloj_corre		;b252   ; no esta congelado
	dec hl			;b255
	ld (0b313h),hl		;b256   ; una vuelta menos
	jp pinta_reloj		;b259
reloj_corre:
	ld hl,0b30dh		;b25c   ; las unidades del reloj, en dieciseisavos de cifra
	ld a,(hl)			;b25f   ; unidades|decenas||centenas
	inc hl			;b260
	or (hl)			;b261
	inc hl			;b262
	or (hl)			;b263
	jp z,se_acabo_el_tiempo		;b264   ; a cero las tres: se acabo el tiempo
	ld a,(0b30dh)		;b267   ; las unidades del reloj, en dieciseisavos de cifra
	dec a			;b26a   ; una linea menos
	cp 0ffh		;b26b   ; pasa de 0 a 9
	jp nz,reloj_corre_2		;b26d   ; gira la cifra de las decenas
	ld a,010h		;b270   ; dieciseis lineas para la otra cifra
	ld (0b310h),a		;b272   ; guarda pasos que le faltan a la cifra de las decenas para acabar de girar
	ld a,09fh		;b275   ; el 9, por su ultima linea
reloj_corre_2:
	ld (0b30dh),a		;b277   ; guarda las unidades del reloj, en dieciseisavos de cifra
	ld a,(0b310h)		;b27a   ; pasos que le faltan a la cifra de las decenas para acabar de girar
	and a			;b27d   ; no le toca girar
	jp z,reloj_corre_4		;b27e
	dec a			;b281   ; una linea menos
	ld (0b310h),a		;b282   ; guarda pasos que le faltan a la cifra de las decenas para acabar de girar
	ld a,(0b30eh)		;b285   ; las decenas del reloj
	dec a			;b288   ; una linea menos
	cp 0ffh		;b289
	jp nz,reloj_corre_3		;b28b   ; pasa de 0 a 9
	ld a,010h		;b28e   ; gira la de las centenas
	ld (0b311h),a		;b290   ; guarda pasos que le faltan a la cifra de las centenas para acabar de girar
	ld a,09fh		;b293   ; el 9, por su ultima linea
reloj_corre_3:
	ld (0b30eh),a		;b295   ; guarda las decenas del reloj
reloj_corre_4:
	ld a,(0b311h)		;b298   ; pasos que le faltan a la cifra de las centenas para acabar de girar
	and a			;b29b   ; no le toca girar
	jp z,pinta_reloj		;b29c
	dec a			;b29f   ; una linea menos
	ld (0b311h),a		;b2a0   ; guarda pasos que le faltan a la cifra de las centenas para acabar de girar
	ld a,(0b30fh)		;b2a3   ; las centenas del reloj
	dec a			;b2a6   ; una linea menos
	cp 0ffh		;b2a7
	jp nz,reloj_corre_5		;b2a9
	ld a,09fh		;b2ac   ; el 9
reloj_corre_5:
	ld (0b30fh),a		;b2ae   ; guarda las centenas del reloj
pinta_reloj:
	ld a,(0b30fh)		;b2b1   ; las centenas del reloj
	and 0f0h		;b2b4   ; la cifra
	ld l,a			;b2b6
	ld h,000h		;b2b7
	ld de,05aa1h		;b2b9   ; el tambor de las cifras
	add hl,de			;b2bc   ; el dibujo de la cifra
	ld a,(0b30fh)		;b2bd   ; las centenas del reloj
	and 00fh		;b2c0   ; la linea por donde va
	ld e,a			;b2c2
	ld d,000h		;b2c3
	add hl,de			;b2c5   ; mas las lineas que lleva giradas
	ld de,05471h		;b2c6   ; fila 20, columna 14
	call pinta_cifra		;b2c9
	ld a,(0b30eh)		;b2cc   ; las decenas del reloj
	and 0f0h		;b2cf   ; la cifra
	ld l,a			;b2d1
	ld h,000h		;b2d2
	ld de,05aa1h		;b2d4   ; el tambor de cifras
	add hl,de			;b2d7
	ld a,(0b30eh)		;b2d8   ; su dibujo
	and 00fh		;b2db   ; lo que lleva girado
	ld e,a			;b2dd
	ld d,000h		;b2de
	add hl,de			;b2e0
	ld de,05479h		;b2e1   ; fila 20, columna 15
	call pinta_cifra		;b2e4
	ld a,(0b30dh)		;b2e7   ; las unidades del reloj, en dieciseisavos de cifra
	and 0f0h		;b2ea   ; la cifra
	ld l,a			;b2ec
	ld h,000h		;b2ed
	ld de,05aa1h		;b2ef   ; el tambor de cifras
	add hl,de			;b2f2
	ld a,(0b30dh)		;b2f3   ; su dibujo
	and 00fh		;b2f6   ; lo que lleva girado
	ld e,a			;b2f8
	ld d,000h		;b2f9
	add hl,de			;b2fb
	ld de,05481h		;b2fc
	call pinta_cifra		;b2ff   ; fila 20, columna 16
	xor a			;b302
	inc a			;b303   ; deja la bandera Z apagada
	ret nz			;b304   ; siempre vuelve por aqui
se_acabo_el_tiempo:		; Ni una vida mas
	ld a,0ffh		;b305   ; -1 vidas
	ld (0b3f2h),a		;b307   ; guarda las vidas que quedan
	jp explota_el_tanque		;b30a

; ----------------------------------------------------------------------
; DATOS variables_reloj: Las tres cifras, lo que les falta por girar, si corre
;   y cuanto queda parado
;   0xb30d..0xb315  (8 bytes)
DATA_variables_reloj:
	defb 000h,000h,000h	; b30d
	defb 000h,000h	; b310
	defb 000h	; b312
	defw 00000h	; b313

; ======================================================================
; CODIGO 0xb315..0xb3ce  (185 bytes)
; ======================================================================


pinta_cifra:		; 14 lineas: siete en una fila y siete en la siguiente
	ld b,007h		;b315   ; siete lineas
	di			;b317
	ld a,e			;b318
	out (099h),a		;b319   ; al VDP, la direccion, parte baja
	ld a,d			;b31b
	out (099h),a		;b31c   ; la parte alta: para escribir
pinta_cifra_2:
	ld a,(hl)			;b31e   ; el dibujo
	out (098h),a		;b31f   ; a la VRAM
	inc hl			;b321   ; la linea de abajo
	djnz pinta_cifra_2		;b322
	inc d			;b324
	dec e			;b325   ; la primera linea de la fila de abajo
	ld a,e			;b326
	out (099h),a		;b327   ; al VDP, la direccion, parte baja
	ld a,d			;b329
	out (099h),a		;b32a   ; la parte alta: para escribir
	ld b,007h		;b32c   ; y otras siete
pinta_cifra_3:
	ld a,(hl)			;b32e
	out (098h),a		;b32f   ; a la VRAM
	inc hl			;b331
	djnz pinta_cifra_3		;b332
	ei			;b334
	ret			;b335
pinta_los_puntos:		; Las seis cifras de una vez
	ld a,006h		;b336   ; seis cifras
pinta_los_puntos_2:
	push af			;b338
	call pinta_un_punto		;b339
	pop af			;b33c
	dec a			;b33d
	jp nz,pinta_los_puntos_2		;b33e
	ret			;b341
pinta_un_punto:		; Una cifra por vuelta
	ld a,(0b586h)		;b342   ; que cifra de los puntos toca pintar
	inc a			;b345   ; la siguiente
	cp 006h		;b346   ; seis cifras
	jp nz,pinta_un_punto_2		;b348
	xor a			;b34b   ; vuelve a la primera
pinta_un_punto_2:
	ld (0b586h),a		;b34c   ; guarda que cifra de los puntos toca pintar
	add a,007h		;b34f   ; desde la columna 7
	sla a		;b351   ; en puntos
	sla a		;b353
	sla a		;b355
	inc a			;b357
	ld e,a			;b358
	ld d,040h		;b359   ; linea 1 de la fila 0
	call dibujo_de_la_cifra		;b35b
	jp pinta_cifra		;b35e
dibujo_de_la_cifra:
	ld a,(0b586h)		;b361   ; que cifra de los puntos toca pintar
	push de			;b364
	ld e,a			;b365   ; la cifra que toca
	ld d,000h		;b366
	ld hl,0b57ah		;b368   ; las seis cifras de los puntos
	add hl,de			;b36b
	ld a,(hl)			;b36c   ; la cifra
dibujo_del_numero_a:		; 16 lineas por cifra
	sla a		;b36d   ; por 16
	sla a		;b36f
	sla a		;b371
	sla a		;b373
	ld e,a			;b375
	ld d,000h		;b376
	ld hl,05aa1h		;b378   ; el tambor de cifras
	add hl,de			;b37b   ; el dibujo
	pop de			;b37c
	ret			;b37d
dibujo_del_numero_a_2:
	push de			;b37e
	jp dibujo_del_numero_a		;b37f
energia_llena:
	ld hl,04338h		;b382   ; fila 3, columna 7
	ld a,02ah		;b385   ; el trozo de barra
	ld c,0ffh		;b387   ; sin cambiar los colores
	ld b,006h		;b389   ; seis trozos: 48 puntos
energia_llena_2:
	push af			;b38b
	push bc			;b38c
	call escribe_una_letra		;b38d
	pop bc			;b390
	pop af			;b391
	djnz energia_llena_2		;b392
	xor a			;b394   ; nada que quitar
	ld (0b3ceh),a		;b395   ; guarda la energia que queda por quitar
	ld a,030h		;b398   ; 48
	ld (0b3cfh),a		;b39a   ; guarda la energia: 48 como mucho
	ret			;b39d
quita_energia:		; Un punto por vuelta, si hay algo que quitar
	ld a,(0b225h)		;b39e   ; 0xFF: invulnerable
	inc a			;b3a1
	ret z			;b3a2   ; invulnerable
	ld a,(0b3ceh)		;b3a3   ; la energia que queda por quitar
	and a			;b3a6   ; no hay dano
	ret z			;b3a7
	dec a			;b3a8   ; uno menos por quitar
	ld (0b3ceh),a		;b3a9   ; guarda la energia que queda por quitar
	ld a,(0b3cfh)		;b3ac   ; la energia: 48 como mucho
	dec a			;b3af   ; un punto de barra menos
	ld (0b3cfh),a		;b3b0   ; guarda la energia: 48 como mucho
	jp m,sin_energia		;b3b3   ; no queda: una vida menos
cambia_un_punto_de_energia:
	add a,038h		;b3b6   ; la X del punto
	ld h,a			;b3b8
	ld l,01ah		;b3b9   ; cuatro lineas, de la 26 a la 29
cambia_un_punto_de_energia_2:
	push hl			;b3bb
	call cambia_un_punto		;b3bc
	pop hl			;b3bf
	inc l			;b3c0   ; la linea siguiente
	ld a,l			;b3c1
	cp 01eh		;b3c2   ; cuatro lineas
	jp nz,cambia_un_punto_de_energia_2		;b3c4
	ret			;b3c7
sin_energia:
	call pierde_una_vida		;b3c8
	jp energia_llena		;b3cb   ; la barra, llena otra vez

; ----------------------------------------------------------------------
; DATOS variables_energia: La que queda por quitar y la que hay
;   0xb3ce..0xb3d0  (2 bytes)
DATA_variables_energia:
	defb 000h	; b3ce
	defb 030h	; b3cf

; ======================================================================
; CODIGO 0xb3d0..0xb3f2  (34 bytes)
; ======================================================================


pierde_una_vida:
	ld a,(0b3f2h)		;b3d0   ; las vidas que quedan
	dec a			;b3d3   ; una menos
	ld (0b3f2h),a		;b3d4   ; guarda las vidas que quedan
	jp m,explota_el_tanque		;b3d7   ; no quedan
	sla a		;b3da   ; 16 lineas por cifra
	sla a		;b3dc   ; por 16
	sla a		;b3de
	sla a		;b3e0
	ld e,a			;b3e2
	ld d,000h		;b3e3
	ld hl,05aa1h		;b3e5   ; el tambor de cifras
	add hl,de			;b3e8   ; el dibujo de la cifra
	ld de,04189h		;b3e9   ; fila 1, columna 17
	call pinta_cifra		;b3ec
	jp explota_el_tanque		;b3ef

; ----------------------------------------------------------------------
; DATOS vidas: Las que quedan
;   0xb3f2..0xb3f3  (1 bytes)
DATA_vidas:
	defb 000h	; b3f2

; ======================================================================
; CODIGO 0xb3f3..0xb474  (129 bytes)
; ======================================================================


fin_de_la_partida:
	halt			;b3f3
	ld hl,00c09h		;b3f4   ; tres lineas de rotulo
	ld de,0b587h		;b3f7   ; GAME  OVER, con espacios alrededor
	ld c,0cfh		;b3fa   ; atributo del Spectrum 0x4F: blanco brillante sobre azul
	call escribe_en		;b3fc
	ld hl,00b09h		;b3ff   ; fila 11
	ld de,0b587h		;b402
	ld c,0c9h		;b405   ; 0x49: azul brillante sobre azul, para las de arriba y abajo
	call escribe_en		;b407
	ld hl,00d09h		;b40a   ; fila 13
	ld de,0b587h		;b40d
	call escribe_en		;b410
	ld hl,0b0c0h		;b413
	ld (09798h),hl		;b416   ; guarda la rutina de la interrupcion
	call espera_a_los_efectos		;b419
	call espera_a_que_suelte		;b41c
	call espera_una_tecla		;b41f
	call cortina		;b422   ; espera una tecla
records_y_menu:		; Tambien al acabar el tercer planeta
	xor a			;b425   ; la cortina
	ld (0b312h),a		;b426   ; guarda 0: el reloj no corre
	ld hl,0b0c0h		;b429
	ld (09798h),hl		;b42c   ; guarda la rutina de la interrupcion
	call records		;b42f   ; la tabla de las mejores marcas
	ld hl,0d18eh		;b432
	ld (09798h),hl		;b435   ; guarda la rutina de la interrupcion
	call guarda_el_marco		;b438   ; guarda el marco como ha quedado
	jp vuelve_al_menu		;b43b
parpadeos:
	ld a,(0b474h)		;b43e   ; el paso del parpadeo del marcador
	inc a			;b441   ; ocho vueltas
	and 007h		;b442
	ld (0b474h),a		;b444   ; ocho pasos
	srl a		;b447   ; dos vueltas por color
	ld l,a			;b449
	ld h,000h		;b44a
	ld de,0b475h		;b44c   ; los colores del parpadeo del marcador
	add hl,de			;b44f   ; el color
	ld a,(hl)			;b450
	ld hl,06378h		;b451   ; fila 3, columna 15
	call pinta_un_color		;b454
	ld a,(0ccfeh)		;b457   ; el parpadeo de la plataforma en el radar; 0xFF, aun no se puede despegar
	and a			;b45a
	ret m			;b45b   ; la plataforma no parpadea hasta que se puede despegar
	ld e,a			;b45c
	ld d,000h		;b45d
	ld hl,0b479h		;b45f   ; su color en cada paso
	add hl,de			;b462   ; el color
	ld a,(hl)			;b463
	ld hl,(0ccfbh)		;b464   ; la casilla de la plataforma en el radar
	call pinta_un_color		;b467
	ld a,(0ccfeh)		;b46a   ; el parpadeo de la plataforma en el radar; 0xFF, aun no se puede despegar
	inc a			;b46d
	and 007h		;b46e   ; ocho vueltas
	ld (0ccfeh),a		;b470   ; guarda el parpadeo de la plataforma en el radar; 0xFF, aun no se puede despegar
	ret			;b473

; ----------------------------------------------------------------------
; DATOS paso_parpadeo: Por donde va el parpadeo del marcador
;   0xb474..0xb475  (1 bytes)
DATA_paso_parpadeo:
	defb 000h	; b474

; ----------------------------------------------------------------------
; DATOS colores_marcador: Los cuatro colores del adorno del marcador
;   0xb475..0xb479  (4 bytes)
DATA_colores_marcador:
	defb 047h,017h,057h,017h	; b475

; ----------------------------------------------------------------------
; DATOS colores_plataforma: Los ocho colores de la plataforma en el radar
;   0xb479..0xb481  (8 bytes)
DATA_colores_plataforma:
	defb 000h,001h,005h,045h,047h,045h,005h,001h	; b479  ...EGE..

; ----------------------------------------------------------------------
; DATOS resto_colores: Cinco bytes que nadie lee
;   0xb481..0xb486  (5 bytes)
DATA_resto_colores:
	defb 000h,001h,002h,003h,004h	; b481

; ======================================================================
; CODIGO 0xb486..0xb4b1  (43 bytes)
; ======================================================================


aviso_de_cilindro:		; Un cuadro abajo a la derecha: el color del cilindro que hay cerca
	ld iy,0a97ah		;b486   ; la ficha 9: el segundo enemigo o un objeto
	ld hl,075c8h		;b48a   ; el segundo sitio
	xor a			;b48d   ; apagado
	call pinta_un_color		;b48e
	ld a,(iy+006h)		;b491   ; su tipo
	cp 009h		;b494   ; no es un cilindro
	ret nz			;b496
	ld a,(iy+008h)		;b497   ; su X en la pantalla; 0xFF, fuera
	inc a			;b49a   ; no se ve
	ret z			;b49b   ; no se ve
	ld a,(0b4b1h)		;b49c   ; el parpadeo del aviso de cilindro
	inc a			;b49f   ; una vuelta mas
	ld (0b4b1h),a		;b4a0   ; guarda el parpadeo del aviso de cilindro
	bit 2,a		;b4a3   ; cuatro vueltas si y cuatro no
	ret nz			;b4a5
	ld a,(iy+00ch)		;b4a6   ; su otro contador
	or 040h		;b4a9   ; brillante
	ld hl,075c8h		;b4ab   ; fila 21, columna 25
	jp pinta_un_color		;b4ae

; ----------------------------------------------------------------------
; DATOS parpadeo_cilindro: El del aviso de cilindro
;   0xb4b1..0xb4b2  (1 bytes)
DATA_parpadeo_cilindro:
	defb 000h	; b4b1

; ======================================================================
; CODIGO 0xb4b2..0xb57a  (200 bytes)
; ======================================================================


pinta_las_ranuras:
	ld de,0b09dh		;b4b2   ; las seis ranuras
	ld hl,061a0h		;b4b5   ; fila 1, columna 20
	ld b,006h		;b4b8   ; seis
pinta_las_ranuras_2:
	ld a,(de)			;b4ba   ; el color del cilindro
	inc de			;b4bb
	call pinta_un_color		;b4bc
	djnz pinta_las_ranuras_2		;b4bf
	ret			;b4c1
radar:		; Debajo de los numeros de las cabinas (fila 22) hay once flechas pintadas en negro; se enciende la de la cabina que se tiene delante
	ld hl,01702h		;b4c2   ; fila 23, columna 2
	call casilla_a_vram		;b4c5
	call a_los_colores		;b4c8
	push hl			;b4cb
	ld bc,00058h		;b4cc   ; once flechas
	xor a			;b4cf   ; apagadas todas
	call rellena_vram		;b4d0
	call la_cosa_fija_de_delante		;b4d3
	pop hl			;b4d6   ; la cosa fija mas cercana
	ld a,(ix+008h)		;b4d7   ; su X en la pantalla; 0xFF, fuera
	inc a			;b4da
	ret z			;b4db   ; no se ve
	ld a,(ix+006h)		;b4dc   ; su tipo
	cp 006h		;b4df   ; es una piedra
	ret z			;b4e1
	ld a,(ix+005h)		;b4e2   ; 0xFF: esta; 0: no
	and a			;b4e5   ; no hay nada
	ret z			;b4e6
	ld a,(ix+00bh)		;b4e7   ; el numero de cabina
	sla a		;b4ea   ; su numero
	sla a		;b4ec   ; por ocho: una casilla cada una
	sla a		;b4ee
	add a,l			;b4f0
	ld l,a			;b4f1
	ld a,047h		;b4f2   ; blanco brillante
	jp pinta_un_color		;b4f4
suma_puntos:		; HL, hasta 65.535
	ld iy,0b581h		;b4f7   ; la cuenta empieza en cero
	xor a			;b4fb
	ld (0b586h),a		;b4fc   ; guarda que cifra de los puntos toca pintar
	ld (iy+000h),a		;b4ff
	ld (iy+001h),a		;b502
	ld (iy+002h),a		;b505
	ld (iy+003h),a		;b508
	ld (iy+004h),a		;b50b
	ld de,02710h		;b50e   ; 10.000
suma_puntos_2:
	inc (iy+000h)		;b511   ; una mas
	and a			;b514   ; le quita 10.000
	sbc hl,de		;b515
	jp nc,suma_puntos_2		;b517   ; cabia
	add hl,de			;b51a   ; le devuelve la ultima
	ld de,003e8h		;b51b   ; 1.000
	inc iy		;b51e
suma_puntos_3:
	inc (iy+000h)		;b520   ; una mas
	and a			;b523
	sbc hl,de		;b524   ; le quita 1.000
	jp nc,suma_puntos_3		;b526
	add hl,de			;b529   ; le devuelve la ultima
	ld de,00064h		;b52a
	inc iy		;b52d
suma_puntos_4:
	inc (iy+000h)		;b52f   ; una mas
	and a			;b532
	sbc hl,de		;b533   ; le quita 100
	jp nc,suma_puntos_4		;b535
	add hl,de			;b538   ; le devuelve la ultima
	ld de,0000ah		;b539
	inc iy		;b53c
suma_puntos_5:
	inc (iy+000h)		;b53e   ; una mas
	and a			;b541
	sbc hl,de		;b542   ; le quita 10
	jp nc,suma_puntos_5		;b544
	add hl,de			;b547   ; le devuelve la ultima
	inc iy		;b548
suma_puntos_6:
	inc (iy+000h)		;b54a   ; lo que queda, de uno en uno
	dec l			;b54d
	jp p,suma_puntos_6		;b54e
	ld hl,0b581h		;b551   ; cada cifra se ha contado una de mas
	ld b,005h		;b554   ; cinco cifras
suma_puntos_7:
	dec (hl)			;b556   ; le quita la de mas
	inc hl			;b557
	djnz suma_puntos_7		;b558
	ld hl,0b57fh		;b55a   ; la ultima cifra
	ld de,0b585h		;b55d   ; la ultima cifra de lo que se suma
	ld c,000h		;b560   ; no llevo ninguna
	ld b,006h		;b562   ; seis cifras
suma_puntos_8:
	ld a,(hl)			;b564   ; la cifra, mas la que llevo
	add a,c			;b565
	ld (hl),a			;b566
	ld c,000h		;b567
	ld a,(de)			;b569
	add a,(hl)			;b56a   ; mas la que se suma
	cp 00ah		;b56b   ; me llevo una
	jp c,suma_puntos_9		;b56d   ; no llega a 10
	sub 00ah		;b570   ; le quita 10
	ld c,001h		;b572
suma_puntos_9:
	ld (hl),a			;b574
	dec hl			;b575   ; la cifra anterior
	dec de			;b576
	djnz suma_puntos_8		;b577
	ret			;b579

; ----------------------------------------------------------------------
; DATOS puntos: Seis cifras
;   0xb57a..0xb580  (6 bytes)
DATA_puntos:
	defb 000h,000h,000h,000h,000h,000h	; b57a

; ----------------------------------------------------------------------
; DATOS puntos_de_sobra: Uno que nadie usa
;   0xb580..0xb581  (1 bytes)
DATA_puntos_de_sobra:
	defb 000h	; b580

; ----------------------------------------------------------------------
; DATOS sumando: Lo que se suma: cinco cifras
;   0xb581..0xb586  (5 bytes)
DATA_sumando:
	defb 000h,000h,000h,000h,000h	; b581

; ----------------------------------------------------------------------
; DATOS cifra_que_toca: La cifra que toca pintar
;   0xb586..0xb587  (1 bytes)
DATA_cifra_que_toca:
	defb 000h	; b586

; ----------------------------------------------------------------------
; DATOS texto_game_over: GAME OVER, entre espacios
;   0xb587..0xb593  (12 bytes)
DATA_texto_game_over:
	defb 020h,047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h,0a0h	; b587   GAME  OVER.

; ======================================================================
; CODIGO 0xb593..0xba8d  (1274 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ESCENARIO =====
; Doce filas de 26 casillas, en un bufer de 32 bytes por linea (0x7400): cinco filas de fondo lejano (0x8A00), cinco de llanura (0x9AF9) y dos de
; suelo (0x9000). Se arma de nuevo en cada vuelta, se pintan los dibujos encima y se vuelca.
; ----------------------------------------------------------------------
prepara_las_direcciones:		; Tres listas de direcciones de linea para la pila
	ld hl,0791ch		;b593   ; la llanura: linea 40, borde derecho
	ld de,09600h		;b596   ; 0x9600: 64 direcciones
	ld b,040h		;b599   ; 64 lineas
lista_de_la_llanura:
	ld a,l			;b59b   ; la direccion, parte baja y alta
	ld (de),a			;b59c
	inc e			;b59d
	ld a,h			;b59e
	ld (de),a			;b59f
	inc e			;b5a0
	push de			;b5a1
	ld de,00020h		;b5a2   ; 32 bytes por linea
	add hl,de			;b5a5   ; la linea siguiente
	pop de			;b5a6
	djnz lista_de_la_llanura		;b5a7
	ld hl,07402h		;b5a9   ; el fondo lejano: linea 0, columna 2
	ld b,040h		;b5ac   ; 64 lineas
lista_del_fondo:
	ld a,l			;b5ae   ; la direccion, parte baja y alta
	ld (de),a			;b5af
	inc e			;b5b0
	ld a,h			;b5b1
	ld (de),a			;b5b2
	inc e			;b5b3
	push de			;b5b4
	ld de,00020h		;b5b5
	add hl,de			;b5b8
	pop de			;b5b9   ; la linea siguiente
	djnz lista_del_fondo		;b5ba
	inc d			;b5bc
	ld hl,05902h		;b5bd   ; ocho direcciones que nadie lee (0x9800, que luego se llena con 0x97)
	ld b,008h		;b5c0   ; ocho
lista_sin_uso:
	ld a,l			;b5c2
	ld (de),a			;b5c3
	inc e			;b5c4
	ld a,h			;b5c5
	ld (de),a			;b5c6
	inc e			;b5c7
	ld a,l			;b5c8
	add a,020h		;b5c9
	ld l,a			;b5cb   ; la linea siguiente
	jp nc,lista_sin_uso_2		;b5cc
	inc h			;b5cf
lista_sin_uso_2:
	djnz lista_sin_uso		;b5d0
	ret			;b5d2
pinta_la_llanura:
	ld de,09600h		;b5d3   ; la lista de direcciones de linea
	exx			;b5d6
	ld hl,09af9h		;b5d7   ; un byte por linea
	ld (0b5fdh),sp		;b5da   ; escribe dentro de la instruccion de 0xB5FC
	ld b,028h		;b5de   ; 40 lineas
	di			;b5e0
pinta_la_llanura_2:
	exx			;b5e1
	ld a,(de)			;b5e2   ; la direccion de la linea
	ld l,a			;b5e3
	inc e			;b5e4
	ld a,(de)			;b5e5
	ld h,a			;b5e6   ; el borde derecho de la linea
	inc e			;b5e7
	ld sp,hl			;b5e8   ; la pila, al borde derecho: se rellena hacia la izquierda
	exx			;b5e9
	ld d,(hl)			;b5ea
	ld e,d			;b5eb   ; el mismo byte dos veces
	inc hl			;b5ec
	push de			;b5ed   ; trece parejas: 26 columnas
	push de			;b5ee
	push de			;b5ef
	push de			;b5f0
	push de			;b5f1
	push de			;b5f2
	push de			;b5f3
	push de			;b5f4
	push de			;b5f5
	push de			;b5f6
	push de			;b5f7
	push de			;b5f8
	push de			;b5f9
	djnz pinta_la_llanura_2		;b5fa
	ld sp,00000h		;b5fc   ; la pila de antes: la escribe 0xB5DA
	ei			;b5ff
	ret			;b600
pinta_el_fondo:		; Copia 40 lineas de 26 bytes, una instruccion por byte
	ld hl,09680h		;b601   ; la lista de las lineas
	di			;b604
	ld (0b64fh),sp		;b605   ; escribe dentro de la instruccion de 0xB64E
	ld sp,hl			;b609   ; el fondo lejano, ya corrido
	ld hl,08a00h		;b60a   ; la primera columna de cada linea del bufer no se ve
	ld bc,00410h		;b60d   ; 1.040 bytes
pinta_el_fondo_2:
	inc l			;b610   ; salta las cuatro de la izquierda: solo se ven 26 de 32
	inc l			;b611
	inc l			;b612
	inc l			;b613
	pop de			;b614   ; donde va la linea
	ldi		;b615   ; una columna; van 26 seguidas
	ldi		;b617
	ldi		;b619
	ldi		;b61b
	ldi		;b61d
	ldi		;b61f
	ldi		;b621
	ldi		;b623
	ldi		;b625
	ldi		;b627
	ldi		;b629
	ldi		;b62b
	ldi		;b62d
	ldi		;b62f
	ldi		;b631
	ldi		;b633
	ldi		;b635
	ldi		;b637
	ldi		;b639
	ldi		;b63b
	ldi		;b63d
	ldi		;b63f
	ldi		;b641
	ldi		;b643
	ldi		;b645
	ldi		;b647
	inc hl			;b649   ; cada linea ocupa 32
	inc hl			;b64a
	jp pe,pinta_el_fondo_2		;b64b   ; hasta acabar los 1.040
	ld sp,00000h		;b64e   ; la pila de antes: la escribe 0xB605
	ei			;b651
	ret			;b652
corre_el_fondo_a_la_izquierda:		; Un punto: gira las 40 lineas enteras, byte a byte, con el acarreo
	ld hl,08efeh		;b653   ; el final de la primera linea
	ld b,028h		;b656   ; 40 lineas
corre_el_fondo_a_la_izquierda_2:
	rl (hl)		;b658   ; el punto que sale de un byte entra en el de su izquierda; van 26
	dec l			;b65a
	rl (hl)		;b65b
	dec l			;b65d
	rl (hl)		;b65e
	dec l			;b660
	rl (hl)		;b661
	dec l			;b663
	rl (hl)		;b664
	dec l			;b666
	rl (hl)		;b667
	dec l			;b669
	rl (hl)		;b66a
	dec l			;b66c
	rl (hl)		;b66d
	dec l			;b66f
	rl (hl)		;b670
	dec l			;b672
	rl (hl)		;b673
	dec l			;b675
	rl (hl)		;b676
	dec l			;b678
	rl (hl)		;b679
	dec l			;b67b
	rl (hl)		;b67c
	dec l			;b67e
	rl (hl)		;b67f
	dec l			;b681
	rl (hl)		;b682
	dec l			;b684
	rl (hl)		;b685
	dec l			;b687
	rl (hl)		;b688
	dec l			;b68a
	rl (hl)		;b68b
	dec l			;b68d
	rl (hl)		;b68e
	dec l			;b690
	rl (hl)		;b691
	dec l			;b693
	rl (hl)		;b694
	dec l			;b696
	rl (hl)		;b697
	dec l			;b699
	rl (hl)		;b69a
	dec l			;b69c
	rl (hl)		;b69d
	dec l			;b69f
	rl (hl)		;b6a0
	dec l			;b6a2
	rl (hl)		;b6a3
	dec l			;b6a5
	rl (hl)		;b6a6
	dec l			;b6a8
	rl (hl)		;b6a9
	dec l			;b6ab
	dec l			;b6ac   ; salta los seis bytes que no se ven
	dec l			;b6ad
	dec hl			;b6ae
	dec l			;b6af
	djnz corre_el_fondo_a_la_izquierda_2		;b6b0
	ret			;b6b2
corre_el_fondo_a_la_derecha:
	ld hl,08a00h		;b6b3   ; el principio del bufer
	ld b,028h		;b6b6
corre_el_fondo_a_la_derecha_2:
	inc l			;b6b8   ; salta los que no se ven
	inc l			;b6b9
	inc l			;b6ba
	rr (hl)		;b6bb
	inc l			;b6bd
	rr (hl)		;b6be   ; el punto que sale de un byte entra en el de su derecha; van 27
	inc l			;b6c0
	rr (hl)		;b6c1
	inc l			;b6c3
	rr (hl)		;b6c4
	inc l			;b6c6
	rr (hl)		;b6c7
	inc l			;b6c9
	rr (hl)		;b6ca
	inc l			;b6cc
	rr (hl)		;b6cd
	inc l			;b6cf
	rr (hl)		;b6d0
	inc l			;b6d2
	rr (hl)		;b6d3
	inc l			;b6d5
	rr (hl)		;b6d6
	inc l			;b6d8
	rr (hl)		;b6d9
	inc l			;b6db
	rr (hl)		;b6dc
	inc l			;b6de
	rr (hl)		;b6df
	inc l			;b6e1
	rr (hl)		;b6e2
	inc l			;b6e4
	rr (hl)		;b6e5
	inc l			;b6e7
	rr (hl)		;b6e8
	inc l			;b6ea
	rr (hl)		;b6eb
	inc l			;b6ed
	rr (hl)		;b6ee
	inc l			;b6f0
	rr (hl)		;b6f1
	inc l			;b6f3
	rr (hl)		;b6f4
	inc l			;b6f6
	rr (hl)		;b6f7
	inc l			;b6f9
	rr (hl)		;b6fa
	inc l			;b6fc
	rr (hl)		;b6fd
	inc l			;b6ff
	rr (hl)		;b700
	inc l			;b702
	rr (hl)		;b703
	inc l			;b705
	rr (hl)		;b706
	inc l			;b708
	rr (hl)		;b709
	inc l			;b70b
	rr (hl)		;b70c
	inc l			;b70e
	inc hl			;b70f
	djnz corre_el_fondo_a_la_derecha_2		;b710
	ret			;b712
corre_los_colores_a_la_derecha:		; Cinco filas de colores, una casilla
	ld hl,08fa1h		;b713   ; la ultima casilla y la de su derecha
	ld de,08fa2h		;b716
	ld bc,000a0h		;b719   ; 160 bytes
corre_los_colores_a_la_derecha_2:
	ldd		;b71c   ; una casilla; van 24 seguidas
	ldd		;b71e
	ldd		;b720
	ldd		;b722
	ldd		;b724
	ldd		;b726
	ldd		;b728
	ldd		;b72a
	ldd		;b72c
	ldd		;b72e
	ldd		;b730
	ldd		;b732
	ldd		;b734
	ldd		;b736
	ldd		;b738
	ldd		;b73a
	ldd		;b73c
	ldd		;b73e
	ldd		;b740
	ldd		;b742
	ldd		;b744
	ldd		;b746
	ldd		;b748
	ldd		;b74a
	ldd		;b74c
	ldd		;b74e
	ldd		;b750
	ldd		;b752
	ldd		;b754
	ldd		;b756
	ldd		;b758
	ldd		;b75a
	jp pe,corre_los_colores_a_la_derecha_2		;b75c   ; hasta las 160
	ret			;b75f
corre_los_colores_a_la_izquierda:
	ld hl,08f01h		;b760   ; la primera casilla y la de su izquierda
	ld de,08f00h		;b763
	ld bc,000a0h		;b766   ; 160 bytes
corre_los_colores_a_la_izquierda_2:
	ldi		;b769   ; una casilla; van 24 seguidas
	ldi		;b76b
	ldi		;b76d
	ldi		;b76f
	ldi		;b771
	ldi		;b773
	ldi		;b775
	ldi		;b777
	ldi		;b779
	ldi		;b77b
	ldi		;b77d
	ldi		;b77f
	ldi		;b781
	ldi		;b783
	ldi		;b785
	ldi		;b787
	ldi		;b789
	ldi		;b78b
	ldi		;b78d
	ldi		;b78f
	ldi		;b791
	ldi		;b793
	ldi		;b795
	ldi		;b797
	ldi		;b799
	ldi		;b79b
	ldi		;b79d
	ldi		;b79f
	ldi		;b7a1
	ldi		;b7a3
	ldi		;b7a5
	ldi		;b7a7
	jp pe,corre_los_colores_a_la_izquierda_2		;b7a9   ; hasta las 160
	ret			;b7ac
pinta_una_casilla:		; Ocho bytes en vertical; devuelve en E, D, C y B los cuatro colores que puede llevar
	di			;b7ad
	ld (0b7cdh),sp		;b7ae   ; escribe dentro de la instruccion de 0xB7CC
	ld sp,hl			;b7b2   ; la pila apunta a la casilla
	ex de,hl			;b7b3
	ld bc,00020h		;b7b4   ; 32 bytes por linea
	pop de			;b7b7
	ld (hl),e			;b7b8   ; una linea|baja|otra|baja
	add hl,bc			;b7b9
	ld (hl),d			;b7ba
	add hl,bc			;b7bb
	pop de			;b7bc
	ld (hl),e			;b7bd
	add hl,bc			;b7be
	ld (hl),d			;b7bf
	add hl,bc			;b7c0
	pop de			;b7c1
	ld (hl),e			;b7c2
	add hl,bc			;b7c3
	ld (hl),d			;b7c4
	add hl,bc			;b7c5
	pop de			;b7c6
	ld (hl),e			;b7c7
	add hl,bc			;b7c8
	ld (hl),d			;b7c9
	pop de			;b7ca   ; los cuatro colores
	pop bc			;b7cb
	ld sp,00000h		;b7cc   ; la pila de antes: la escribe 0xB7AE
	ei			;b7cf
	ret			;b7d0
pinta_una_columna:		; La columna E del fondo lejano, cinco casillas de abajo a arriba del mapa
	ld b,005h		;b7d1   ; cinco filas
	exx			;b7d3
	ld hl,0ba8dh		;b7d4   ; los colores, aparte
	exx			;b7d7
	call sitio_en_el_mapa		;b7d8   ; su sitio en el mapa
	ld d,08ah		;b7db   ; el bufer. 0x9A9F cambia este numero para pintar fuera
pinta_una_columna_2:
	ld a,(iy+000h)		;b7dd   ; la casilla y su color
	and 03fh		;b7e0   ; la casilla: 0 a 63
	rlca			;b7e2   ; por cuatro
	rlca			;b7e3
	ld l,a			;b7e4
	ld h,000h		;b7e5
	add hl,hl			;b7e7   ; 16 bytes por casilla
	add hl,hl			;b7e8
	push de			;b7e9   ; las casillas, ya con los colores del MSX
	ld de,09200h		;b7ea   ; mas 0x9200
	add hl,de			;b7ed
	pop de			;b7ee
	push bc			;b7ef
	push de			;b7f0
	call pinta_una_casilla		;b7f1
	ld a,(iy+000h)		;b7f4
	inc iy		;b7f7   ; los bits 7 y 6 dicen cual de los cuatro colores
	rlca			;b7f9   ; al principio del byte
	rlca			;b7fa
	and 003h		;b7fb
	jp z,color_uno		;b7fd   ; el primero
	cp 002h		;b800
	jp z,color_tres		;b802   ; el tercero
	jp c,color_dos		;b805   ; el segundo
	ld a,b			;b808   ; el cuarto
	jp color_puesto		;b809
color_uno:
	ld a,e			;b80c
	jp color_puesto		;b80d
color_dos:
	ld a,d			;b810
	jp color_puesto		;b811
color_tres:
	ld a,c			;b814
color_puesto:
	exx			;b815
	ld (hl),a			;b816   ; lo apunta
	inc hl			;b817
	exx			;b818
	pop de			;b819
	inc d			;b81a   ; la fila de abajo, 256 bytes mas alla
	pop bc			;b81b
	djnz pinta_una_columna_2		;b81c
	ret			;b81e
sitio_en_el_mapa:
	ld hl,(0ba94h)		;b81f   ; por que punto va el fondo lejano
	ld a,l			;b822   ; en columnas: ocho puntos, ocho bytes
	and 0f8h		;b823   ; la columna del borde
	ld l,a			;b825
	ld c,e			;b826
	ld de,08200h		;b827   ; el mapa del fondo: ocho bytes por columna
	add hl,de			;b82a
	ld a,c			;b82b   ; mas la columna de la pantalla
	sla a		;b82c
	sla a		;b82e
	sla a		;b830
	ld e,a			;b832
	ld d,000h		;b833
	add hl,de			;b835
	ld a,08ah		;b836   ; mas alla de la ultima
	cp h			;b838   ; el mapa acaba en 0x8A00: vuelve al principio
	jp nz,sitio_en_el_mapa_2		;b839
	sub 008h		;b83c   ; 256 columnas atras
	ld h,a			;b83e
sitio_en_el_mapa_2:
	ld e,c			;b83f
	push hl			;b840
	pop iy		;b841
	ret			;b843
guarda_los_colores:		; De la columna E
	ld d,08fh		;b844   ; los colores del fondo
	ld hl,0ba8dh		;b846   ; los colores que ha dejado 0xB7D1
	jp pinta_una_casilla		;b849
pinta_el_suelo:		; Dos filas: un dibujo de 32 puntos repetido, ya corrido de antemano a los ocho pasos
	ld a,(0ba98h)		;b84c   ; por que punto va la franja del suelo
	rrca			;b84f   ; los tres bits bajos: cual de las ocho copias
	rrca			;b850   ; por 64
	ld d,a			;b851
	and 0c0h		;b852
	ld e,a			;b854
	ld a,d			;b855
	and 001h		;b856
	ld d,a			;b858
	ld iy,09000h		;b859   ; las copias, 64 bytes cada una
	add iy,de		;b85d   ; la copia que toca
	exx			;b85f
	push iy		;b860
	pop hl			;b862
	exx			;b863
	ld a,(0ba98h)		;b864   ; por que punto va la franja del suelo
	srl a		;b867   ; en bytes
	srl a		;b869
	srl a		;b86b
	and 003h		;b86d   ; los otros dos: por que byte empieza
	ld hl,07e1ch		;b86f   ; la linea 80 del bufer, borde derecho
	add a,l			;b872   ; la linea, mas ese byte
	ld l,a			;b873
	jp nc,pinta_el_suelo_2		;b874
	inc h			;b877
pinta_el_suelo_2:
	di			;b878
	ld (0b8abh),sp		;b879   ; escribe dentro de la instruccion de 0xB8AA
	ld c,002h		;b87d   ; dieciseis lineas
pinta_el_suelo_3:
	ld b,008h		;b87f   ; dos veces ocho
pinta_el_suelo_4:
	exx			;b881
	ld sp,hl			;b882
	pop de			;b883   ; los cuatro bytes de la linea
	pop bc			;b884
	inc l			;b885   ; el principio de la linea siguiente
	inc l			;b886
	inc l			;b887
	inc l			;b888
	exx			;b889
	ld sp,hl			;b88a
	exx			;b88b
	push bc			;b88c   ; siete parejas de cuatro, y dos bytes
	push de			;b88d
	push bc			;b88e
	push de			;b88f
	push bc			;b890
	push de			;b891
	push bc			;b892
	push de			;b893
	push bc			;b894
	push de			;b895
	push bc			;b896
	push de			;b897
	push bc			;b898
	push de			;b899
	push bc			;b89a
	exx			;b89b
	ld a,l			;b89c   ; 32 bytes por linea
	add a,020h		;b89d
	ld l,a			;b89f
	jp nc,pinta_el_suelo_5		;b8a0
	inc h			;b8a3
pinta_el_suelo_5:
	djnz pinta_el_suelo_4		;b8a4
	dec c			;b8a6
	jp nz,pinta_el_suelo_3		;b8a7
	ld sp,00000h		;b8aa   ; la pila de antes: la escribe 0xB879
	ei			;b8ad
	ret			;b8ae
corre_el_suelo:		; Copia los 64 bytes del suelo y los corre B puntos a la derecha
	push hl			;b8af
	push de			;b8b0
	push bc			;b8b1
	ld bc,00040h		;b8b2   ; 64 bytes
	ldir		;b8b5
	pop bc			;b8b7
	pop de			;b8b8
	pop hl			;b8b9
	ld a,b			;b8ba
	and a			;b8bb   ; la copia 0, sin correr
	ret z			;b8bc
	ld c,010h		;b8bd   ; dieciseis lineas
corre_el_suelo_2:
	push bc			;b8bf
corre_el_suelo_3:
	ld a,(de)			;b8c0   ; el primer byte|lo guarda|el punto de la derecha pasa al acarreo||el segundo||
	ld c,a			;b8c1
	rra			;b8c2
	inc de			;b8c3
	ld a,(de)			;b8c4
	rra			;b8c5
	ld (de),a			;b8c6
	inc de			;b8c7
	ld a,(de)			;b8c8
	rra			;b8c9
	ld (de),a			;b8ca
	inc de			;b8cb   ; el tercero
	ld a,(de)			;b8cc
	rra			;b8cd   ; el cuarto
	ld (de),a			;b8ce
	dec de			;b8cf
	dec de			;b8d0
	dec de			;b8d1
	ld a,c			;b8d2
	rra			;b8d3   ; el punto que sale por la derecha entra por la izquierda
	ld (de),a			;b8d4
	djnz corre_el_suelo_3		;b8d5   ; la linea siguiente
	inc de			;b8d7
	inc de			;b8d8
	inc de			;b8d9
	inc de			;b8da   ; otro punto mas
	pop bc			;b8db
	dec c			;b8dc
	jp nz,corre_el_suelo_2		;b8dd
	ret			;b8e0
prepara_el_suelo:		; Las ocho copias, en 0x9000
	ld b,000h		;b8e1   ; sin correr
	ld de,09000h		;b8e3
prepara_el_suelo_2:
	push bc			;b8e6
	push hl			;b8e7
	push de			;b8e8
	call corre_el_suelo		;b8e9
	pop de			;b8ec
	ld hl,00040h		;b8ed   ; la copia siguiente
	add hl,de			;b8f0
	ex de,hl			;b8f1
	pop hl			;b8f2
	pop bc			;b8f3
	inc b			;b8f4
	ld a,b			;b8f5   ; ocho
	cp 008h		;b8f6
	jp nz,prepara_el_suelo_2		;b8f8
	ret			;b8fb
prepara_las_casillas:		; Las 64 del fondo lejano: ocho bytes de dibujo y cuatro colores del Spectrum, que pasa a los del MSX
	ld de,09200h		;b8fc   ; las casillas del fondo, ya convertidas
	ld c,040h		;b8ff   ; 64 casillas
prepara_las_casillas_2:
	ld b,008h		;b901
prepara_las_casillas_3:
	ld a,(hl)			;b903   ; el dibujo, tal cual
	ld (de),a			;b904
	inc hl			;b905
	inc e			;b906
	djnz prepara_las_casillas_3		;b907
	ld b,004h		;b909   ; cuatro colores
prepara_las_casillas_4:
	ld a,(hl)			;b90b   ; un color del Spectrum
	call color_del_spectrum		;b90c
	ld (de),a			;b90f
	inc hl			;b910
	inc e			;b911
	djnz prepara_las_casillas_4		;b912
	inc e			;b914   ; deja cuatro libres: 16 bytes por casilla
	inc e			;b915
	inc e			;b916
	inc de			;b917
	dec c			;b918   ; la casilla siguiente
	jp nz,prepara_las_casillas_2		;b919
	ret			;b91c
prepara_el_mapa_del_fondo:		; 256 columnas de cinco casillas, a ocho bytes por columna
	ld de,08200h		;b91d   ; 0x8200-0x89FF
	ld c,000h		;b920
prepara_el_mapa_del_fondo_2:
	ld b,005h		;b922   ; cinco casillas
prepara_el_mapa_del_fondo_3:
	ld a,(hl)			;b924
	ld (de),a			;b925
	inc hl			;b926
	inc e			;b927
	djnz prepara_el_mapa_del_fondo_3		;b928
	inc e			;b92a   ; y tres bytes sin usar
	inc e			;b92b
	inc de			;b92c
	dec c			;b92d
	jp nz,prepara_el_mapa_del_fondo_2		;b92e
	ret			;b931
pinta_las_columnas:		; Las 32 de la pantalla
	ld e,000h		;b932   ; de la 0 a la 31
pinta_las_columnas_2:
	push de			;b934
	call pinta_una_columna		;b935
	call guarda_los_colores		;b938
	pop de			;b93b
	inc e			;b93c
	bit 5,e		;b93d   ; la 32
	jp z,pinta_las_columnas_2		;b93f
	ret			;b942
colores_del_suelo:
	ld hl,09b43h		;b943   ; ocho colores, uno por linea
	ld de,07210h		;b946   ; fila 18, columna 2
	call colores_de_una_fila		;b949
	ld hl,09b4bh		;b94c   ; los otros ocho
	ld de,07310h		;b94f   ; fila 19
colores_de_una_fila:
	ld b,01ah		;b952   ; 26 casillas
colores_de_una_fila_2:
	push hl			;b954
	push de			;b955
	push bc			;b956
	ld bc,00008h		;b957   ; ocho lineas
	call copia_a_la_vram		;b95a
	pop bc			;b95d
	pop de			;b95e
	pop hl			;b95f   ; la casilla siguiente
	ld a,e			;b960
	add a,008h		;b961
	ld e,a			;b963
	djnz colores_de_una_fila_2		;b964
	ret			;b966
pinta_el_marco:		; El tercio de arriba de la pantalla: 2.048 bytes de dibujo y 256 colores
	ld hl,08a00h		;b967   ; el fichero ARMARC, o el marco guardado por 0xB995
	ld d,l			;b96a   ; DE, 0|| BC, 0x0800
	ld e,l			;b96b
	ld c,l			;b96c
	ld b,008h		;b96d
	call copia_a_la_vram		;b96f   ; al principio de la VRAM
	ld hl,06000h		;b972   ; 0x2000 para escribir
	di			;b975
	ld a,l			;b976
	out (099h),a		;b977   ; al VDP, la direccion, parte baja
	ld a,h			;b979
	out (099h),a		;b97a   ; la parte alta: para escribir
	ld hl,09200h		;b97c   ; un color por casilla
	ld c,000h		;b97f
pinta_el_marco_2:
	ld b,008h		;b981   ; ocho lineas del mismo color
	ld a,(hl)			;b983
pinta_el_marco_3:
	out (098h),a		;b984   ; a la VRAM
	nop			;b986
	nop			;b987
	nop			;b988
	nop			;b989
	djnz pinta_el_marco_3		;b98a
	inc l			;b98c
	dec c			;b98d   ; 256 casillas
	jp nz,pinta_el_marco_2		;b98e
	ei			;b991
	jp marcador_a_cero		;b992   ; los puntos, las vidas y la energia
guarda_el_marco:		; El sitio del marco lo usa el fondo: antes de salir lo lee de la VRAM
	ld de,08a00h		;b995   ; el fondo ya no hace falta
	ld h,e			;b998   ; HL, 0|| BC, 0x0800
	ld l,e			;b999
	ld c,e			;b99a
	ld b,008h		;b99b
	call copia_de_la_vram		;b99d
	ld hl,02000h		;b9a0   ; los colores
	di			;b9a3
	ld a,l			;b9a4
	out (099h),a		;b9a5   ; al VDP, la direccion, parte baja
	ld a,h			;b9a7
	out (099h),a		;b9a8   ; la parte alta: para escribir
	ld hl,09200h		;b9aa   ; el sitio de los colores en el fichero
	ld c,000h		;b9ad
guarda_el_marco_2:
	ld b,008h		;b9af
guarda_el_marco_3:
	in a,(098h)		;b9b1   ; de la VRAM
	ld (hl),a			;b9b3   ; basta con uno: el de la ultima linea
	nop			;b9b4
	nop			;b9b5
	nop			;b9b6
	nop			;b9b7
	djnz guarda_el_marco_3		;b9b8
	inc l			;b9ba
	dec c			;b9bb
	jp nz,guarda_el_marco_2		;b9bc
	ei			;b9bf
	ret			;b9c0
colores_de_la_llanura:
	ld de,09b3ch		;b9c1   ; cinco colores, uno por fila
	ld hl,06d10h		;b9c4   ; fila 13, columna 2
	ld c,005h		;b9c7   ; cinco filas
colores_de_la_llanura_2:
	ld b,01ah		;b9c9   ; 26 casillas
colores_de_la_llanura_3:
	ld a,(de)			;b9cb
	call pinta_un_color		;b9cc
	djnz colores_de_la_llanura_3		;b9cf
	inc de			;b9d1   ; el color de la fila siguiente
	ld a,l			;b9d2
	add a,030h		;b9d3   ; el principio de la fila siguiente
	ld l,a			;b9d5
	inc h			;b9d6   ; una fila mas abajo
	dec c			;b9d7
	jp nz,colores_de_la_llanura_2		;b9d8
	ret			;b9db
colores_del_cielo:		; Un degradado: un color por linea
	ld de,09b21h		;b9dc   ; 24 colores
	ld hl,06510h		;b9df   ; fila 5, columna 2
	ld b,003h		;b9e2   ; tres filas
colores_del_cielo_2:
	push bc			;b9e4
	ld c,01ah		;b9e5   ; 26 casillas
	di			;b9e7
	ld a,l			;b9e8
	out (099h),a		;b9e9   ; al VDP, la direccion, parte baja
	ld a,h			;b9eb
	out (099h),a		;b9ec   ; la parte alta: para escribir
colores_del_cielo_3:
	push de			;b9ee
	ld b,008h		;b9ef   ; ocho lineas
colores_del_cielo_4:
	ld a,(de)			;b9f1   ; una linea del degradado
	inc de			;b9f2
	out (098h),a		;b9f3   ; a la VRAM
	djnz colores_del_cielo_4		;b9f5
	pop de			;b9f7
	dec c			;b9f8
	jp nz,colores_del_cielo_3		;b9f9   ; la casilla de al lado
	ei			;b9fc
	ex de,hl			;b9fd
	ld bc,00008h		;b9fe   ; los ocho siguientes
	add hl,bc			;ba01
	ex de,hl			;ba02   ; la fila de abajo
	inc h			;ba03
	pop bc			;ba04
	djnz colores_del_cielo_2		;ba05
	ret			;ba07
pinta_las_estrellas:		; Diez puntos quietos en el cielo del fondo, solo donde es gris
	ld iy,0ba99h		;ba08   ; las diez estrellas
	ld a,(0ba94h)		;ba0c   ; en las columnas impares se corren
	rra			;ba0f
	call c,corre_las_estrellas		;ba10
	ld a,(iy+000h)		;ba13
	and 007h		;ba16   ; el punto de cada una
	inc a			;ba18
	ld b,a			;ba19   ; el punto dentro del byte
	ld a,001h		;ba1a   ; el de la izquierda
pinta_las_estrellas_2:
	rrca			;ba1c
	djnz pinta_las_estrellas_2		;ba1d
	ld c,a			;ba1f
	ld b,00ah		;ba20   ; diez, una cada cuatro lineas
	ld l,040h		;ba22   ; la primera, en la linea 64
pinta_las_estrellas_3:
	ld h,(iy+000h)		;ba24   ; su X
	push hl			;ba27
	call sitio_en_el_bufer		;ba28
	push hl			;ba2b
	call color_de_la_casilla		;ba2c
	ld a,(hl)			;ba2f
	pop hl			;ba30
	and 0f0h		;ba31   ; el fondo de esa casilla
	cp 0e0h		;ba33   ; no es gris: ahi hay montanas o edificios
	jp nz,pinta_las_estrellas_4		;ba35
	ld a,c			;ba38   ; ya hay un dibujo... se suma
	or (hl)			;ba39
	ld (hl),a			;ba3a
pinta_las_estrellas_4:
	pop hl			;ba3b
	ld a,l			;ba3c   ; cuatro lineas mas abajo
	add a,004h		;ba3d
	ld l,a			;ba3f
	inc iy		;ba40
	djnz pinta_las_estrellas_3		;ba42
	ret			;ba44
corre_las_estrellas:		; A la mitad del paso del fondo
	ld b,00ah		;ba45
	ld a,(0a831h)		;ba47   ; la velocidad del tanque partida por dos
	sra a		;ba4a   ; parado no se mueven
	ret z			;ba4c   ; parado
	push iy		;ba4d
	ld a,001h		;ba4f
	jp p,corre_las_estrellas_2		;ba51   ; a la derecha
	neg		;ba54   ; a la izquierda
corre_las_estrellas_2:
	ld c,a			;ba56
corre_las_estrellas_3:
	ld a,(iy+000h)		;ba57   ; su X, que da la vuelta a los 256
	add a,c			;ba5a
	ld (iy+000h),a		;ba5b
	inc iy		;ba5e
	djnz corre_las_estrellas_3		;ba60
	pop iy		;ba62
	ret			;ba64
reparte_las_estrellas:
	ld b,00ah		;ba65   ; diez
	ld iy,0ba99h		;ba67   ; la X de las diez estrellas
reparte_las_estrellas_2:
	push bc			;ba6b
	call azar		;ba6c
	pop bc			;ba6f
	ld a,l			;ba70
	and 0f8h		;ba71   ; su X, al azar, a principio de casilla
	ld (iy+000h),a		;ba73   ; y la guarda
	inc iy		;ba76
	djnz reparte_las_estrellas_2		;ba78
	ret			;ba7a
color_de_la_casilla:		; La direccion, en 0x8F00, del color que hay en (H, L)
	ld a,h			;ba7b   ; la fila|| en columnas de la linea|
	sub 074h		;ba7c
	rrca			;ba7e
	rrca			;ba7f
	rrca			;ba80
	and 0e0h		;ba81   ; 32 colores por fila
	xor l			;ba83
	and 0e0h		;ba84
	xor l			;ba86
	add a,002h		;ba87   ; dos casillas de margen
	ld l,a			;ba89
	ld h,08fh		;ba8a
	ret			;ba8c

; ----------------------------------------------------------------------
; DATOS colores_columna: Los de la columna del fondo; sobran dos
;   0xba8d..0xba94  (7 bytes)
DATA_colores_columna:
	defb 000h,000h,000h,000h,000h,000h,000h	; ba8d

; ----------------------------------------------------------------------
; DATOS sitio_del_fondo: Por que punto va el fondo lejano, de 2.048
;   0xba94..0xba96  (2 bytes)
DATA_sitio_del_fondo:
	defw 00000h	; ba94

; ----------------------------------------------------------------------
; DATOS resto_fondo: Dos bytes que nadie usa
;   0xba96..0xba98  (2 bytes)
DATA_resto_fondo:
	defb 000h,000h	; ba96

; ----------------------------------------------------------------------
; DATOS sitio_del_suelo: Por que punto va la franja del suelo
;   0xba98..0xba99  (1 bytes)
DATA_sitio_del_suelo:
	defb 000h	; ba98

; ----------------------------------------------------------------------
; DATOS estrellas: La X de las diez estrellas
;   0xba99..0xbaa3  (10 bytes)
DATA_estrellas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba99  ..........

; ======================================================================
; CODIGO 0xbaa3..0xbc6d  (458 bytes)
; ======================================================================


vuelca_los_dibujos:		; El bufer, 96 lineas de 26 columnas, a la VRAM
	ld hl,07402h		;baa3   ; linea 0, columna 2
	ld de,04810h		;baa6   ; fila 8, columna 2
	ld b,00ch		;baa9   ; doce filas
vuelca_los_dibujos_2:
	ld c,01ah		;baab
	di			;baad
	ld a,e			;baae
	out (099h),a		;baaf   ; al VDP, la direccion, parte baja
	ld a,d			;bab1
	out (099h),a		;bab2   ; la parte alta: para escribir
	push de			;bab4
	ld de,00020h		;bab5   ; la linea siguiente
vuelca_los_dibujos_3:
	push hl			;bab8
	ld a,(hl)			;bab9   ; ocho lineas de una casilla, una instruccion por byte
	out (098h),a		;baba   ; a la VRAM
	add hl,de			;babc   ; la linea siguiente
	ld a,(hl)			;babd   ; una linea
	out (098h),a		;babe   ; a la VRAM
	add hl,de			;bac0
	ld a,(hl)			;bac1
	out (098h),a		;bac2   ; a la VRAM
	add hl,de			;bac4
	ld a,(hl)			;bac5
	out (098h),a		;bac6   ; a la VRAM
	add hl,de			;bac8
	ld a,(hl)			;bac9
	out (098h),a		;baca   ; a la VRAM
	add hl,de			;bacc
	ld a,(hl)			;bacd
	out (098h),a		;bace   ; a la VRAM
	add hl,de			;bad0
	ld a,(hl)			;bad1
	out (098h),a		;bad2   ; a la VRAM
	add hl,de			;bad4
	ld a,(hl)			;bad5
	out (098h),a		;bad6   ; a la VRAM
	pop hl			;bad8   ; la columna siguiente
	inc l			;bad9   ; la casilla siguiente
	dec c			;bada
	jp nz,vuelca_los_dibujos_3		;badb   ; las 26
	ei			;bade
	pop de			;badf
	inc d			;bae0
	inc h			;bae1   ; 256 bytes: ocho lineas del bufer
	ld a,l			;bae2   ; la fila siguiente
	sub 01ah		;bae3   ; vuelve a la primera columna
	ld l,a			;bae5
	djnz vuelca_los_dibujos_2		;bae6
	ret			;bae8
vuelca_los_colores:		; Los cinco de arriba: los del fondo lejano
	ld hl,06810h		;bae9   ; fila 8, columna 2
	ld de,08f04h		;baec   ; el primer color que se ve
	ld b,005h		;baef   ; cinco filas
vuelca_los_colores_2:
	di			;baf1
	ld a,l			;baf2
	out (099h),a		;baf3   ; al VDP, la direccion, parte baja
	ld a,h			;baf5
	out (099h),a		;baf6   ; la parte alta: para escribir
	ld c,01ah		;baf8
vuelca_los_colores_3:
	ld a,(de)			;bafa   ; ocho lineas del mismo color
	out (098h),a		;bafb   ; a la VRAM
	nop			;bafd
	ld a,(de)			;bafe
	out (098h),a		;baff   ; a la VRAM
	nop			;bb01
	ld a,(de)			;bb02
	out (098h),a		;bb03   ; a la VRAM
	nop			;bb05
	ld a,(de)			;bb06
	out (098h),a		;bb07   ; a la VRAM
	nop			;bb09
	ld a,(de)			;bb0a
	out (098h),a		;bb0b   ; a la VRAM
	nop			;bb0d
	ld a,(de)			;bb0e
	out (098h),a		;bb0f   ; a la VRAM
	nop			;bb11
	ld a,(de)			;bb12
	out (098h),a		;bb13   ; a la VRAM
	nop			;bb15
	ld a,(de)			;bb16
	out (098h),a		;bb17   ; a la VRAM
	inc e			;bb19
	dec c			;bb1a   ; la casilla siguiente
	jp nz,vuelca_los_colores_3		;bb1b
	ei			;bb1e
	inc h			;bb1f
	ld a,e			;bb20
	add a,006h		;bb21   ; la fila siguiente: 32 menos 26
	ld e,a			;bb23
	djnz vuelca_los_colores_2		;bb24
	ret			;bb26

; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
menu:
	call borra_la_pantalla		;bb27
	call musica		;bb2a   ; la musica
	ld hl,0020ah		;bb2d   ; fila 2, columna 10
	ld de,06413h		;bb30   ; el rotulo TRACER
	scf			;bb33   ; con colores
	call pinta_un_dibujo		;bb34
	ld c,002h		;bb37   ; el degradado 2
	ld de,0d832h		;bb39   ; la firma de Zeus Software
	ld h,012h		;bb3c   ; fila 18, columna 6
	ld l,006h		;bb3e
	call escribe_en		;bb40
	ld de,0d846h		;bb43   ; la de Dinamic
	ld h,013h		;bb46   ; fila 19, columna 6
	ld l,006h		;bb48
	call escribe_en		;bb4a
menu_pinta:
	call borra_el_menu		;bb4d   ; borra lo de en medio
	ld hl,00a02h		;bb50   ; el rotulo ZEUS, a los dos lados
	ld de,05b50h		;bb53   ; ZEUS a la izquierda, en la fila 10
	scf			;bb56
	call pinta_un_dibujo		;bb57
	ld hl,00a16h		;bb5a   ; y a la derecha
	ld de,05b50h		;bb5d
	scf			;bb60
	call pinta_un_dibujo		;bb61
	call pinta_las_opciones		;bb64   ; las opciones
	call pinta_la_flecha		;bb67   ; la flecha
	halt			;bb6a
	call pon_los_nombres		;bb6b
	call pantalla_encendida		;bb6e
	call espera_a_que_suelte		;bb71
menu_teclas:
	ld a,001h		;bb74   ; tecla 1
	call tecla_pulsada		;bb76
	call z,menu_teclado		;bb79   ; tecla 2
	ld a,002h		;bb7c   ; JOYSTICK
	call tecla_pulsada		;bb7e
	call z,menu_palanca		;bb81   ; tecla 3
	ld a,003h		;bb84   ; DEFINIR
	call tecla_pulsada		;bb86
	call z,menu_teclas_nuevas		;bb89
	xor a			;bb8c   ; tecla 0: a jugar
	call tecla_pulsada		;bb8d
	jp nz,menu_teclas		;bb90   ; ninguna
	ld hl,0d18eh		;bb93   ; calla la musica
	ld (09798h),hl		;bb96   ; guarda la rutina de la interrupcion
	ret			;bb99
menu_teclado:
	ld b,000h		;bb9a
	jp menu_mandos		;bb9c
menu_palanca:
	ld b,001h		;bb9f
menu_mandos:
	ld a,(0be17h)		;bba1   ; 0, teclado; 1, palanca
	cp b			;bba4   ; los que ya hay
	ret z			;bba5   ; ya estaba
	ld a,b			;bba6
	ld (0be17h),a		;bba7   ; guarda 0, teclado; 1, palanca
	call pinta_la_flecha		;bbaa
	halt			;bbad
	jp espera_a_que_suelte		;bbae
menu_teclas_nuevas:
	call borra_el_menu		;bbb1
	call pinta_los_nombres_de_las_teclas		;bbb4
	halt			;bbb7
	call pon_los_nombres		;bbb8
	call redefine_las_teclas		;bbbb
	xor a			;bbbe   ; se juega con el teclado
	ld (0be17h),a		;bbbf   ; guarda 0, teclado; 1, palanca
	ld b,04bh		;bbc2   ; un segundo y medio, a 50 Hz
	call espera_b_interrupciones		;bbc4
	jp menu_pinta		;bbc7
borra_el_menu:		; De la fila 8 a la 15
	halt			;bbca
	ld hl,01900h		;bbcb
	ld bc,00100h		;bbce   ; esconde las filas 8 a 15
	xor a			;bbd1   ; 256 casillas
	call rellena_vram		;bbd2
	ld hl,00800h		;bbd5   ; los dibujos del tercio de en medio
	ld b,h			;bbd8
	ld c,l			;bbd9
	xor a			;bbda   ; y los colores
	call rellena_vram		;bbdb
	ld hl,02800h		;bbde
	ld bc,00800h		;bbe1
	xor a			;bbe4
	jp rellena_vram		;bbe5
pinta_las_opciones:		; Cada opcion son dos textos seguidos: el numero y el rotulo
	ld c,000h		;bbe8   ; el degradado 0, para el numero
	ld de,0bcceh		;bbea   ; el 1, delante de TECLADO
	ld hl,0080bh		;bbed
	call escribe_en		;bbf0
	ld c,001h		;bbf3
	ld hl,0080ch		;bbf5   ; y el 1, para el rotulo
	call escribe_en		;bbf8
	ld c,000h		;bbfb
	ld de,0bcd7h		;bbfd
	ld hl,00a0bh		;bc00
	call escribe_en		;bc03
	ld c,001h		;bc06
	ld hl,00a0ch		;bc08
	call escribe_en		;bc0b
	ld c,000h		;bc0e
	ld de,0bce1h		;bc10   ; DEFINIR
	ld hl,00c0bh		;bc13
	call escribe_en		;bc16
	ld c,001h		;bc19
	ld hl,00c0ch		;bc1b
	call escribe_en		;bc1e
	ld c,000h		;bc21
	ld de,0bceah		;bc23   ; EMPEZAR
	ld hl,00e0bh		;bc26
	call escribe_en		;bc29
	ld c,001h		;bc2c
	ld hl,00e0ch		;bc2e
	jp escribe_en		;bc31
pinta_los_nombres_de_las_teclas:
	ld b,007h		;bc34   ; siete teclas
	ld c,000h		;bc36   ; columna 6
	ld hl,00806h		;bc38   ; fila 8, columna 6
	ld de,0bcf3h		;bc3b   ; IZQUIERDA
pinta_los_nombres_de_las_teclas_2:
	push hl			;bc3e
	push bc			;bc3f
	call escribe_en		;bc40
	pop bc			;bc43
	pop hl			;bc44
	inc h			;bc45   ; la fila de abajo
	djnz pinta_los_nombres_de_las_teclas_2		;bc46
	ret			;bc48
pinta_la_flecha:		; Una > delante de la opcion elegida y un espacio delante de la otra
	ld de,0bc6dh		;bc49
	ld a,(0be17h)		;bc4c   ; las tres letras: espacio, flecha, espacio
	and a			;bc4f
	jp nz,pinta_la_flecha_2		;bc50   ; palanca: espacio y flecha
	inc de			;bc53
pinta_la_flecha_2:
	ld hl,0080ch		;bc54   ; delante de TECLADO
	call casilla_a_vram		;bc57
	ld c,003h		;bc5a
	ld a,(de)			;bc5c
	inc de			;bc5d
	push de			;bc5e
	call escribe_una_letra		;bc5f
	pop de			;bc62
	ld hl,00a0ch		;bc63   ; delante de JOYSTICK
	call casilla_a_vram		;bc66
	ld a,(de)			;bc69
	jp escribe_una_letra		;bc6a

; ----------------------------------------------------------------------
; DATOS texto_flecha: Espacio, flecha y espacio
;   0xbc6d..0xbc70  (3 bytes)
DATA_texto_flecha:
	defb 020h,03eh,020h	; bc6d

; ======================================================================
; CODIGO 0xbc70..0xbcce  (94 bytes)
; ======================================================================


redefine_las_teclas:		; No deja repetir una tecla
	ld hl,0bd7fh		;bc70   ; la tecla de izquierda
	ld bc,00007h		;bc73   ; siete teclas
	ld a,0ffh		;bc76   ; sin definir
	call rellena		;bc78
	ld b,007h		;bc7b
	ld c,003h		;bc7d
	ld h,008h		;bc7f   ; fila 8, columna 24
	ld l,018h		;bc81
	call casilla_a_vram		;bc83
	ld de,0bd7fh		;bc86   ; la tecla de izquierda
redefine_las_teclas_2:
	exx			;bc89
	call lee_una_tecla		;bc8a
	call tecla_repetida		;bc8d   ; espera una tecla
	exx			;bc90
	jp z,redefine_las_teclas_2		;bc91   ; ya esta puesta: otra
	ex af,af'			;bc94
	halt			;bc95
	ex af,af'			;bc96
	ld (de),a			;bc97   ; la guarda
	inc de			;bc98
	push bc			;bc99
	push de			;bc9a
	call nombre_de_la_tecla		;bc9b   ; su nombre, dos letras
	exx			;bc9e
	ld a,(de)			;bc9f   ; la primera letra
	inc de			;bca0
	exx			;bca1
	call escribe_una_letra		;bca2
	exx			;bca5
	ld a,(de)			;bca6   ; la segunda
	exx			;bca7
	call escribe_una_letra		;bca8
	pop de			;bcab
	pop bc			;bcac
	inc h			;bcad
	ld a,l			;bcae   ; la fila de abajo
	sub 010h		;bcaf   ; debajo
	ld l,a			;bcb1
	djnz redefine_las_teclas_2		;bcb2
	ret			;bcb4
tecla_repetida:
	ld hl,0bd7fh		;bcb5   ; la tecla de izquierda
	ld b,007h		;bcb8
tecla_repetida_2:
	cp (hl)			;bcba   ; igual que esta: repetida
	ret z			;bcbb   ; la siguiente
	inc hl			;bcbc
	djnz tecla_repetida_2		;bcbd
	inc b			;bcbf   ; Z apagada: no esta
	ret			;bcc0
nombre_de_la_tecla:		; Dos letras por tecla, en el orden del teclado
	exx			;bcc1
	sla a		;bcc2   ; dos letras por tecla
	ld l,a			;bcc4
	ld h,000h		;bcc5
	ld de,0bd87h		;bcc7   ; la tabla de nombres
	add hl,de			;bcca
	ex de,hl			;bccb
	exx			;bccc
	ret			;bccd

; ----------------------------------------------------------------------
; DATOS textos_menu: TECLADO, JOYSTICK, DEFINIR y EMPEZAR. La ultima letra de
;   cada texto lleva el bit 7
;   0xbcce..0xbcf3  (37 bytes)
DATA_textos_menu:
	defb 0b1h,020h,054h,045h,043h,04ch,041h,044h,0cfh	; bcce  . TECLAD.
	defb 0b2h,020h,04ah,04fh,059h,053h,054h,049h,043h,0cbh	; bcd7  . JOYSTIC.
	defb 0b3h,020h,044h,045h,046h,049h,04eh,049h,0d2h	; bce1  . DEFINI.
	defb 0b0h,020h,045h,04dh,050h,045h,05ah,041h,0d2h	; bcea  . EMPEZA.

; ----------------------------------------------------------------------
; DATOS textos_teclas: Los nombres de las siete teclas, de 20 letras cada uno
;   0xbcf3..0xbd7f  (140 bytes)
DATA_textos_teclas:
	defb 049h,05ah,051h,055h,049h,045h,052h,044h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0aeh	; bcf3  IZQUIERDA          .
	defb 044h,045h,052h,045h,043h,048h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0aeh	; bd07  DERECHA            .
	defb 041h,052h,052h,049h,042h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0aeh	; bd1b  ARRIBA             .
	defb 041h,042h,041h,04ah,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0aeh	; bd2f  ABAJO              .
	defb 044h,049h,053h,050h,041h,052h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0aeh	; bd43  DISPARO            .
	defb 052h,045h,049h,04eh,049h,043h,049h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0aeh	; bd57  REINICIO           .
	defb 050h,041h,055h,053h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0aeh	; bd6b  PAUSA              .

; ----------------------------------------------------------------------
; DATOS teclas: Izquierda O, derecha P, arriba Q, abajo A, disparo espacio,
;   reinicio ESC, pausa STOP: la fila por ocho mas el bit
;   0xbd7f..0xbd86  (7 bytes)
DATA_teclas:
	defb 024h,025h,026h,016h,040h,03ah,03ch	; bd7f

; ----------------------------------------------------------------------
; DATOS tecla_de_sobra: SELECT: una octava tecla que nadie mira
;   0xbd86..0xbd87  (1 bytes)
DATA_tecla_de_sobra:
	defb 03eh	; bd86

; ----------------------------------------------------------------------
; DATOS nombres_teclas: Dos letras por tecla, en el orden del teclado: 9 filas
;   de 8
;   0xbd87..0xbe17  (144 bytes)
DATA_nombres_teclas:
	defb 020h,030h,020h,031h,020h,032h,020h,033h,020h,034h,020h,035h,020h,036h,020h,037h	; bd87   0 1 2 3 4 5 6 7
	defb 020h,038h,020h,039h,04dh,045h,049h,047h,049h,047h,043h,057h,043h,04fh,04dh,041h	; bd97   8 9MEIGIGCWCOMA
	defb 041h,053h,043h,032h,04dh,045h,04dh,041h,045h,04eh,047h,055h,020h,041h,020h,042h	; bda7  ASC2MEMAENGU A B
	defb 020h,043h,020h,044h,020h,045h,020h,046h,020h,047h,020h,048h,020h,049h,020h,04ah	; bdb7   C D E F G H I J
	defb 020h,04bh,020h,04ch,020h,04dh,020h,04eh,020h,04fh,020h,050h,020h,051h,020h,052h	; bdc7   K L M N O P Q R
	defb 020h,053h,020h,054h,020h,055h,020h,056h,020h,057h,020h,058h,020h,059h,020h,05ah	; bdd7   S T U V W X Y Z
	defb 053h,048h,043h,054h,047h,052h,043h,041h,043h,04fh,046h,031h,046h,032h,046h,033h	; bde7  SHCTGRCACOF1F2F3
	defb 046h,034h,046h,035h,045h,053h,054h,041h,053h,054h,042h,053h,053h,045h,052h,045h	; bdf7  F4F5ESTASTBSSERE
	defb 053h,050h,048h,04fh,049h,04eh,044h,045h,043h,04ch,043h,055h,043h,044h,043h,052h	; be07  SPHOINDECLCUCDCR

; ----------------------------------------------------------------------
; DATOS mandos: 0, teclado; 1, palanca
;   0xbe17..0xbe18  (1 bytes)
DATA_mandos:
	defb 000h	; be17

; ======================================================================
; CODIGO 0xbe18..0xbfbe  (422 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PANTALLA DE LOS PLANETAS =====
; ----------------------------------------------------------------------
pinta_la_pantalla:		; Lo que no cambia: el rotulo, el marco y nada en medio
	ld h,014h		;be18   ; fila 20, columna 11
	ld l,00bh		;be1a   ; columna 11
	ld de,05c72h		;be1c   ; el tablero de abajo
	scf			;be1f   ; con colores
	call pinta_un_dibujo		;be20
	call pinta_el_marco		;be23
	call borra_el_centro		;be26
	jp pantalla_encendida		;be29
los_planetas:
	ld hl,0b0c0h		;be2c   ; con el marcador en marcha
	ld (09798h),hl		;be2f   ; guarda la rutina de la interrupcion
	ld h,016h		;be32   ; fila 22, columna 2
	ld l,002h		;be34   ; columna 2
	ld de,0c31ah		;be36
	ld c,080h		;be39   ; color de atributo 0, negro sobre negro: no se ven
	call escribe_en		;be3b   ; un renglon de flechas (la letra = de este juego es una flecha hacia arriba)
	ld h,017h		;be3e   ; la fila de abajo
	ld l,002h		;be40
	ld de,0c31ah		;be42
	call escribe_en		;be45
	halt			;be48
	ld hl,018a0h		;be49   ; esconde el centro mientras pinta
	ld bc,001e0h		;be4c   ; quince filas
	xor a			;be4f
	call rellena_vram		;be50
	call borra_el_centro		;be53   ; borra el centro
	ld b,032h		;be56   ; 50 interrupciones
	call espera_b_interrupciones		;be58   ; un segundo, a 50 Hz
	call pinta_los_planetas		;be5b   ; los tres planetas y sus nombres
	call prepara_el_punto_de_mira		;be5e   ; el punto de mira
	halt			;be61
	call pon_los_nombres		;be62
los_planetas_suelta:		; Que suelte el disparo del menu
	ld a,(0bd83h)		;be65   ; la tecla de disparo
	call tecla_pulsada		;be68
	jp z,los_planetas_suelta		;be6b   ; sigue pulsada
	jp mueve_el_punto_de_mira		;be6e
pinta_los_planetas:
	ld de,05e5ah		;be71   ; Zorax
	ld h,006h		;be74   ; fila 6, columna 3
	ld l,003h		;be76
	scf			;be78
	call pinta_un_dibujo		;be79
	ld de,05f3dh		;be7c   ; Alfard
	ld h,007h		;be7f   ; fila 7, columna 22
	ld l,016h		;be81
	scf			;be83
	call pinta_un_dibujo		;be84
	ld de,05fcfh		;be87   ; Grisum, la parte de arriba
	ld h,00ah		;be8a   ; fila 10, columna 15
	ld l,00fh		;be8c
	scf			;be8e
	call pinta_un_dibujo		;be8f
	ld de,06007h		;be92   ; Grisum
	ld h,00ch		;be95   ; fila 12, columna 12
	ld l,00ch		;be97
	scf			;be99
	call pinta_un_dibujo		;be9a
	ld c,004h		;be9d   ; los nombres, solo los que quedan
	ld de,0c303h		;be9f   ; ZORAX
	ld h,00bh		;bea2
	ld l,004h		;bea4
	ld a,(0c367h)		;bea6   ; 0xFF: Zorax destruido
	and a			;bea9   ; si queda
	call z,escribe_en		;beaa
	ld de,0c308h		;bead   ; ALFARD
	ld h,00bh		;beb0
	ld l,015h		;beb2
	ld a,(0c368h)		;beb4   ; 0xFF: Alfard destruido
	and a			;beb7   ; si queda
	call z,escribe_en		;beb8
	ld de,0c30eh		;bebb   ; GRISUM
	ld h,012h		;bebe
	ld l,00ch		;bec0
	ld a,(0c369h)		;bec2   ; 0xFF: Grisum destruido
	and a			;bec5   ; si queda
	call z,escribe_en		;bec6
	ret			;bec9
prepara_el_punto_de_mira:
	ld hl,0c325h		;beca   ; las fichas del punto de mira
	ld b,00dh		;becd   ; trece fichas: el punto de mira y su estela
prepara_el_punto_de_mira_2:
	ld (hl),040h		;becf   ; Y 64, X 112
	inc hl			;bed1
	ld (hl),070h		;bed2   ; Y y X; deja el dibujo y el color
	inc hl			;bed4
	inc hl			;bed5
	inc hl			;bed6
	djnz prepara_el_punto_de_mira_2		;bed7
	xor a			;bed9
	ld (0c359h),a		;beda   ; guarda la velocidad del punto de mira en X
	ld (0c35ah),a		;bedd   ; guarda la velocidad del punto de mira en Y
	ld iy,0c325h		;bee0   ; cuatro fichas, de cuatro en cuatro: 0, 4, 8 y 12
	ld (iy+002h),000h		;bee4   ; cuatro sprites: blanco, azul claro, azul y azul oscuro
	ld (iy+003h),00fh		;bee8   ; su color
	ld (iy+012h),000h		;beec
	ld (iy+013h),007h		;bef0
	ld (iy+022h),000h		;bef4
	ld (iy+023h),005h		;bef8
	ld (iy+032h),000h		;befc
	ld (iy+033h),004h		;bf00
	ret			;bf04
mueve_el_punto_de_mira:		; Una vuelta: hasta que elige o pulsa REINICIO
	halt			;bf05
	call lee_los_mandos		;bf06
	ld c,a			;bf09
	rr c		;bf0a
	call nc,mira_a_la_derecha		;bf0c   ; derecha
	rr c		;bf0f
	call nc,mira_a_la_izquierda		;bf11   ; izquierda
	rr c		;bf14
	call nc,mira_abajo		;bf16   ; arriba y abajo
	rr c		;bf19
	call nc,mira_arriba		;bf1b
	rr c		;bf1e
	call nc,elige_el_planeta		;bf20   ; disparo
	ld a,(0c359h)		;bf23   ; la velocidad del punto de mira en X
	sra a		;bf26   ; avanza la dieciseisava parte de la velocidad
	sra a		;bf28   ; en dieciseisavos
	sra a		;bf2a
	sra a		;bf2c
	add a,(iy+001h)		;bf2e   ; su X
	ld (iy+001h),a		;bf31   ; su X
	ld a,(0c35ah)		;bf34   ; la velocidad del punto de mira en Y
	sra a		;bf37   ; en dieciseisavos
	sra a		;bf39
	sra a		;bf3b
	sra a		;bf3d
	add a,(iy+000h)		;bf3f   ; su Y
	ld (iy+000h),a		;bf42   ; su Y
	call frena_el_punto_de_mira		;bf45
	call limites_del_punto_de_mira		;bf48
	call pinta_el_punto_de_mira		;bf4b
	call estela		;bf4e
	call luz_de_mayusculas		;bf51
	ld a,(0bd84h)		;bf54   ; la tecla de reinicio
	call tecla_pulsada		;bf57   ; REINICIO
	jp nz,mueve_el_punto_de_mira		;bf5a   ; no: sigue
	call guarda_el_marco		;bf5d
	ld hl,01b00h		;bf60   ; guarda el marco
	ld bc,00034h		;bf63   ; quita los sprites
	ld a,0e0h		;bf66
	call rellena_vram		;bf68
	ld a,0ffh		;bf6b
	call 00132h		;bf6d   ; BIOS CHGCAP - Alternates the CAPS lamp status | apaga la luz de mayusculas
	ld sp,(09af7h)		;bf70   ; la pila del principio, para volver al menu desde cualquier sitio
	jp vuelve_al_menu		;bf74
luz_de_mayusculas:		; Parpadea cuando el punto de mira esta encima de un planeta que se puede elegir
	ld a,(0bfbeh)		;bf77   ; cuenta para que la luz de mayusculas parpadee
	inc a			;bf7a
	ld (0bfbeh),a		;bf7b   ; guarda cuenta para que la luz de mayusculas parpadee
	bit 3,a		;bf7e   ; ocho vueltas si y ocho no
	jp z,luz_de_mayusculas_2		;bf80   ; toca apagarla
	ld iy,0c325h		;bf83   ; las fichas del punto de mira
	ld a,(iy+000h)		;bf87   ; el centro del punto de mira
	add a,008h		;bf8a   ; su Y
	ld l,a			;bf8c
	ld a,(iy+001h)		;bf8d   ; su X
	add a,008h		;bf90   ; su X
	ld h,a			;bf92
	call sitio_en_la_vram		;bf93
	call a_los_colores		;bf96
	call 0004ah		;bf99   ; BIOS RDVRM - Reads the content of VRAM | el color de lo que hay debajo
	and 0f0h		;bf9c   ; el color de la tinta
	jp z,luz_de_mayusculas_2		;bf9e   ; nada
	cp 080h		;bfa1   ; rojos y magenta: no hay planeta
	jp z,luz_de_mayusculas_2		;bfa3   ; rojo
	cp 060h		;bfa6
	jp z,luz_de_mayusculas_2		;bfa8   ; rojo oscuro
	cp 090h		;bfab
	jp z,luz_de_mayusculas_2		;bfad   ; rojo claro
	cp 0d0h		;bfb0
	jp z,luz_de_mayusculas_2		;bfb2   ; magenta
	xor a			;bfb5
	jp 00132h		;bfb6   ; BIOS CHGCAP - Alternates the CAPS lamp status | la enciende
luz_de_mayusculas_2:
	ld a,0ffh		;bfb9
	jp 00132h		;bfbb   ; BIOS CHGCAP - Alternates the CAPS lamp status

; ----------------------------------------------------------------------
; DATOS cuenta_luz: Para la luz de mayusculas
;   0xbfbe..0xbfbf  (1 bytes)
DATA_cuenta_luz:
	defb 000h	; bfbe

; ======================================================================
; CODIGO 0xbfbf..0xc303  (836 bytes)
; ======================================================================


limites_del_punto_de_mira:
	call limite_de_abajo		;bfbf
	call limite_de_la_izquierda		;bfc2
	call limite_de_la_derecha		;bfc5
	ld a,(iy+000h)		;bfc8   ; su Y
	cp 027h		;bfcb   ; el borde de arriba
	ret nc			;bfcd   ; no ha llegado
	ld (iy+000h),027h		;bfce   ; su Y
	xor a			;bfd2
	ld (0c35ah),a		;bfd3   ; guarda la velocidad del punto de mira en Y
	ret			;bfd6
limite_de_abajo:
	ld a,(iy+000h)		;bfd7   ; su Y
	cp 091h		;bfda   ; la linea 144
	ret c			;bfdc
	ld (iy+000h),090h		;bfdd   ; su Y
	xor a			;bfe1
	ld (0c35ah),a		;bfe2   ; guarda la velocidad del punto de mira en Y
	ret			;bfe5
limite_de_la_izquierda:
	ld a,(iy+001h)		;bfe6   ; su X
	cp 010h		;bfe9   ; el borde izquierdo
	ret nc			;bfeb
	ld (iy+001h),010h		;bfec   ; su X
	xor a			;bff0
	ld (0c359h),a		;bff1   ; guarda la velocidad del punto de mira en X
	ret			;bff4
limite_de_la_derecha:
	ld a,(iy+001h)		;bff5   ; su X
	cp 0d1h		;bff8   ; el borde derecho
	ret c			;bffa
	ld (iy+001h),0d0h		;bffb   ; su X
	xor a			;bfff
	ld (0c359h),a		;c000   ; guarda la velocidad del punto de mira en X
	ret			;c003
frena_el_punto_de_mira:
	call frena_en_vertical		;c004   ; en vertical
	ld a,(0d53bh)		;c007   ; en horizontal: con las dos teclas o con ninguna
	and 003h		;c00a   ; los dos bits de lado
	jp z,frena_el_punto_de_mira_2		;c00c
	cp 003h		;c00f   ; las dos sueltas
	ret nz			;c011
frena_el_punto_de_mira_2:
	ld a,(0c359h)		;c012   ; la velocidad del punto de mira en X
	and a			;c015   ; parado
	ret z			;c016
	jp p,frena_el_punto_de_mira_3		;c017
	inc a			;c01a   ; hacia la izquierda: un poco menos
	ld (0c359h),a		;c01b   ; guarda la velocidad del punto de mira en X
	ret			;c01e
frena_el_punto_de_mira_3:
	dec a			;c01f   ; hacia la derecha: un poco menos
	ld (0c359h),a		;c020   ; guarda la velocidad del punto de mira en X
	ret			;c023
frena_en_vertical:
	ld a,(0d53bh)		;c024   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	and 00ch		;c027   ; los dos bits de arriba y abajo
	jp z,frena_en_vertical_2		;c029
	cp 00ch		;c02c   ; las dos sueltas
	ret nz			;c02e
frena_en_vertical_2:
	ld a,(0c35ah)		;c02f   ; la velocidad del punto de mira en Y
	and a			;c032   ; parado
	ret z			;c033
	jp p,frena_en_vertical_3		;c034
	inc a			;c037   ; hacia arriba: un poco menos
	ld (0c35ah),a		;c038   ; guarda la velocidad del punto de mira en Y
	ret			;c03b
frena_en_vertical_3:
	dec a			;c03c   ; hacia abajo: un poco menos
	ld (0c35ah),a		;c03d   ; guarda la velocidad del punto de mira en Y
	ret			;c040
estela:		; Cada sprite pasa por donde estaba el de delante, cuatro vueltas despues
	push iy		;c041
	ld iy,0c351h		;c043   ; desde el final
	ld b,00ch		;c047   ; doce posiciones
estela_2:
	ld a,(iy+000h)		;c049   ; su Y
	ld (iy+004h),a		;c04c   ; la Y del que va detras
	ld a,(iy+001h)		;c04f   ; su X
	ld (iy+005h),a		;c052   ; la X del que va detras
	dec iy		;c055   ; la de antes
	dec iy		;c057
	dec iy		;c059
	dec iy		;c05b
	djnz estela_2		;c05d
	pop iy		;c05f
	ret			;c061
pinta_el_punto_de_mira:
	ld hl,05b00h		;c062   ; la tabla de sprites
	di			;c065
	ld a,l			;c066
	out (099h),a		;c067   ; al VDP, la direccion, parte baja
	ld a,h			;c069
	out (099h),a		;c06a   ; la parte alta: para escribir
	push iy		;c06c
	ld c,004h		;c06e   ; cuatro sprites
pinta_el_punto_de_mira_2:
	ld b,004h		;c070   ; Y, X, dibujo y color
pinta_el_punto_de_mira_3:
	ld a,(iy+000h)		;c072   ; su Y
	out (098h),a		;c075   ; a la VRAM
	inc iy		;c077
	djnz pinta_el_punto_de_mira_3		;c079
	ld de,0000ch		;c07b   ; la ficha de cuatro mas alla
	add iy,de		;c07e
	dec c			;c080   ; cuatro sprites
	jp nz,pinta_el_punto_de_mira_2		;c081
	pop iy		;c084
	ei			;c086
	ret			;c087
mira_a_la_izquierda:
	ld a,(0c359h)		;c088   ; la velocidad del punto de mira en X
	sra a		;c08b   ; en la cuarta parte
	sra a		;c08d
	cp 0f8h		;c08f   ; a tope
	ret z			;c091
	ld a,(0c359h)		;c092   ; la velocidad del punto de mira en X
	sub 004h		;c095   ; acelera de cuatro en cuatro
	ld (0c359h),a		;c097   ; guarda la velocidad del punto de mira en X
	ret			;c09a
mira_a_la_derecha:
	ld a,(0c359h)		;c09b   ; la velocidad del punto de mira en X
	sra a		;c09e   ; en la cuarta parte
	sra a		;c0a0
	cp 008h		;c0a2   ; a tope
	ret z			;c0a4
	ld a,(0c359h)		;c0a5   ; la velocidad del punto de mira en X
	add a,004h		;c0a8   ; acelera de cuatro en cuatro
	ld (0c359h),a		;c0aa   ; guarda la velocidad del punto de mira en X
	ret			;c0ad
mira_arriba:
	ld a,(0c35ah)		;c0ae   ; la velocidad del punto de mira en Y
	sra a		;c0b1   ; en la cuarta parte
	sra a		;c0b3
	cp 0f8h		;c0b5   ; a tope
	ret z			;c0b7
	ld a,(0c35ah)		;c0b8   ; la velocidad del punto de mira en Y
	sub 004h		;c0bb   ; acelera de cuatro en cuatro
	ld (0c35ah),a		;c0bd   ; guarda la velocidad del punto de mira en Y
	ret			;c0c0
mira_abajo:
	ld a,(0c35ah)		;c0c1   ; la velocidad del punto de mira en Y
	sra a		;c0c4   ; en la cuarta parte
	sra a		;c0c6
	cp 008h		;c0c8   ; a tope
	ret z			;c0ca
	ld a,(0c35ah)		;c0cb   ; la velocidad del punto de mira en Y
	add a,004h		;c0ce   ; acelera de cuatro en cuatro
	ld (0c35ah),a		;c0d0   ; guarda la velocidad del punto de mira en Y
	ret			;c0d3
elige_el_planeta:		; Lo sabe por el color del punto que hay debajo
	ld iy,0c325h		;c0d4   ; las fichas del punto de mira
	ld a,(iy+000h)		;c0d8   ; el centro del punto de mira
	add a,008h		;c0db   ; su Y
	ld l,a			;c0dd
	ld a,(iy+001h)		;c0de   ; su X
	add a,008h		;c0e1   ; su X
	ld h,a			;c0e3
	call sitio_en_la_vram		;c0e4
	call a_los_colores		;c0e7
	call 0004ah		;c0ea   ; BIOS RDVRM - Reads the content of VRAM | lee el color en la VRAM
	and 0f0h		;c0ed   ; el color de la tinta
	cp 070h		;c0ef   ; celeste o verde: Zorax
	jp z,va_a_zorax		;c0f1   ; celeste
	cp 0c0h		;c0f4
	jp z,va_a_zorax		;c0f6   ; verde oscuro
	cp 040h		;c0f9   ; azules: Alfard
	jp z,va_a_alfard		;c0fb   ; azul oscuro
	cp 050h		;c0fe
	jp z,va_a_alfard		;c100   ; azul claro
	cp 0e0h		;c103
	jp z,va_a_grisum		;c105   ; gris
	cp 0f0h		;c108
	jp z,va_a_grisum		;c10a   ; blanco
	cp 0a0h		;c10d
	jp z,va_a_grisum		;c10f   ; amarillo oscuro
	cp 0b0h		;c112
	jp z,va_a_grisum		;c114   ; amarillo claro
	ret			;c117
va_a_zorax:
	ld a,(0c367h)		;c118   ; 0xFF: Zorax destruido
	and a			;c11b
	ret nz			;c11c   ; ya no existe
	ld a,002h		;c11d   ; dos
	ld (0c36ah),a		;c11f   ; guarda el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	ld hl,0abceh		;c122   ; los cuatro enemigos de Zorax
	ld de,0abbeh		;c125   ; ocho bytes: cuatro direcciones
	ld bc,00008h		;c128
	ldir		;c12b
	ld hl,04000h		;c12d   ; el suelo
	call prepara_el_suelo		;c130
	ld hl,040c0h		;c133   ; las casillas del fondo
	call prepara_las_casillas		;c136
	ld hl,049c0h		;c139   ; el mapa del fondo
	call prepara_el_mapa_del_fondo		;c13c
	ld a,003h		;c13f   ; 300 en el reloj
	call pone_el_reloj		;c141
	ld h,00bh		;c144   ; el nombre, que se tacha
	ld l,004h		;c146   ; fila 11, columna 4, cinco letras
	ld b,005h		;c148
	ld de,09b53h		;c14a   ; la llanura y los colores
	jp aterriza		;c14d
va_a_alfard:
	ld a,(0c368h)		;c150   ; 0xFF: Alfard destruido
	and a			;c153
	ret nz			;c154   ; ya no existe
	ld a,001h		;c155   ; uno
	ld (0c36ah),a		;c157   ; guarda el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	ld hl,0abc6h		;c15a   ; los cuatro enemigos de Alfard
	ld de,0abbeh		;c15d   ; ocho bytes: cuatro direcciones
	ld bc,00008h		;c160
	ldir		;c163
	ld hl,04040h		;c165   ; el suelo
	call prepara_el_suelo		;c168
	ld hl,043c0h		;c16b   ; las casillas del fondo
	call prepara_las_casillas		;c16e
	ld hl,04ec0h		;c171   ; el mapa del fondo
	call prepara_el_mapa_del_fondo		;c174
	ld a,002h		;c177   ; 200 en el reloj
	call pone_el_reloj		;c179
	ld h,00bh		;c17c   ; el nombre
	ld l,015h		;c17e   ; fila 11, columna 21, seis letras
	ld b,006h		;c180
	ld de,09badh		;c182   ; la llanura y los colores
	jp aterriza		;c185
va_a_grisum:		; Solo cuando no quedan los otros dos
	ld a,(0c368h)		;c188   ; 0xFF: Alfard destruido
	and a			;c18b
	ret z			;c18c   ; falta Alfard
	ld a,(0c367h)		;c18d   ; 0xFF: Zorax destruido
	and a			;c190
	ret z			;c191   ; falta Zorax
	ld a,003h		;c192   ; tres
	ld (0c36ah),a		;c194   ; guarda el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	ld hl,0abd6h		;c197   ; los cuatro enemigos de Grisum
	ld de,0abbeh		;c19a   ; ocho bytes: cuatro direcciones
	ld bc,00008h		;c19d
	ldir		;c1a0
	ld hl,04080h		;c1a2   ; el suelo
	call prepara_el_suelo		;c1a5
	ld hl,046c0h		;c1a8   ; las casillas del fondo
	call prepara_las_casillas		;c1ab
	ld hl,053c0h		;c1ae   ; el mapa del fondo
	call prepara_el_mapa_del_fondo		;c1b1
	ld a,004h		;c1b4   ; 400 en el reloj
	call pone_el_reloj		;c1b6
	ld h,012h		;c1b9   ; el nombre
	ld l,00ch		;c1bb   ; fila 18, columna 12, seis letras
	ld b,006h		;c1bd
	ld de,09c07h		;c1bf   ; la llanura y los colores
aterriza:
	push de			;c1c2
	call elegido		;c1c3   ; el nombre, encendido
	call cortina		;c1c6   ; la cortina
	call pon_los_nombres		;c1c9
	pop hl			;c1cc
	ld de,09af9h		;c1cd   ; 90 bytes: la llanura y los colores
	ld bc,0005ah		;c1d0
	ldir		;c1d3
	ld hl,00000h		;c1d5   ; el fondo, desde el principio
	ld (0ba94h),hl		;c1d8   ; guarda por que punto va el fondo lejano
	xor a			;c1db
	ld (0ba98h),a		;c1dc   ; guarda por que punto va la franja del suelo
	ld a,0ffh		;c1df   ; apaga la luz de mayusculas
	call 00132h		;c1e1   ; BIOS CHGCAP - Alternates the CAPS lamp status
	call rotulo_de_fase		;c1e4   ; el rotulo FASE
	di			;c1e7
	call pinta_las_columnas		;c1e8   ; las 32 columnas
	call colores_del_suelo		;c1eb
	call corre_el_fondo_a_la_derecha		;c1ee
	ei			;c1f1
	halt			;c1f2   ; cuantas cabinas tiene, contando la plataforma
	ld a,(0c36ah)		;c1f3   ; el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	dec a			;c1f6
	sla a		;c1f7   ; dos bytes por planeta, el segundo
	inc a			;c1f9
	ld e,a			;c1fa
	ld d,000h		;c1fb
	ld hl,0a7c0h		;c1fd   ; la distancia entre cabinas y cuantas, por planeta
	add hl,de			;c200
	ld a,(hl)			;c201
	dec a			;c202   ; la plataforma no cuenta
	ld b,a			;c203
	ld a,030h		;c204   ; los numeros de las cabinas, desde el 0
	ex af,af'			;c206
	ld hl,01602h		;c207   ; fila 22, columna 2
	call casilla_a_vram		;c20a
	ex af,af'			;c20d
	ld c,081h		;c20e   ; atributo 1: azul
pinta_los_numeros:
	push af			;c210
	push bc			;c211
	call escribe_una_letra		;c212
	pop bc			;c215
	pop af			;c216
	inc a			;c217
	djnz pinta_los_numeros		;c218
	ld a,050h		;c21a   ; una P: la plataforma
	ld c,085h		;c21c   ; atributo 5: celeste
	call escribe_una_letra		;c21e
	ld hl,0d18eh		;c221
	ld (09798h),hl		;c224   ; guarda la rutina de la interrupcion
	pop af			;c227   ; no vuelve al bucle del punto de mira
	ret			;c228
rotulo_de_fase:
	halt			;c229
	ld a,(0c36ah)		;c22a   ; el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	add a,030h		;c22d   ; la cifra, con el bit 7: la ultima letra
	or 080h		;c22f   ; el final del texto
	ld (0c319h),a		;c231   ; guarda la cifra del rotulo FASE
	ld c,002h		;c234   ; fila 12, columna 13
	ld hl,00c0dh		;c236   ; ==== FASE n ====... el rotulo de 0xC314
	ld de,0c314h		;c239
	call escribe_en		;c23c
	ld b,032h		;c23f   ; un segundo, a 50 Hz
	call espera_b_interrupciones		;c241
	jp borra_el_centro		;c244
pone_el_reloj:		; A centenas y nada mas
	ld hl,0b30dh		;c247   ; las unidades del reloj, en dieciseisavos de cifra
	ld de,0b30eh		;c24a   ; las decenas del reloj
	ld bc,00004h		;c24d   ; las cinco, a cero
	ld (hl),000h		;c250
	ldir		;c252
	sla a		;c254   ; la cifra, en la mitad alta
	sla a		;c256
	sla a		;c258
	sla a		;c25a
	ld (0b30fh),a		;c25c   ; guarda las centenas del reloj
	ret			;c25f
cortina:		; Borra el centro por columnas, desde el medio hacia los dos lados
	ld e,00bh		;c260   ; efecto 11: cortina
	call suena		;c262
	ld b,010h		;c265   ; dieciseis pasos
	ld hl,058aeh		;c267   ; columna 21
	ld c,001h		;c26a
cortina_2:
	halt			;c26c
	halt			;c26d
	call borra_una_columna		;c26e
	ld a,l			;c271   ; una columna mas a la derecha... y luego otra a la izquierda, cada vez mas lejos
	add a,c			;c272
	ld l,a			;c273
	call borra_una_columna		;c274
	inc c			;c277
	ld a,l			;c278
	sub c			;c279
	ld l,a			;c27a
	inc c			;c27b
	djnz cortina_2		;c27c
borra_el_centro:		; Las quince filas de debajo del marco
	ld hl,00500h		;c27e
	ld bc,00f00h		;c281   ; quince filas
	xor a			;c284   ; sin punto encendido
	call rellena_vram		;c285
	ld hl,02500h		;c288   ; y sus colores
	ld bc,00f00h		;c28b   ; quince filas
	xor a			;c28e
	jp rellena_vram		;c28f
borra_una_columna:		; Pone el nombre 0, una casilla vacia, en quince filas
	push hl			;c292
	push bc			;c293
	ld b,00fh		;c294   ; quince
borra_una_columna_2:
	di			;c296
	ld a,l			;c297
	out (099h),a		;c298   ; al VDP, la direccion, parte baja
	ld a,h			;c29a
	out (099h),a		;c29b   ; la parte alta: para escribir
	xor a			;c29d
	out (098h),a		;c29e   ; a la VRAM
	ei			;c2a0
	ld a,l			;c2a1   ; la fila de abajo
	add a,020h		;c2a2
	ld l,a			;c2a4
	jp nc,borra_una_columna_3		;c2a5
	inc h			;c2a8
borra_una_columna_3:
	djnz borra_una_columna_2		;c2a9
	pop bc			;c2ab
	pop hl			;c2ac
	ret			;c2ad
elegido:		; Enciende el nombre del planeta y para la estela
	call casilla_a_vram		;c2ae
	call a_los_colores		;c2b1
	di			;c2b4
	ld a,l			;c2b5
	out (099h),a		;c2b6   ; al VDP, la direccion, parte baja
	ld a,h			;c2b8
	out (099h),a		;c2b9   ; la parte alta: para escribir
	sla b		;c2bb   ; ocho lineas por letra
	sla b		;c2bd
	sla b		;c2bf
	ld a,0f4h		;c2c1   ; blanco sobre azul
elegido_2:
	out (098h),a		;c2c3   ; a la VRAM
	nop			;c2c5
	nop			;c2c6
	nop			;c2c7
	nop			;c2c8
	djnz elegido_2		;c2c9
	ei			;c2cb
	ld e,002h		;c2cc   ; efecto 2: recoger, elegir planeta y tiempo a puntos
	call suena		;c2ce
	call espera_a_los_efectos		;c2d1   ; espera al sonido
	ld iy,0c325h		;c2d4   ; las fichas del punto de mira
	ld b,010h		;c2d8   ; dieciseis vueltas para que la estela lo alcance
elegido_3:
	halt			;c2da
	ld l,(iy+000h)		;c2db   ; su Y
	ld h,(iy+001h)		;c2de   ; su X
	push bc			;c2e1
	push hl			;c2e2
	call estela		;c2e3
	pop hl			;c2e6
	ld (iy+000h),l		;c2e7   ; su Y
	ld (iy+001h),h		;c2ea   ; su X
	call pinta_el_punto_de_mira		;c2ed
	pop bc			;c2f0
	djnz elegido_3		;c2f1
	ld hl,01b00h		;c2f3   ; quita los sprites
	ld bc,00034h		;c2f6   ; 52 bytes con un 224: fuera de la pantalla
	ld a,0e0h		;c2f9
	call rellena_vram		;c2fb
	ld b,032h		;c2fe   ; un segundo, a 50 Hz
	jp espera_b_interrupciones		;c300

; ----------------------------------------------------------------------
; DATOS textos_planetas: ZORAX, ALFARD y GRISUM
;   0xc303..0xc314  (17 bytes)
DATA_textos_planetas:
	defb 05ah,04fh,052h,041h,0d8h	; c303
	defb 041h,04ch,046h,041h,052h,0c4h	; c308
	defb 047h,052h,049h,053h,055h,0cdh	; c30e

; ----------------------------------------------------------------------
; DATOS texto_fase: FASE y la cifra, que pone 0xC22F
;   0xc314..0xc31a  (6 bytes)
DATA_texto_fase:
	defb 046h,041h,053h,045h,020h,0b1h	; c314

; ----------------------------------------------------------------------
; DATOS texto_flechas: Once flechas hacia arriba (la letra = es ese dibujo),
;   que se pintan en negro: 0xB4C2 enciende la que toca
;   0xc31a..0xc325  (11 bytes)
DATA_texto_flechas:
	defb 03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,03dh,0bdh	; c31a  ==========.

; ----------------------------------------------------------------------
; DATOS punto_de_mira: Trece posiciones: Y, X, dibujo y color
;   0xc325..0xc359  (52 bytes)
DATA_punto_de_mira:
	defb 000h,000h,000h,000h	; c325
	defb 000h,000h,000h,000h	; c329
	defb 000h,000h,000h,000h	; c32d
	defb 000h,000h,000h,000h	; c331
	defb 000h,000h,000h,000h	; c335
	defb 000h,000h,000h,000h	; c339
	defb 000h,000h,000h,000h	; c33d
	defb 000h,000h,000h,000h	; c341
	defb 000h,000h,000h,000h	; c345
	defb 000h,000h,000h,000h	; c349
	defb 000h,000h,000h,000h	; c34d
	defb 000h,000h,000h,000h	; c351
	defb 000h,000h,000h,000h	; c355

; ----------------------------------------------------------------------
; DATOS velocidad_mira: La del punto de mira: X e Y
;   0xc359..0xc35b  (2 bytes)
DATA_velocidad_mira:
	defb 000h	; c359
	defb 000h	; c35a

; ----------------------------------------------------------------------
; DATOS resto_mira: Doce bytes que nadie lee
;   0xc35b..0xc367  (12 bytes)
DATA_resto_mira:
	defb 000h,000h,000h,000h,001h,002h,003h,004h,005h,006h,007h,0ffh	; c35b  ............

; ----------------------------------------------------------------------
; DATOS planetas: Destruidos: Zorax, Alfard y Grisum; y en cual se esta
;   0xc367..0xc36b  (4 bytes)
DATA_planetas:
	defb 000h	; c367
	defb 000h	; c368
	defb 000h	; c369
	defb 000h	; c36a

; ----------------------------------------------------------------------
; DATOS ceros: 1.300 ceros que nadie lee
;   0xc36b..0xc87f  (1300 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c36b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c38b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3ab  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3cb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3eb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c40b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c42b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c44b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c46b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c48b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4ab  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4cb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c4eb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c50b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c52b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c54b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c56b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c58b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5ab  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5cb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c5eb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c60b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c62b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c64b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c66b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c68b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6ab  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6cb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c6eb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c70b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c72b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c74b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c76b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c78b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c7ab  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c7cb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c7eb  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c80b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c82b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c84b  ................................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c86b  ....................

; ======================================================================
; CODIGO 0xc87f..0xcb74  (757 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DENTRO DE UNA CABINA =====
; Seis ranuras con los cilindros recogidos y tres que rellenar, por orden: rojo, verde y blanco. Derecha e izquierda mueven la marca y disparo mete la
; cilindro. Se sale con disparo desde la septima casilla, la del tanque.
; ----------------------------------------------------------------------
cabina:
	push ix		;c87f
	ld hl,0b0c0h		;c881   ; el marcador sigue en marcha, y con el, el reloj
	ld (09798h),hl		;c884   ; guarda la rutina de la interrupcion
	xor a			;c887
	ld (0ccffh),a		;c888   ; guarda que ranura esta elegida
	ld (0cd01h),a		;c88b   ; guarda 0xFF: las tres ranuras de la cabina estan completas
	call pinta_los_puntos		;c88e
	ld e,001h		;c891   ; efecto 1: arranque, cabina y energia a puntos
	call suena		;c893
	call espera_a_los_efectos		;c896   ; espera al sonido
	call quita_los_sprites		;c899   ; quita los sprites
	call apaga_el_centro		;c89c
	ld hl,0d18eh		;c89f
	ld (09798h),hl		;c8a2   ; guarda la rutina de la interrupcion
	call pinta_la_cabina		;c8a5
	ld hl,0b0c0h		;c8a8   ; el marcador, con la interrupcion
	ld (09798h),hl		;c8ab   ; guarda la rutina de la interrupcion
	call espera_a_que_suelte		;c8ae   ; que no quede ninguna tecla pulsada
	call cabina_abierta		;c8b1
	call junta_los_cilindros		;c8b4   ; junta los cilindros que quedan
	call quita_los_sprites		;c8b7
	call apaga_el_centro		;c8ba
	ld a,0e0h		;c8bd   ; nada que parpadee
	ld (0cd01h),a		;c8bf   ; guarda 0xFF: las tres ranuras de la cabina estan completas
	call repinta_todo		;c8c2   ; el escenario, como estaba
	ld hl,0d18eh		;c8c5
	ld (09798h),hl		;c8c8   ; guarda la rutina de la interrupcion
	pop ix		;c8cb
	halt			;c8cd
	ret			;c8ce
apaga_el_centro:		; Sin colores, y los dibujos borrados
	halt			;c8cf
	ld hl,05900h		;c8d0   ; esconde las filas 8 a 19
	ld bc,00180h		;c8d3   ; 384 casillas
	xor a			;c8d6
	call rellena_vram		;c8d7
	ld hl,04800h		;c8da   ; los dibujos, doce filas
	ld bc,00c00h		;c8dd
	xor a			;c8e0
	call rellena_vram		;c8e1
	ld hl,06800h		;c8e4
	ld bc,00c00h		;c8e7   ; y sus colores
	xor a			;c8ea
	jp rellena_vram		;c8eb
pinta_la_cabina:
	xor a			;c8ee
	ld hl,075c8h		;c8ef
	call pinta_un_color		;c8f2   ; apaga el aviso de cilindro
	ld hl,07400h		;c8f5   ; el bufer, vacio
	ld bc,00c00h		;c8f8   ; 3.072 bytes
	xor a			;c8fb
	call rellena		;c8fc
	call colores_de_la_cabina		;c8ff   ; el fondo de rayas
	call suelo_de_la_cabina		;c902   ; las seis luces de colores
	call figuras_de_la_cabina		;c905   ; la fila de ordenadores
	call vuelca_los_dibujos		;c908   ; a la pantalla
	call puntos_al_azar		;c90b   ; 34 puntos, como un cable
	call dibujos_de_la_cabina		;c90e   ; la maquina y las columnas
	call pinta_los_cilindros		;c911   ; los cilindros recogidos
	call numero_de_la_cabina		;c914   ; el numero de la cabina
	call huecos_de_la_cabina		;c917   ; los huecos
	call marca_de_la_cabina		;c91a   ; la marca
	call ranuras_de_la_cabina		;c91d   ; las tres ranuras
	call ventanas_de_la_cabina		;c920
	halt			;c923
	jp pon_los_nombres		;c924
colores_de_la_cabina:
	ld hl,06810h		;c927   ; fila 8, columna 2
	ld c,00ch		;c92a   ; doce filas
colores_de_la_cabina_2:
	ld b,01ah		;c92c   ; 26 casillas
colores_de_la_cabina_3:
	ld a,007h		;c92e   ; blanco
	call pinta_un_color		;c930
	djnz colores_de_la_cabina_3		;c933   ; la fila siguiente
	ld a,l			;c935
	add a,030h		;c936   ; la fila siguiente: 32 menos 26
	ld l,a			;c938
	jp nc,colores_de_la_cabina_4		;c939
	inc h			;c93c
colores_de_la_cabina_4:
	dec c			;c93d   ; doce filas
	jp nz,colores_de_la_cabina_2		;c93e
	ret			;c941
puntos_al_azar:		; 34 puntos, siempre los mismos: guarda el azar y pone 1000
	ld hl,(0d485h)		;c942   ; el azar
	push hl			;c945
	ld hl,003e8h		;c946   ; siempre el mismo dibujo
	ld (0d485h),hl		;c949   ; guarda el azar
	ld l,042h		;c94c   ; de la linea 66 a la 99
puntos_al_azar_2:
	push hl			;c94e
	call azar		;c94f
	ld a,l			;c952
	pop hl			;c953   ; su X
	ld h,a			;c954   ; la X, al azar
	push hl			;c955
	call cambia_un_punto		;c956   ; la linea siguiente
	pop hl			;c959
	inc l			;c95a
	ld a,l			;c95b
	cp 064h		;c95c
	jp nz,puntos_al_azar_2		;c95e
	pop hl			;c961
	ld (0d485h),hl		;c962   ; guarda el azar
	ret			;c965
suelo_de_la_cabina:		; La llanura de siempre con otros colores (0x9C69)
	ld hl,09af9h		;c966   ; guarda la llanura del planeta
	ld de,07300h		;c969
	ld bc,0005ah		;c96c
	ldir		;c96f   ; los colores de la planta
	ld hl,09c69h		;c971   ; 72 bytes de la llanura de la cabina
	ld de,09af9h		;c974   ; las 40 lineas de la llanura
	ld bc,00048h		;c977
	ldir		;c97a
	call pinta_la_llanura		;c97c
	ld de,09b3ch		;c97f   ; los pinta con esos colores
	call colores_de_la_llanura		;c982
	ld hl,07300h		;c985
	ld de,09af9h		;c988   ; y repone
	ld bc,0005ah		;c98b
	ldir		;c98e
	ret			;c990
dibujos_de_la_cabina:
	ld hl,0080bh		;c991   ; fila 8, columna 11
	ld de,061f3h		;c994   ; la maquina
	scf			;c997
	call pinta_un_dibujo		;c998
	ld hl,01004h		;c99b   ; fila 16, columna 4: una columna cada tres
	ld de,063edh		;c99e
dibujos_de_la_cabina_2:
	push hl			;c9a1
	push de			;c9a2
	scf			;c9a3   ; otra columna
	call pinta_un_dibujo		;c9a4
	pop de			;c9a7
	pop hl			;c9a8
	inc l			;c9a9   ; tres casillas mas alla
	inc l			;c9aa
	inc l			;c9ab
	ld a,l			;c9ac   ; siete columnas
	cp 019h		;c9ad
	jp nz,dibujos_de_la_cabina_2		;c9af
	inc l			;c9b2   ; la ultima, una mas alla
	scf			;c9b3
	jp pinta_un_dibujo		;c9b4
figuras_de_la_cabina:		; Seis cilindros y, detras, el tanque: es la septima casilla, la de salir
	ld ix,0cd02h		;c9b7   ; una ficha para pintar en la cabina
	ld (ix+002h),088h		;c9bb   ; su Y
	ld (ix+008h),026h		;c9bf   ; su X en la pantalla; 0xFF, fuera
	ld (ix+005h),0ffh		;c9c3   ; en el suelo
	ld (ix+006h),007h		;c9c7   ; su tipo
	ld hl,0293eh		;c9cb   ; el dibujo 0x293E: el de un tipo 9, un cilindro
	ld (ix+009h),l		;c9ce   ; su dibujo, parte baja
	ld (ix+00ah),h		;c9d1   ; su dibujo, parte alta
	ld a,006h		;c9d4   ; seis
figuras_de_la_cabina_2:
	ex af,af'			;c9d6
	call pinta_24x16		;c9d7
	ld a,(ix+008h)		;c9da   ; 24 puntos mas alla
	add a,018h		;c9dd   ; 24 puntos mas alla
	ld (ix+008h),a		;c9df   ; su X en la pantalla; 0xFF, fuera
	ex af,af'			;c9e2
	dec a			;c9e3   ; seis
	jp nz,figuras_de_la_cabina_2		;c9e4
	inc (ix+008h)		;c9e7   ; su X en la pantalla; 0xFF, fuera
	inc (ix+008h)		;c9ea   ; su X en la pantalla; 0xFF, fuera
	ld hl,0178eh		;c9ed   ; y el tanque
	ld (ix+009h),l		;c9f0   ; su dibujo, parte baja
	ld (ix+00ah),h		;c9f3   ; su dibujo, parte alta
	jp pinta_24x16		;c9f6
pinta_los_cilindros:		; Dos casillas de ancho por dos filas
	ld hl,01105h		;c9f9   ; fila 17, columna 5
	call casilla_a_vram		;c9fc
	call a_los_colores		;c9ff
	ld ix,0b09dh		;ca02   ; las seis ranuras
	ld a,006h		;ca06   ; seis ranuras
pinta_los_cilindros_2:
	push af			;ca08
	ld a,(ix+000h)		;ca09   ; el color del cilindro: 0, sin cilindro; 1, gastado
	cp 001h		;ca0c   ; gastada: negro
	jp nz,pinta_los_cilindros_3		;ca0e
	xor a			;ca11
pinta_los_cilindros_3:
	push hl			;ca12
	call pinta_un_color		;ca13
	call pinta_un_color		;ca16
	ld c,a			;ca19   ; el color
	ld a,l			;ca1a
	add a,0f0h		;ca1b   ; 16 menos: dos casillas atras
	ld l,a			;ca1d
	inc h			;ca1e   ; la fila de abajo
	ld a,c			;ca1f
	call pinta_un_color		;ca20
	call pinta_un_color		;ca23
	pop hl			;ca26
	ld a,l			;ca27   ; tres casillas por ranura
	add a,018h		;ca28
	ld l,a			;ca2a
	inc ix		;ca2b
	pop af			;ca2d   ; la ranura siguiente
	dec a			;ca2e
	jp nz,pinta_los_cilindros_2		;ca2f
	ret			;ca32
numero_de_la_cabina:
	call la_cosa_fija_de_delante		;ca33
	ld hl,0080fh		;ca36   ; fila 8, columna 15
	call casilla_a_vram		;ca39
	inc l			;ca3c   ; la linea 1 de la fila
	ex de,hl			;ca3d
	ld a,(ix+00bh)		;ca3e   ; el numero de cabina
	ld (0cd00h),a		;ca41   ; guarda el numero de la cabina
	call dibujo_del_numero_a_2		;ca44
	jp pinta_cifra		;ca47
huecos_de_la_cabina:		; La fila de la marca: siete sitios
	ld hl,01305h		;ca4a   ; fila 19, columna 5
	call casilla_a_vram		;ca4d
	ld b,007h		;ca50   ; siete sitios
	ld c,080h		;ca52
huecos_de_la_cabina_2:
	ld a,028h		;ca54   ; dos letras: la flecha
	push bc			;ca56
	call escribe_una_letra		;ca57
	ld a,029h		;ca5a   ; la otra mitad
	call escribe_una_letra		;ca5c
	ld a,l			;ca5f
	add a,008h		;ca60   ; una casilla de hueco
	ld l,a			;ca62
	pop bc			;ca63
	djnz huecos_de_la_cabina_2		;ca64
	ret			;ca66
marca_de_la_cabina:
	ld hl,01305h		;ca67
	call casilla_a_vram		;ca6a   ; los apaga todos
	call a_los_colores		;ca6d
	ld b,007h		;ca70   ; siete sitios
marca_de_la_cabina_2:
	xor a			;ca72   ; dos casillas negras
	call pinta_un_color		;ca73
	call pinta_un_color		;ca76
	ld a,l			;ca79
	add a,008h		;ca7a   ; una de hueco
	ld l,a			;ca7c
	djnz marca_de_la_cabina_2		;ca7d
	ld hl,01305h		;ca7f
	call casilla_a_vram		;ca82
	call a_los_colores		;ca85
	ld a,(0ccffh)		;ca88   ; que ranura esta elegida
	and a			;ca8b   ; en el primero
	jp z,enciende_la_marca		;ca8c
	ld b,a			;ca8f
marca_de_la_cabina_3:
	ld a,l			;ca90   ; 24 puntos por sitio
	add a,018h		;ca91
	ld l,a			;ca93
	djnz marca_de_la_cabina_3		;ca94
enciende_la_marca:		; Blanco brillante y magenta brillante; tambien enciende la ranura que toca
	ld a,047h		;ca96
	call pinta_un_color		;ca98
	ld a,043h		;ca9b
	jp pinta_un_color		;ca9d
ranuras_de_la_cabina:
	call cilindros_puestos		;caa0
	ld hl,00e0ch		;caa3   ; fila 14, columna 12
	call casilla_a_vram		;caa6
	call a_los_colores		;caa9
	push hl			;caac
	ld bc,00030h		;caad   ; 48 bytes: seis casillas
	xor a			;cab0   ; seis casillas
	call rellena_vram		;cab1
	ld a,(0cd00h)		;cab4   ; las claves de las diez cabinas
	ld ix,0cd12h		;cab7   ; las claves de las cabinas
	and a			;cabb   ; la primera
	jp z,ranuras_de_la_cabina_3		;cabc
ranuras_de_la_cabina_2:
	inc ix		;cabf   ; tres claves por cabina
	inc ix		;cac1
	inc ix		;cac3
	dec a			;cac5
	jp nz,ranuras_de_la_cabina_2		;cac6
ranuras_de_la_cabina_3:
	pop hl			;cac9
	ld b,003h		;caca   ; tres ranuras
ranuras_de_la_cabina_4:
	bit 7,(ix+000h)		;cacc   ; la primera que falta es la que se enciende
	jp z,enciende_la_marca		;cad0   ; esta es la que toca
	ld a,l			;cad3   ; dos casillas a la derecha
	add a,010h		;cad4
	ld l,a			;cad6
	inc ix		;cad7   ; la clave siguiente
	djnz ranuras_de_la_cabina_4		;cad9

; ----------------------------------------------------------------------
; Las tres puestas: la cabina queda completa y el reloj empieza a correr, si no corria. Despues mira el radar: si todas las casillas de cabina estan
; apagadas y la primera que encuentra encendida es la de la plataforma, ya se puede despegar.
; ----------------------------------------------------------------------
	ld a,0ffh		;cadb   ; completa
	ld (0cd01h),a		;cadd   ; guarda 0xFF: las tres ranuras de la cabina estan completas
	ld (0b312h),a		;cae0   ; el reloj, en marcha
	ld hl,07610h		;cae3   ; fila 22, columna 2
	ld a,(0cd00h)		;cae6   ; el numero de la cabina
	sla a		;cae9   ; su casilla
	sla a		;caeb
	sla a		;caed
	add a,l			;caef
	ld l,a			;caf0
	ld a,007h		;caf1   ; apaga su numero en el radar
	call pinta_un_color		;caf3
	ld hl,07610h		;caf6   ; desde la primera
mira_el_radar:
	call 0004ah		;caf9   ; BIOS RDVRM - Reads the content of VRAM
	and 0f0h		;cafc   ; el color de la tinta
	cp 040h		;cafe   ; azul oscuro: queda una cabina
	ret z			;cb00   ; aun quedan
	cp 050h		;cb01   ; azul claro: la plataforma
	jp z,la_plataforma_esta_lista		;cb03   ; la ultima
	ld a,l			;cb06   ; la casilla de al lado
	add a,008h		;cb07
	ld l,a			;cb09
	jp mira_el_radar		;cb0a
la_plataforma_esta_lista:
	ld (0ccfbh),hl		;cb0d   ; guarda la casilla de la plataforma en el radar
	xor a			;cb10
	ld (0ccfeh),a		;cb11   ; guarda el parpadeo de la plataforma en el radar; 0xFF, aun no se puede despegar
	ret			;cb14
cilindros_puestos:		; Un sprite en cada ranura ya rellena
	ld iy,0cd12h		;cb15   ; las claves de las cabinas
	ld a,(0cd00h)		;cb19   ; el numero de la cabina
	and a			;cb1c   ; la primera
	jp z,cilindros_puestos_3		;cb1d
cilindros_puestos_2:
	inc iy		;cb20   ; tres claves por cabina
	inc iy		;cb22
	inc iy		;cb24
	dec a			;cb26
	jp nz,cilindros_puestos_2		;cb27
cilindros_puestos_3:
	ld ix,0cd02h		;cb2a   ; una ficha para pintar en la cabina
	ld (ix+008h),060h		;cb2e   ; su X en la pantalla; 0xFF, fuera
	ld (ix+002h),058h		;cb32   ; su Y
	ld de,05b00h		;cb36   ; la tabla de sprites
	ld b,003h		;cb39   ; tres ranuras
cilindros_puestos_4:
	push bc			;cb3b
	bit 7,(iy+000h)		;cb3c   ; ya puesta
	call nz,pinta_un_sprite		;cb40
	ld a,(ix+008h)		;cb43   ; su X en la pantalla; 0xFF, fuera
	add a,010h		;cb46   ; 16 puntos mas a la derecha
	ld (ix+008h),a		;cb48   ; su X en la pantalla; 0xFF, fuera
	inc iy		;cb4b   ; la clave siguiente
	ld a,e			;cb4d   ; el sprite siguiente
	add a,004h		;cb4e   ; cuatro bytes por sprite
	ld e,a			;cb50
	pop bc			;cb51
	djnz cilindros_puestos_4		;cb52
	ret			;cb54
pinta_un_sprite:
	di			;cb55
	ld a,e			;cb56
	out (099h),a		;cb57   ; al VDP, la direccion, parte baja
	ld a,d			;cb59
	out (099h),a		;cb5a   ; la parte alta: para escribir
	ld a,(ix+002h)		;cb5c   ; su Y
	out (098h),a		;cb5f   ; a la VRAM
	ld a,(ix+008h)		;cb61   ; su X en la pantalla; 0xFF, fuera
	out (098h),a		;cb64   ; a la VRAM
	ei			;cb66
	ret			;cb67
quita_los_sprites:		; Los pone en la linea 224
	ld hl,0cb74h		;cb68   ; doce bytes: tres sprites
	ld de,05b00h		;cb6b
	ld bc,0000ch		;cb6e
	jp copia_a_la_vram		;cb71

; ----------------------------------------------------------------------
; DATOS sprites_fuera: Tres sprites fuera de la pantalla: el dibujo del
;   cilindro y sus colores, rojo oscuro, verde oscuro y gris
;   0xcb74..0xcb80  (12 bytes)
DATA_sprites_fuera:
	defb 0e0h,000h,004h,006h	; cb74
	defb 0e0h,000h,004h,00ch	; cb78
	defb 0e0h,000h,004h,00eh	; cb7c

; ======================================================================
; CODIGO 0xcb80..0xccfb  (379 bytes)
; ======================================================================


ventanas_de_la_cabina:		; Borra en la pantalla los huecos de las tres ranuras
	ld h,060h		;cb80   ; X 96, Y 88
	ld l,058h		;cb82
	call sitio_en_la_vram		;cb84
	ld b,006h		;cb87   ; seis casillas
ventanas_de_la_cabina_2:
	ld a,l			;cb89   ; las cuatro lineas de abajo
	add a,004h		;cb8a   ; cuatro lineas mas abajo
	ld l,a			;cb8c
	di			;cb8d
	ld a,l			;cb8e
	out (099h),a		;cb8f   ; al VDP, la direccion, parte baja
	ld a,h			;cb91
	out (099h),a		;cb92   ; la parte alta: para escribir
	ld c,004h		;cb94   ; cuatro lineas
ventanas_de_la_cabina_3:
	xor a			;cb96
	out (098h),a		;cb97   ; a la VRAM
	inc l			;cb99
	dec c			;cb9a
	jp nz,ventanas_de_la_cabina_3		;cb9b
	ei			;cb9e
	djnz ventanas_de_la_cabina_2		;cb9f
	ld h,060h		;cba1   ; la fila siguiente, entera
	ld l,060h		;cba3   ; X 96, Y 96, seis casillas
	call sitio_en_la_vram		;cba5
	ld bc,00030h		;cba8
	xor a			;cbab
	jp rellena_vram		;cbac
cabina_abierta:
	ld a,0ffh		;cbaf
	ld (0d53bh),a		;cbb1   ; guarda las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
cabina_vuelta:
	halt			;cbb4
	ld hl,0b30dh		;cbb5   ; las unidades del reloj, en dieciseisavos de cifra
	ld a,(hl)			;cbb8   ; unidades, decenas y centenas
	inc hl			;cbb9
	or (hl)			;cbba
	inc hl			;cbbb
	or (hl)			;cbbc
	jp z,se_acabo_el_tiempo		;cbbd   ; se acabo el tiempo dentro: GAME OVER
	call pausa		;cbc0   ; la pausa
	ld hl,0b0c0h		;cbc3
	ld (09798h),hl		;cbc6   ; guarda la rutina de la interrupcion
	ld a,(0bd84h)		;cbc9   ; la tecla de reinicio
	call tecla_pulsada		;cbcc
	jp nz,cabina_vuelta_1		;cbcf   ; REINICIO: guarda el marco y al menu
	call guarda_el_marco		;cbd2
	call quita_los_sprites		;cbd5
	ld sp,(09af7h)		;cbd8   ; la pila del principio, para volver al menu desde cualquier sitio
	jp vuelve_al_menu		;cbdc
cabina_vuelta_1:
	call lee_los_mandos		;cbdf
	and 003h		;cbe2   ; derecha e izquierda
	jp z,cabina_vuelta		;cbe4
	rra			;cbe7   ; ninguna suelta: nada
	call nc,marca_a_la_derecha		;cbe8   ; derecha
	ld a,(0d53bh)		;cbeb   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	bit 1,a		;cbee   ; izquierda
	call z,marca_a_la_izquierda		;cbf0
	ld a,(0d53bh)		;cbf3   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	bit 4,a		;cbf6   ; disparo
	jp nz,cabina_vuelta		;cbf8   ; no esta pulsado
	ld a,(0ccffh)		;cbfb   ; que ranura esta elegida
	cp 006h		;cbfe   ; la septima casilla: salir
	ret z			;cc00
	ld a,(0cd01h)		;cc01   ; 0xFF: las tres ranuras de la cabina estan completas
	inc a			;cc04   ; 0xFF: ya esta completa
	jp z,cabina_vuelta		;cc05   ; ya esta completa
	ld iy,0b09dh		;cc08   ; las seis ranuras
	ld a,(0ccffh)		;cc0c   ; que ranura esta elegida
	ld e,a			;cc0f
	ld d,000h		;cc10
	add iy,de		;cc12   ; el cilindro de la ranura elegida
	ld a,(iy+000h)		;cc14
	cp (ix+000h)		;cc17   ; la clave que toca
	jp nz,cabina_vuelta		;cc1a   ; no es el color que toca
	set 7,(ix+000h)		;cc1d   ; puesta
	ld (iy+000h),001h		;cc21   ; gastada
	push ix		;cc25
	call pinta_los_cilindros		;cc27
	ld hl,00082h		;cc2a   ; 130 puntos
	call suma_puntos		;cc2d
	call pinta_los_puntos		;cc30
	ld e,00ch		;cc33   ; efecto de cilindro puesto
	call suena		;cc35
	call espera_a_los_efectos		;cc38
	pop ix		;cc3b
	call ranuras_de_la_cabina		;cc3d   ; mira si esta completa
	call pinta_las_ranuras		;cc40
cabina_suelta:		; Que suelte el disparo
	ld a,(0bd83h)		;cc43   ; la tecla de disparo
	call tecla_pulsada		;cc46
	jp z,cabina_suelta		;cc49   ; sigue pulsado
	jp cabina_vuelta		;cc4c
marca_a_la_derecha:
	ld a,(0ccffh)		;cc4f   ; que ranura esta elegida
	inc a			;cc52   ; una a la derecha
	cp 007h		;cc53   ; siete casillas
	jp nz,mueve_la_marca		;cc55
	xor a			;cc58   ; de la ultima, a la primera
mueve_la_marca:
	ld (0ccffh),a		;cc59   ; guarda que ranura esta elegida
	ld e,00dh		;cc5c   ; efecto 13: mover la marca
	push ix		;cc5e
	call suena		;cc60
	call espera_a_los_efectos		;cc63
	pop ix		;cc66
	jp marca_de_la_cabina		;cc68
marca_a_la_izquierda:
	ld a,(0ccffh)		;cc6b   ; que ranura esta elegida
	dec a			;cc6e   ; una a la izquierda
	jp p,mueve_la_marca		;cc6f
	ld a,006h		;cc72   ; de la primera, a la ultima
	jp mueve_la_marca		;cc74
junta_los_cilindros:		; Corre los que quedan hacia la primera ranura
	ld a,006h		;cc77   ; seis veces: una por ranura
junta_los_cilindros_2:
	push af			;cc79
	call quita_una_gastada		;cc7a
	pop af			;cc7d
	dec a			;cc7e
	jp nz,junta_los_cilindros_2		;cc7f
	jp pinta_las_ranuras		;cc82
quita_una_gastada:
	ld ix,0b09dh		;cc85   ; las seis ranuras
	ld b,006h		;cc89   ; seis ranuras
quita_una_gastada_2:
	ld a,(ix+000h)		;cc8b   ; el color del cilindro: 0, sin cilindro; 1, gastado
	cp 001h		;cc8e   ; gastada
	jp z,quita_una_gastada_3		;cc90   ; hay que quitarla
	inc ix		;cc93
	djnz quita_una_gastada_2		;cc95
cuenta_los_cilindros:
	ld ix,0b09dh		;cc97   ; las seis ranuras
	ld b,006h		;cc9b   ; seis ranuras
	ld c,0ffh		;cc9d   ; ninguna aun
cuenta_los_cilindros_2:
	ld a,c			;cc9f
	ld (0b09ch),a		;cca0   ; guarda la ultima ranura ocupada; 0xFF, ninguna
	ld a,(ix+000h)		;cca3   ; el color del cilindro: 0, sin cilindro; 1, gastado
	cp 001h		;cca6   ; esta vacia: hasta aqui
	ret z			;cca8
	inc ix		;cca9
	inc c			;ccab
	djnz cuenta_los_cilindros_2		;ccac   ; un cilindro mas
	ld a,c			;ccae
	ld (0b09ch),a		;ccaf   ; guarda la ultima ranura ocupada; 0xFF, ninguna
	ret			;ccb2
quita_una_gastada_3:
	ld c,b			;ccb3
	dec c			;ccb4   ; no hay ninguna detras
	jp z,cuenta_los_cilindros		;ccb5
	ld b,000h		;ccb8   ; era la ultima
	push ix		;ccba
	pop de			;ccbc
	ld h,d			;ccbd
	ld l,e			;ccbe   ; DE, el hueco; HL, la siguiente
	inc hl			;ccbf
	ldir		;ccc0
	ld a,001h		;ccc2   ; un hueco al final
	ld (de),a			;ccc4   ; vacia
	jp cuenta_los_cilindros		;ccc5
colores_de_la_completa:		; Las tres luces de la maquina cambian al azar cuando esta completa
	ld a,(0ccfdh)		;ccc8   ; parpadeo de los colores de la cabina
	xor 001h		;cccb   ; cambia de 0 a 1
	ld (0ccfdh),a		;cccd   ; una vez de cada dos
	ret nz			;ccd0
	ld hl,00a0ch		;ccd1   ; fila 10, columna 12
	call casilla_a_vram		;ccd4
	call a_los_colores		;ccd7
	ld b,003h		;ccda   ; tres
colores_de_la_completa_2:
	push bc			;ccdc
	push hl			;ccdd
	call azar		;ccde
	ld a,l			;cce1   ; al azar
	and 003h		;cce2   ; cuatro colores
	ld e,a			;cce4
	ld d,000h		;cce5
	ld hl,0aed5h		;cce7   ; los tres colores: 2, 4 y 7
	add hl,de			;ccea   ; su color
	ld a,(hl)			;cceb
	or 040h		;ccec   ; brillante
	pop hl			;ccee
	call pinta_un_color		;ccef
	and 007h		;ccf2   ; y al lado el mismo, sin brillo
	call pinta_un_color		;ccf4
	pop bc			;ccf7
	djnz colores_de_la_completa_2		;ccf8
	ret			;ccfa

; ----------------------------------------------------------------------
; DATOS variables_cabina: La plataforma en el radar, los parpadeos, la ranura
;   elegida, la cabina y si esta completa
;   0xccfb..0xcd02  (7 bytes)
DATA_variables_cabina:
	defw 00000h	; ccfb
	defb 000h	; ccfd
	defb 000h	; ccfe
	defb 000h	; ccff
	defb 000h	; cd00
	defb 000h	; cd01

; ----------------------------------------------------------------------
; DATOS ficha_cabina: Una ficha para los dibujos de la cabina
;   0xcd02..0xcd12  (16 bytes)
DATA_ficha_cabina:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cd02  ................

; ----------------------------------------------------------------------
; DATOS claves: Las tres ranuras de cada una de las diez cabinas
;   0xcd12..0xcd30  (30 bytes)
DATA_claves:
	defb 000h,000h,000h	; cd12
	defb 000h,000h,000h	; cd15
	defb 000h,000h,000h	; cd18
	defb 000h,000h,000h	; cd1b
	defb 000h,000h,000h	; cd1e
	defb 000h,000h,000h	; cd21
	defb 000h,000h,000h	; cd24
	defb 000h,000h,000h	; cd27
	defb 000h,000h,000h	; cd2a
	defb 000h,000h,000h	; cd2d

; ======================================================================
; CODIGO 0xcd30..0xcefb  (459 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS MEJORES MARCAS =====
; ----------------------------------------------------------------------
records:
	call entra_en_la_tabla		;cd30   ; mira si entra
	push iy		;cd33
	call pinta_la_tabla		;cd35
	pop iy		;cd38   ; si entra, pide las iniciales
	call pide_las_iniciales		;cd3a
	call espera_a_que_suelte		;cd3d   ; espera una tecla
	jp espera_una_tecla		;cd40
records_sale:		; Se acabo el plazo: al menu, sin esperar una tecla
	pop hl			;cd43
	ret			;cd44
pinta_la_tabla:
	ld hl,00a09h		;cd45   ; fila 10, columna 9
	ld iy,066a8h		;cd48   ; la tabla
	ld b,009h		;cd4c   ; nueve puestos
	ld c,031h		;cd4e   ; la cifra 1
pinta_la_tabla_2:
	push hl			;cd50
	call casilla_a_vram		;cd51
	push bc			;cd54
	ld a,c			;cd55   ; el numero del puesto
	ld c,000h		;cd56   ; el degradado 0
	call escribe_una_letra		;cd58   ; un espacio
	ld a,020h		;cd5b
	call escribe_una_letra		;cd5d
	ld b,006h		;cd60   ; seis cifras
	ld c,001h		;cd62   ; el degradado 1
pinta_la_tabla_3:
	push bc			;cd64
	ld a,(iy+000h)		;cd65   ; los puntos o la inicial
	add a,030h		;cd68   ; el dibujo de la cifra
	inc iy		;cd6a
	call escribe_una_letra		;cd6c
	pop bc			;cd6f
	djnz pinta_la_tabla_3		;cd70
	ld a,020h		;cd72
	call escribe_una_letra		;cd74   ; otro espacio
	ld b,003h		;cd77   ; tres iniciales
	ld c,004h		;cd79   ; el degradado 4
pinta_la_tabla_4:
	push bc			;cd7b
	ld a,(iy+000h)		;cd7c   ; los puntos o la inicial
	inc iy		;cd7f
	call escribe_una_letra		;cd81   ; la fila siguiente
	pop bc			;cd84
	djnz pinta_la_tabla_4		;cd85
	pop bc			;cd87
	pop hl			;cd88
	inc h			;cd89
	inc c			;cd8a
	djnz pinta_la_tabla_2		;cd8b
	ld hl,00609h		;cd8d   ; el rotulo, encima
	ld de,06413h		;cd90   ; el rotulo TRACER
	scf			;cd93   ; con colores
	call pinta_un_dibujo		;cd94
	halt			;cd97
	jp pon_los_nombres		;cd98
entra_en_la_tabla:
	ld iy,0b57ah		;cd9b   ; los puntos de ahora
	call puntos_a_numero		;cd9f
	ex de,hl			;cda2
	ld iy,066a8h		;cda3   ; la tabla de las mejores marcas
	ld b,009h		;cda7   ; nueve puestos de nueve bytes
entra_en_la_tabla_2:
	push de			;cda9
	call puntos_a_numero		;cdaa
	pop de			;cdad
	sbc hl,de		;cdae
	jp c,entra_en_la_tabla_3		;cdb0   ; es mayor que esta
	push bc			;cdb3
	ld bc,00009h		;cdb4   ; el puesto siguiente
	add iy,bc		;cdb7   ; nueve bytes mas alla
	pop bc			;cdb9
	djnz entra_en_la_tabla_2		;cdba
	xor a			;cdbc   ; no entra
	ld (0cefch),a		;cdbd   ; guarda cuantas marcas quedan por debajo, contando la nueva; 0, no entra
	ret			;cdc0
entra_en_la_tabla_3:
	ld a,b			;cdc1   ; cuantas hay desde ahi, contando la suya
	ld (0cefch),a		;cdc2   ; guarda cuantas marcas quedan por debajo, contando la nueva; 0, no entra
	dec b			;cdc5
	jp z,entra_en_la_tabla_5		;cdc6   ; la ultima: no hay nada que bajar
	xor a			;cdc9
	ld c,009h		;cdca   ; nueve bytes por puesto
entra_en_la_tabla_4:
	add a,c			;cdcc   ; nueve bytes por cada una que baja
	djnz entra_en_la_tabla_4		;cdcd
	ld c,a			;cdcf

; ----------------------------------------------------------------------
; Baja las marcas de detras. El noveno puesto acaba en 0x66F8, y ahi empieza ya la partitura de la musica: con cada marca nueva, su primer byte
; pasa a ser la inicial de otro, y la musica del menu empieza por donde no es.
; ----------------------------------------------------------------------
	ld hl,066efh		;cdd0   ; el final del octavo puesto
	ld de,066f8h		;cdd3   ; el final del noveno, y el primer byte de la musica
	lddr		;cdd6   ; las baja
entra_en_la_tabla_5:
	ld hl,0b57ah		;cdd8   ; los puntos de ahora
	push iy		;cddb
	pop de			;cddd   ; las seis cifras
	ld bc,00006h		;cdde   ; seis cifras
	ldir		;cde1
	ld a,020h		;cde3   ; las iniciales, en blanco
	ld (iy+006h),a		;cde5   ; la inicial
	ld (iy+007h),a		;cde8   ; la segunda inicial
	ld (iy+008h),a		;cdeb   ; la tercera
	ret			;cdee
puntos_a_numero:		; Las cinco primeras cifras en HL: la sexta no cuenta
	ld a,(iy+000h)		;cdef   ; los puntos o la inicial
	inc a			;cdf2   ; una vuelta de mas, que luego se quita
	ld hl,00000h		;cdf3
	ld de,02710h		;cdf6   ; 10.000
puntos_a_numero_2:
	add hl,de			;cdf9   ; suma 10.000 por cada una
	dec a			;cdfa   ; una por cada unidad de la cifra
	jp nz,puntos_a_numero_2		;cdfb
	sbc hl,de		;cdfe   ; le quita la de mas
	ld a,(iy+001h)		;ce00   ; el segundo digito
	inc a			;ce03
	ld de,003e8h		;ce04   ; 1.000
puntos_a_numero_3:
	add hl,de			;ce07   ; suma 1.000 por cada una
	dec a			;ce08
	jp nz,puntos_a_numero_3		;ce09
	sbc hl,de		;ce0c
	ld a,(iy+002h)		;ce0e   ; el tercero
	inc a			;ce11   ; centenas
	ld de,00064h		;ce12
puntos_a_numero_4:
	add hl,de			;ce15   ; suma 100 por cada una
	dec a			;ce16
	jp nz,puntos_a_numero_4		;ce17
	sbc hl,de		;ce1a
	ld a,(iy+003h)		;ce1c   ; el cuarto
	inc a			;ce1f   ; decenas
	ld de,0000ah		;ce20
puntos_a_numero_5:
	add hl,de			;ce23   ; suma 10 por cada una
	dec a			;ce24
	jp nz,puntos_a_numero_5		;ce25
	sbc hl,de		;ce28
	ld a,(iy+004h)		;ce2a   ; el quinto
	inc a			;ce2d
puntos_a_numero_6:
	inc hl			;ce2e   ; y las unidades
	dec a			;ce2f
	jp nz,puntos_a_numero_6		;ce30
	dec hl			;ce33   ; le quita la de mas
	ret			;ce34
pide_las_iniciales:
	ld a,(0cefch)		;ce35   ; cuantas marcas quedan por debajo, contando la nueva; 0, no entra
	and a			;ce38   ; 0: no ha entrado
	ret z			;ce39   ; no ha entrado
	ld b,a			;ce3a
	ld a,013h		;ce3b   ; la fila de su puesto
	sub b			;ce3d   ; fila 19 menos lo que queda
	ld h,a			;ce3e
	ld l,012h		;ce3f   ; columna 18
	ld a,041h		;ce41   ; una A
	ld (0cefbh),a		;ce43   ; guarda la inicial que se ve
	call casilla_a_vram		;ce46
	ld (0cefdh),hl		;ce49   ; guarda donde se pinta la inicial
	ld b,003h		;ce4c   ; tres letras
	ld hl,005dch		;ce4e   ; 1.500 vueltas para elegir
pide_las_iniciales_2:
	push bc			;ce51
	push hl			;ce52
	call lee_los_mandos		;ce53
	ld c,a			;ce56   ; derecha e izquierda
	and 003h		;ce57   ; las dos o ninguna
	jp z,pide_las_iniciales_3		;ce59
	ld a,c			;ce5c
	rra			;ce5d   ; ninguna a los lados, o las dos
	push af			;ce5e
	call nc,letra_siguiente		;ce5f   ; derecha: la letra siguiente
	pop af			;ce62
	rra			;ce63
	push af			;ce64   ; izquierda: la anterior
	call nc,letra_anterior		;ce65   ; izquierda
	pop af			;ce68
	bit 2,a		;ce69   ; disparo: la fija
	call z,fija_la_inicial		;ce6b
	pop hl			;ce6e   ; ya no faltan letras
	pop bc			;ce6f
	push bc			;ce70
	push hl			;ce71
	ld a,b			;ce72   ; letras que faltan
	and a			;ce73
	jp z,pide_las_iniciales_3		;ce74
	ld a,(0cefbh)		;ce77   ; la inicial que se ve
	ld c,003h		;ce7a   ; el degradado 3
	ld hl,(0cefdh)		;ce7c   ; donde se pinta la inicial
	halt			;ce7f   ; una interrupcion
	call escribe_una_letra		;ce80
pide_las_iniciales_3:
	pop hl			;ce83
	ld a,(0d53bh)		;ce84   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	and 013h		;ce87   ; lados y disparo
	cp 013h		;ce89   ; si se toca algo, vuelve a contar
	jp z,pide_las_iniciales_4		;ce8b
	ld hl,005dch		;ce8e
pide_las_iniciales_4:
	dec hl			;ce91   ; 1.500
	ld a,h			;ce92   ; una vuelta menos
	or l			;ce93
	pop bc			;ce94
	jp z,records_sale		;ce95   ; se acabo el tiempo
	ld a,b			;ce98
	and a			;ce99   ; aun faltan letras
	jp nz,pide_las_iniciales_2		;ce9a
	ld e,007h		;ce9d   ; ya estan las tres
	call suena		;ce9f
	jp espera_a_los_efectos		;cea2
fija_la_inicial:
	ld a,(0d53ch)		;cea5   ; las teclas de la vuelta anterior
	bit 4,a		;cea8   ; suelto en la vuelta anterior
	ret z			;ceaa   ; pulsado en la vuelta anterior
	ld a,(0cefbh)		;ceab   ; la inicial que se ve
	ld (iy+006h),a		;ceae   ; la inicial
	inc iy		;ceb1   ; donde va la siguiente
	ld a,(0cefdh)		;ceb3   ; donde se pinta la inicial
	add a,008h		;ceb6
	ld (0cefdh),a		;ceb8   ; la casilla siguiente
	pop hl			;cebb
	pop de			;cebc
	pop bc			;cebd
	dec b			;cebe   ; una letra menos
	push bc			;cebf
	push de			;cec0
	push hl			;cec1
	push iy		;cec2
	ld e,004h		;cec4   ; efecto 4: enemigo destruido e inicial puesta
	call suena		;cec6
	call espera_a_los_efectos		;cec9
	pop iy		;cecc
	ret			;cece
letra_siguiente:
	ld a,(0cefbh)		;cecf   ; la inicial que se ve
	inc a			;ced2   ; la siguiente
	cp 05ch		;ced3   ; detras de la Z hay otra mas, la 0x5B, y vuelve a la A
	jp nz,letra_siguiente_2		;ced5   ; vuelve a la A
	ld a,041h		;ced8
letra_siguiente_2:
	ld (0cefbh),a		;ceda   ; guarda la inicial que se ve
	jp letra_suena		;cedd
letra_anterior:
	ld a,(0cefbh)		;cee0   ; la inicial que se ve
	dec a			;cee3   ; la anterior
	cp 040h		;cee4   ; antes de la A
	jp nz,letra_anterior_2		;cee6
	ld a,05bh		;cee9   ; la ultima
letra_anterior_2:
	ld (0cefbh),a		;ceeb   ; guarda la inicial que se ve
letra_suena:
	push iy		;ceee
	ld e,007h		;cef0   ; efecto 7: bala enemiga y cambio de letra
	call suena		;cef2
	call espera_a_los_efectos		;cef5
	pop iy		;cef8
	ret			;cefa

; ----------------------------------------------------------------------
; DATOS variables_marcas: La inicial, el puesto y donde se pinta
;   0xcefb..0xceff  (4 bytes)
DATA_variables_marcas:
	defb 041h	; cefb
	defb 000h	; cefc
	defw 00000h	; cefd

; ======================================================================
; CODIGO 0xceff..0xcf73  (116 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DESPEGA =====
; La energia y el tiempo que quedan se cambian por puntos, el planeta estalla y se vuelve a la pantalla de los planetas. Con el tercero, CONTINUARA.
; ----------------------------------------------------------------------
planeta_acabado:
	ld hl,0b0c0h		;ceff
	ld (09798h),hl		;cf02   ; guarda la rutina de la interrupcion
	xor a			;cf05
	ld (0b225h),a		;cf06   ; guarda 0xFF: invulnerable
	ld (0b312h),a		;cf09   ; guarda 0: el reloj no corre
	ld hl,075c8h		;cf0c   ; apaga el aviso de cilindro
	call pinta_un_color		;cf0f
	ld l,a			;cf12   ; a cero
	ld h,l			;cf13
	ld (0b313h),hl		;cf14   ; guarda vueltas que el reloj se queda parado
	call pinta_los_puntos		;cf17
	ld e,001h		;cf1a   ; efecto 1: arranque, cabina y energia a puntos
	call suena		;cf1c
	call espera_a_los_efectos		;cf1f
	call cortina		;cf22
	call dibuja_el_planeta		;cf25   ; dibuja el planeta y lo da por destruido
	halt			;cf28
	call pon_los_nombres		;cf29
	call energia_a_puntos		;cf2c   ; la energia y el tiempo, a puntos
	ld a,(0cf81h)		;cf2f   ; para el estallido, encender puntos
	ld (0d38ch),a		;cf32   ; cambia una instruccion: or e
	call estalla		;cf35
	call cortina		;cf38
	ld a,(0cf82h)		;cf3b   ; la instruccion que cambia un punto (xor e)
	ld (0d38ch),a		;cf3e   ; y la repone: xor e
	halt			;cf41
	call marcador_del_planeta		;cf42   ; el marcador, nuevo: los puntos siguen
	ld a,(0c36ah)		;cf45   ; el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	cp 003h		;cf48   ; el tercero
	jp z,los_tres_destruidos		;cf4a   ; era Grisum
	ld sp,(09af7h)		;cf4d   ; la pila del principio, para volver al menu desde cualquier sitio
	jp elige_planeta		;cf51   ; otro planeta
los_tres_destruidos:
	ld c,004h		;cf54   ; el color cambia por linea
	ld hl,00c09h		;cf56   ; fila 12, columna 9
	ld de,0cf73h		;cf59   ; CONTINUARA ...
	call escribe_en		;cf5c
	halt			;cf5f
	call pon_los_nombres		;cf60
	call espera_a_que_suelte		;cf63
	call espera_una_tecla		;cf66
	call cortina		;cf69
	ld sp,(09af7h)		;cf6c   ; la pila del principio, para volver al menu desde cualquier sitio
	jp records_y_menu		;cf70

; ----------------------------------------------------------------------
; DATOS texto_continuara: CONTINUARA ...
;   0xcf73..0xcf81  (14 bytes)
DATA_texto_continuara:
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,052h,041h,020h,02eh,02eh,0aeh	; cf73  CONTINUARA ...

; ----------------------------------------------------------------------
; DATOS instrucciones: or e y xor e
;   0xcf81..0xcf83  (2 bytes)
DATA_instrucciones:
	defb 0b3h	; cf81
	defb 0abh	; cf82

; ======================================================================
; CODIGO 0xcf83..0xcf95  (18 bytes)
; ======================================================================


dibuja_el_planeta:
	ld a,(0c36ah)		;cf83   ; el planeta: 1, Alfard; 2, Zorax; 3, Grisum
	dec a			;cf86   ; dos bytes por planeta
	sla a		;cf87
	ld e,a			;cf89   ; la rutina de cada uno
	ld d,000h		;cf8a   ; su rutina
	ld hl,0cf95h		;cf8c
	add hl,de			;cf8f
	ld a,(hl)			;cf90
	inc hl			;cf91   ; su direccion
	ld h,(hl)			;cf92
	ld l,a			;cf93
	jp (hl)			;cf94   ; y salta

; ----------------------------------------------------------------------
; DATOS rutinas_planeta: La que dibuja cada uno
;   0xcf95..0xcf9b  (6 bytes)
DATA_rutinas_planeta:
	defw 0cf9bh,0cfabh,0cfbbh	; cf95  -> dibuja_alfard dibuja_zorax dibuja_grisum

; ======================================================================
; CODIGO 0xcf9b..0xd164  (457 bytes)
; ======================================================================


dibuja_alfard:
	ld hl,00b0dh		;cf9b   ; fila 11, columna 13
	ld de,05f3dh		;cf9e   ; el dibujo de Alfard
	scf			;cfa1
	call pinta_un_dibujo		;cfa2
	ld a,0ffh		;cfa5   ; destruido
	ld (0c368h),a		;cfa7   ; guarda 0xFF: Alfard destruido
	ret			;cfaa
dibuja_zorax:
	ld hl,00a0ch		;cfab   ; fila 10, columna 12
	ld de,05e5ah		;cfae   ; el dibujo de Zorax
	scf			;cfb1
	call pinta_un_dibujo		;cfb2
	ld a,0ffh		;cfb5   ; destruido
	ld (0c367h),a		;cfb7   ; guarda 0xFF: Zorax destruido
	ret			;cfba
dibuja_grisum:		; Se pinta en dos trozos
	ld hl,0080fh		;cfbb   ; fila 8, columna 15
	ld de,05fcfh		;cfbe   ; la parte de arriba
	scf			;cfc1
	call pinta_un_dibujo		;cfc2
	ld hl,00a0ch		;cfc5   ; fila 10, columna 12
	ld de,06007h		;cfc8   ; y el resto
	scf			;cfcb
	call pinta_un_dibujo		;cfcc
	ld a,0ffh		;cfcf   ; destruido
	ld (0c369h),a		;cfd1   ; guarda 0xFF: Grisum destruido
	ret			;cfd4
energia_a_puntos:
	halt			;cfd5
energia_a_puntos_2:
	ld a,001h		;cfd6   ; un punto menos de barra
	ld (0b3ceh),a		;cfd8   ; guarda la energia que queda por quitar
	call quita_energia		;cfdb
	ld hl,0000ah		;cfde   ; diez puntos
	call suma_puntos		;cfe1
	call pinta_los_puntos		;cfe4
	ld e,001h		;cfe7   ; efecto 1: arranque, cabina y energia a puntos
	call suena		;cfe9
	halt			;cfec
	ld a,(0b3f2h)		;cfed   ; las vidas que quedan
	and a			;cff0   ; aun queda
	jp p,energia_a_puntos_2		;cff1   ; hasta que gasta una vida: la barra estaba en 0
	call espera_a_los_efectos		;cff4
	halt			;cff7
tiempo_a_puntos:
	ld hl,0b30dh		;cff8   ; las unidades del reloj, en dieciseisavos de cifra
	ld a,(hl)			;cffb   ; unidades, decenas y centenas
	inc hl			;cffc
	or (hl)			;cffd
	inc hl			;cffe
	or (hl)			;cfff
	jp z,espera_a_los_efectos		;d000   ; a cero las tres cifras
	call tiempo_menos_uno		;d003
	call pinta_reloj		;d006
	ld hl,0000ah		;d009   ; diez puntos por unidad
	call suma_puntos		;d00c
	call pinta_los_puntos		;d00f
	ld e,002h		;d012   ; efecto 2: recoger, elegir planeta y tiempo a puntos
	call suena		;d014
	halt			;d017
	jp tiempo_a_puntos		;d018
tiempo_menos_uno:
	ld hl,0b30dh		;d01b   ; las unidades del reloj, en dieciseisavos de cifra
	ld b,003h		;d01e   ; tres cifras
tiempo_menos_uno_2:
	ld a,(hl)			;d020   ; una cifra menos
	sub 010h		;d021   ; las cifras van en la mitad alta
	ld (hl),a			;d023
	cp 0f0h		;d024   ; no ha pasado de 0
	ret nz			;d026   ; no ha hecho falta restar de la otra
	ld (hl),090h		;d027   ; a 9, y resta de la siguiente
	inc hl			;d029
	djnz tiempo_menos_uno_2		;d02a   ; la siguiente
	ret			;d02c
estalla:
	ld hl,00502h		;d02d   ; fila 5, columna 2
	call casilla_a_vram		;d030
	call a_los_colores		;d033
	ld c,00fh		;d036   ; quince filas de blanco sobre negro
estalla_2:
	ld b,01ah		;d038   ; 26 casillas
estalla_3:
	ld a,007h		;d03a   ; blanco sobre negro
	call pinta_un_color		;d03c
	djnz estalla_3		;d03f
	ld a,l			;d041
	add a,030h		;d042   ; la fila siguiente
	ld l,a			;d044
	inc h			;d045
	dec c			;d046
	jp nz,estalla_2		;d047
	call prepara_el_estallido		;d04a   ; prepara 512 puntos
	ld b,0c8h		;d04d   ; 200 vueltas

; ----------------------------------------------------------------------
; Cada punto recorre una recta desde el centro hasta un sitio al azar, dejando rastro. Al llegar a un borde se para.
; ----------------------------------------------------------------------
estalla_vuelta:
	push bc			;d04f
	ld ix,07400h		;d050   ; la lista, en el sitio del bufer
	ld bc,00200h		;d054   ; 512 puntos
estalla_un_punto:
	push bc			;d057
	ld a,(ix+00ah)		;d058   ; las vueltas que espera antes de salir
	and a			;d05b   ; aun no ha salido
	jp z,estalla_un_punto_2		;d05c   ; ya toca salir
	dec (ix+00ah)		;d05f   ; las vueltas que espera antes de salir
	jp estalla_un_punto_3		;d062
estalla_un_punto_2:
	ld a,(ix+003h)		;d065   ; su Y
	and a			;d068   ; parado en el borde de arriba
	jp z,estalla_un_punto_3		;d069   ; en el borde de arriba o en el de abajo
	cp 0ffh		;d06c   ; 0xFF: en el borde
	jp z,estalla_un_punto_3		;d06e   ; parado en el borde de abajo
	ld a,(ix+002h)		;d071   ; su X
	cp 028h		;d074   ; linea 40
	jp z,estalla_un_punto_3		;d076   ; ahi se queda
	cp 09fh		;d079   ; linea 159
	jp z,estalla_un_punto_3		;d07b   ; ahi se queda
	call avanza_un_punto		;d07e
estalla_un_punto_3:
	ld de,0000bh		;d081   ; once bytes por punto
	add ix,de		;d084   ; la vuelta siguiente
	pop bc			;d086
	dec bc			;d087
	ld a,b			;d088
	or c			;d089
	jp nz,estalla_un_punto		;d08a
	pop bc			;d08d
	djnz estalla_vuelta		;d08e
	ret			;d090
prepara_el_estallido:
	ld ix,07400h		;d091   ; la lista: 512 fichas
	ld bc,00200h		;d095
prepara_el_estallido_2:
	push bc			;d098
	call azar		;d099   ; adonde va: al azar
	push hl			;d09c
	pop bc			;d09d
	ld h,078h		;d09e   ; el centro: X 120, Y 100
	ld l,064h		;d0a0
	call prepara_la_recta		;d0a2
	call azar		;d0a5
	ld a,l			;d0a8   ; espera hasta 63 vueltas
	and 03fh		;d0a9   ; entre 0 y 63
	ld (ix+00ah),a		;d0ab   ; las vueltas que espera antes de salir
	ld de,0000bh		;d0ae   ; once bytes por punto
	add ix,de		;d0b1
	pop bc			;d0b3
	dec bc			;d0b4
	ld a,b			;d0b5
	or c			;d0b6
	jp nz,prepara_el_estallido_2		;d0b7
	ret			;d0ba
guarda_el_punto:
	ld (ix+000h),c		;d0bb   ; lo que avanza por el eje largo
	ld (ix+001h),b		;d0be   ; lo que avanza por el eje corto
	ld (ix+002h),e		;d0c1   ; su X
	ld (ix+003h),d		;d0c4   ; su Y
	ld (ix+004h),l		;d0c7   ; la cuenta de la recta
	ld (ix+005h),h		;d0ca   ; el largo de la recta
	ld hl,(0d166h)		;d0cd   ; el paso recto de la recta
	ld (ix+006h),l		;d0d0   ; el paso recto
	ld (ix+007h),h		;d0d3   ; el paso recto
	ld hl,(0d164h)		;d0d6   ; el paso en diagonal de la recta
	ld (ix+008h),l		;d0d9   ; el paso en diagonal
	ld (ix+009h),h		;d0dc   ; el paso en diagonal
	ret			;d0df
avanza_un_punto:
	ld l,(ix+006h)		;d0e0   ; el paso recto
	ld h,(ix+007h)		;d0e3   ; el paso recto
	ld (0d166h),hl		;d0e6   ; guarda el paso recto de la recta
	ld l,(ix+008h)		;d0e9   ; el paso en diagonal
	ld h,(ix+009h)		;d0ec   ; el paso en diagonal
	ld (0d164h),hl		;d0ef   ; guarda el paso en diagonal de la recta
	ld e,(ix+002h)		;d0f2   ; su X
	ld d,(ix+003h)		;d0f5   ; su Y
	push de			;d0f8
	ld c,(ix+000h)		;d0f9   ; lo que avanza por el eje largo
	ld b,(ix+001h)		;d0fc   ; lo que avanza por el eje corto
	ld l,(ix+004h)		;d0ff   ; la cuenta de la recta
	ld h,(ix+005h)		;d102   ; el largo de la recta
	jp paso_de_la_recta		;d105
prepara_la_recta:		; De (H, L) a (B, C): los dos ejes, el largo y el corto
	ld de,00101h		;d108   ; avanza en los dos
	ld a,b			;d10b
	sub h			;d10c   ; lo que hay en X
	jp nc,prepara_la_recta_2		;d10d
	dec d			;d110
	dec d			;d111   ; hacia la izquierda
	neg		;d112
prepara_la_recta_2:
	ld b,a			;d114   ; lo que hay en Y, sin signo
	ld a,c			;d115
	sub l			;d116
	jp nc,prepara_la_recta_3		;d117
	dec e			;d11a
	dec e			;d11b   ; hacia arriba
	neg		;d11c
prepara_la_recta_3:
	ld c,a			;d11e   ; los dos son 0
	or b			;d11f
	ret z			;d120
	ld a,c			;d121   ; no hay recta
	cp b			;d122   ; cual es el largo
	push hl			;d123
	ld h,d			;d124
	ld l,e			;d125
	ld (0d164h),hl		;d126   ; guarda el paso en diagonal de la recta
	ld l,000h		;d129   ; en X va recto
	jp c,prepara_la_recta_4		;d12b
	ld h,l			;d12e   ; en Y va recto
	ld l,e			;d12f
	ld c,b			;d130
	ld b,a			;d131
prepara_la_recta_4:
	ld (0d166h),hl		;d132   ; guarda el paso recto de la recta
	ld h,b			;d135   ; el largo
	ld a,b			;d136
	srl a		;d137   ; empieza por la mitad
	ld l,a			;d139
paso_de_la_recta:
	ld a,l			;d13a
	add a,c			;d13b   ; suma el corto
	jp c,paso_en_diagonal		;d13c
	cp b			;d13f
	jp c,paso_recto		;d140   ; no ha pasado
paso_en_diagonal:
	sub b			;d143   ; pasado: le quita el largo
	ld l,a			;d144
	ld de,(0d164h)		;d145   ; el paso en diagonal de la recta
	jp pinta_el_paso		;d149
paso_recto:
	ld l,a			;d14c
	ld de,(0d166h)		;d14d   ; el paso recto de la recta
pinta_el_paso:
	ex (sp),hl			;d151
	ld a,h			;d152   ; la X nueva
	add a,d			;d153
	ld h,a			;d154
	ld a,l			;d155   ; la Y nueva
	add a,e			;d156
	ld l,a			;d157
	push bc			;d158
	push hl			;d159
	call cambia_un_punto		;d15a
	pop hl			;d15d
	pop bc			;d15e
	ex (sp),hl			;d15f
	pop de			;d160
	jp guarda_el_punto		;d161

; ----------------------------------------------------------------------
; DATOS pasos_recta: El paso en diagonal y el recto
;   0xd164..0xd168  (4 bytes)
DATA_pasos_recta:
	defw 00000h,00000h	; d164

; ======================================================================
; CODIGO 0xd168..0xd1b4  (76 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA BIBLIOTECA: PANTALLA, TECLAS Y SONIDO =====
; ----------------------------------------------------------------------
pon_la_interrupcion:		; En DE, la rutina. Modo 2: la tabla, 257 veces 0x97, en 0x9800
	ld hl,09797h		;d168   ; donde lleva la tabla
	ld (hl),0c3h		;d16b   ; un jp
	inc l			;d16d   ; la direccion de la rutina
	ld (hl),e			;d16e
	inc l			;d16f
	ld (hl),d			;d170
	ld hl,09800h		;d171
	ld a,h			;d174   ; la tabla
	ld i,a		;d175
	ld bc,00101h		;d177   ; 257 bytes
	ld a,097h		;d17a
	call rellena		;d17c   ; de 0x9800 a 0x9900: con cualquier numero que ponga el bus, 0x9797
	im 2		;d17f
	ei			;d181
	ret			;d182
linea_siguiente:
	inc l			;d183   ; una linea mas abajo
	ld a,l			;d184
	and 007h		;d185   ; sigue en la misma casilla
	ret nz			;d187
	inc h			;d188   ; la fila de abajo
	ld a,l			;d189   ; la primera linea de la fila
	sub 008h		;d18a
	ld l,a			;d18c
	ret			;d18d
interrupcion:		; Durante el juego: solo los efectos, una vez de cada dos
	push af			;d18e
	in a,(099h)		;d18f   ; el estado del VDP: apaga su peticion
	and a			;d191   ; no viene del VDP
	jp p,interrupcion_sale		;d192   ; no era del VDP
	ld a,(0d1b4h)		;d195   ; parpadeo: una interrupcion de cada dos
	xor 001h		;d198   ; una de cada dos
	ld (0d1b4h),a		;d19a   ; guarda parpadeo: una interrupcion de cada dos
	jp z,interrupcion_sale		;d19d
	push bc			;d1a0
	push de			;d1a1
	push hl			;d1a2
	push iy		;d1a3
	ld a,(0d1b5h)		;d1a5   ; 0xFF: los efectos los esta moviendo otro
	and a			;d1a8   ; los efectos los mueve otro: aqui, no
	call z,mueve_los_efectos		;d1a9
	pop iy		;d1ac
	pop hl			;d1ae
	pop de			;d1af
	pop bc			;d1b0
interrupcion_sale:
	pop af			;d1b1
	ei			;d1b2
	ret			;d1b3

; ----------------------------------------------------------------------
; DATOS variables_interrupcion: Una de cada dos; y quien mueve los efectos
;   0xd1b4..0xd1b6  (2 bytes)
DATA_variables_interrupcion:
	defb 000h	; d1b4
	defb 000h	; d1b5

; ======================================================================
; CODIGO 0xd1b6..0xd2ff  (329 bytes)
; ======================================================================


borra_la_pantalla:
	call pantalla_apagada		;d1b6   ; la apaga
	ld hl,00000h		;d1b9
	ld bc,01800h		;d1bc   ; los dibujos
	xor a			;d1bf
	call rellena_vram		;d1c0   ; 6.144 bytes
	ld hl,02000h		;d1c3
	ld bc,01800h		;d1c6   ; los colores
	xor a			;d1c9   ; y los colores
	call rellena_vram		;d1ca
pon_los_nombres:		; Cada casilla, su propio dibujo: 0 a 255, tres veces
	ld hl,05800h		;d1cd   ; la tabla de nombres
	ld b,003h		;d1d0   ; tres tercios
	ld c,l			;d1d2   ; BC, 768; E, 0
	ld e,c			;d1d3
	di			;d1d4
	ld a,l			;d1d5
	out (099h),a		;d1d6   ; al VDP, la direccion, parte baja
	ld a,h			;d1d8
	out (099h),a		;d1d9   ; la parte alta: para escribir
pon_los_nombres_2:
	ld a,e			;d1db
	out (098h),a		;d1dc   ; a la VRAM
	inc e			;d1de   ; el numero siguiente
	dec bc			;d1df   ; hasta 768
	ld a,b			;d1e0
	or c			;d1e1
	jp nz,pon_los_nombres_2		;d1e2
	ei			;d1e5
	ret			;d1e6
rellena_vram:		; BC bytes de A desde HL
	ex af,af'			;d1e7
	di			;d1e8
	ld a,l			;d1e9
	out (099h),a		;d1ea   ; al VDP, la direccion, parte baja
	ld a,h			;d1ec   ; el bit 6: para escribir
	or 040h		;d1ed
	out (099h),a		;d1ef   ; la parte alta: para escribir
	ex af,af'			;d1f1
	ld l,a			;d1f2   ; L hace de A
rellena_vram_2:
	ld a,l			;d1f3
	out (098h),a		;d1f4   ; a la VRAM
	dec bc			;d1f6   ; un byte menos
	ld a,b			;d1f7
	or c			;d1f8
	jp nz,rellena_vram_2		;d1f9
	ei			;d1fc
	ret			;d1fd
copia_a_la_vram:		; BC bytes de HL a DE
	di			;d1fe
	ld a,e			;d1ff
	out (099h),a		;d200   ; al VDP, la direccion, parte baja
	ld a,d			;d202   ; el bit 6: para escribir
	or 040h		;d203
	out (099h),a		;d205   ; la parte alta: para escribir
	nop			;d207
	nop			;d208
	nop			;d209
	nop			;d20a
copia_a_la_vram_2:
	ld a,(hl)			;d20b
	out (098h),a		;d20c   ; a la VRAM
	inc hl			;d20e   ; el siguiente
	dec bc			;d20f
	ld a,b			;d210
	or c			;d211
	jp nz,copia_a_la_vram_2		;d212
	ei			;d215
	ret			;d216
copia_de_la_vram:		; BC bytes de HL, en la VRAM, a DE
	di			;d217
	ld a,l			;d218
	out (099h),a		;d219   ; al VDP, la direccion, parte baja
	ld a,h			;d21b
	and 03fh		;d21c   ; sin el bit 6: para leer
	out (099h),a		;d21e   ; la parte alta: para leer
	nop			;d220
	nop			;d221
	nop			;d222
	nop			;d223
copia_de_la_vram_2:
	in a,(098h)		;d224   ; de la VRAM
	ld (de),a			;d226   ; lo guarda
	inc de			;d227
	dec bc			;d228
	ld a,b			;d229
	or c			;d22a
	jp nz,copia_de_la_vram_2		;d22b
	ei			;d22e
	ret			;d22f
pantalla_apagada:		; Registro 1: 0xA2, sin imagen; registro 7: borde negro
	halt			;d230
	di			;d231
	ld c,099h		;d232
	ld a,0a2h		;d234   ; registro 1|a|valor y registro
	out (c),a		;d236
	ld a,081h		;d238
	out (c),a		;d23a
	xor a			;d23c   ; negro
	out (c),a		;d23d
	ld a,087h		;d23f   ; registro 7
	out (c),a		;d241
	ei			;d243
	ret			;d244
pantalla_encendida:		; Registro 1: 0xE2, sprites de 16x16
	halt			;d245
	di			;d246
	ld c,099h		;d247
	ld a,0e2h		;d249   ; imagen, interrupciones y sprites de 16x16
	out (c),a		;d24b
	ld a,081h		;d24d   ; registro 1
	out (c),a		;d24f
	ei			;d251
	ret			;d252
espera_a_que_suelte:		; Hasta que no haya ninguna tecla
	ld c,009h		;d253   ; de la fila 9 a la 0
espera_a_que_suelte_2:
	ld a,c			;d255   ; la fila
	call 00141h		;d256   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	inc a			;d259   ; hay alguna pulsada: vuelta a empezar
	jp nz,espera_a_que_suelte		;d25a
	dec c			;d25d   ; de la 9 a la 0
	jp p,espera_a_que_suelte_2		;d25e
	ret			;d261
espera_una_tecla:		; Hasta 1.500 interrupciones, treinta segundos a 50 Hz
	ld hl,005dch		;d262   ; 1.500
espera_una_tecla_2:
	halt			;d265
	ld c,009h		;d266   ; diez filas
espera_una_tecla_3:
	ld a,c			;d268
	call 00141h		;d269   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	inc a			;d26c   ; algo pulsado
	ret nz			;d26d
	dec c			;d26e
	jp p,espera_una_tecla_3		;d26f   ; otra fila
	dec hl			;d272
	ld a,h			;d273   ; una interrupcion menos
	or l			;d274
	jp nz,espera_una_tecla_2		;d275
	xor a			;d278
	ret			;d279
escribe_en:		; DE, el texto; H, la fila; L, la columna; C, el color
	call casilla_a_vram		;d27a
escribe:		; La ultima letra lleva el bit 7
	ld a,(de)			;d27d
	and 07fh		;d27e   ; sin el bit 7
	push de			;d280
	call escribe_una_letra		;d281
	pop de			;d284
	ld a,(de)			;d285
	inc de			;d286   ; era la ultima
	and a			;d287
	jp p,escribe		;d288
	ret			;d28b
escribe_una_letra:		; C: 0 a 4, un degradado de 0xD2FF; 0x80 y mas, un color; 0xFF, sin tocar los colores
	push hl			;d28c
	ld l,a			;d28d
	ld h,000h		;d28e
	add hl,hl			;d290   ; ocho bytes por letra
	add hl,hl			;d291   ; por ocho
	add hl,hl			;d292
	ld de,057c0h		;d293   ; la letra 0 estaria en 0x57C0
	add hl,de			;d296
	ex de,hl			;d297   ; DE, el dibujo
	pop hl			;d298
	di			;d299
	ld a,l			;d29a
	out (099h),a		;d29b   ; al VDP, la direccion, parte baja
	ld a,h			;d29d
	out (099h),a		;d29e   ; la parte alta: para escribir
	ld b,008h		;d2a0   ; ocho lineas
escribe_una_letra_2:
	ld a,(de)			;d2a2   ; una linea
	inc de			;d2a3
	out (098h),a		;d2a4   ; a la VRAM
	djnz escribe_una_letra_2		;d2a6
	ei			;d2a8
	ld a,c			;d2a9
	cp 0ffh		;d2aa   ; los colores se quedan como estan
	jp z,escribe_una_letra_4		;d2ac
	call a_los_colores		;d2af
	bit 7,c		;d2b2   ; un color
	jp nz,escribe_una_letra_5		;d2b4
	push hl			;d2b7
	ld e,c			;d2b8
	sla e		;d2b9   ; ocho bytes por degradado
	sla e		;d2bb   ; ocho colores por degradado
	sla e		;d2bd
	ld d,000h		;d2bf
	ld hl,0d2ffh		;d2c1   ; los cinco degradados de las letras
	add hl,de			;d2c4
	ex de,hl			;d2c5   ; HL, el degradado
	pop hl			;d2c6
	di			;d2c7
	ld a,l			;d2c8
	out (099h),a		;d2c9   ; al VDP, la direccion, parte baja
	ld a,h			;d2cb
	out (099h),a		;d2cc   ; la parte alta: para escribir
	ld b,008h		;d2ce   ; ocho lineas
escribe_una_letra_3:
	ld a,(de)			;d2d0   ; un color por linea
	inc de			;d2d1
	out (098h),a		;d2d2   ; a la VRAM
	djnz escribe_una_letra_3		;d2d4
	ei			;d2d6
	ld a,h			;d2d7
	sub 020h		;d2d8   ; vuelve a los dibujos
	ld h,a			;d2da
escribe_una_letra_4:
	ld a,l			;d2db
	add a,008h		;d2dc   ; la columna siguiente
	ld l,a			;d2de
	ret			;d2df
escribe_una_letra_5:
	ld a,c			;d2e0
	and 07fh		;d2e1   ; el atributo
	call pinta_un_color		;d2e3
	ld a,h			;d2e6   ; vuelve a los dibujos
	sub 020h		;d2e7
	ld h,a			;d2e9
	ret			;d2ea
pinta_un_color:		; A, atributo del Spectrum: colorea una casilla y pasa a la siguiente
	push af			;d2eb
	push bc			;d2ec
	push hl			;d2ed
	call color_del_spectrum		;d2ee
	ld bc,00008h		;d2f1   ; ocho lineas
	call rellena_vram		;d2f4
	pop hl			;d2f7
	pop bc			;d2f8
	ld a,l			;d2f9
	add a,008h		;d2fa   ; la casilla siguiente
	ld l,a			;d2fc
	pop af			;d2fd
	ret			;d2fe

; ----------------------------------------------------------------------
; DATOS degradados: Cinco de ocho colores, para las letras
;   0xd2ff..0xd327  (40 bytes)
DATA_degradados:
	defb 060h,080h,090h,0f0h,090h,080h,060h,000h	; d2ff  `.....`.
	defb 0c0h,020h,030h,0f0h,030h,020h,0c0h,000h	; d307  . 0.0 ..
	defb 040h,050h,070h,0f0h,070h,050h,040h,000h	; d30f  @Pp.pP@.
	defb 0f0h,0f0h,0f0h,0f0h,0d0h,0d0h,0d0h,000h	; d317  ........
	defb 060h,080h,0d0h,090h,0d0h,080h,060h,000h	; d31f  `.....`.

; ======================================================================
; CODIGO 0xd327..0xd39b  (116 bytes)
; ======================================================================


casilla_a_vram:		; H, la fila; L, la columna: su sitio en la tabla de dibujos
	set 6,h		;d327   ; los dibujos se escriben desde 0x4000
	sla l		;d329   ; ocho bytes por casilla
	sla l		;d32b
	sla l		;d32d
	ret			;d32f
a_los_colores:		; De los dibujos a los colores: 0x2000 mas alla
	ld a,h			;d330
	add a,020h		;d331
	ld h,a			;d333
	ret			;d334
sitio_en_el_bufer:		; H, X; L, Y: en HL, el byte; en A, el punto
	push bc			;d335
	ld a,l			;d336   ; 32 bytes por linea; la linea 64 es la primera, 0x7400
	rrca			;d337   ; la linea, entre ocho
	rrca			;d338
	rrca			;d339
	ld c,a			;d33a
	and 01fh		;d33b   ; los cinco bits altos, a la parte alta
	add a,06ch		;d33d
	ld b,a			;d33f
	ld a,h			;d340
	and 007h		;d341   ; el punto dentro del byte
	ld l,a			;d343
	srl h		;d344   ; la columna
	srl h		;d346
	srl h		;d348
	ld a,c			;d34a
	and 0e0h		;d34b   ; los tres bajos de la linea, por 32
	or h			;d34d
	ld c,a			;d34e
	ld a,l			;d34f
	ld h,b			;d350
	ld l,c			;d351
	pop bc			;d352
	ret			;d353
sitio_en_la_vram:		; H, X; L, Y: en HL, el byte; en A, el punto
	ld a,l			;d354
	and 007h		;d355   ; la linea dentro de la casilla
	push bc			;d357
	ld c,a			;d358   ; la fila
	srl l		;d359
	srl l		;d35b
	srl l		;d35d
	set 6,l		;d35f   ; para escribir
	ld b,l			;d361
	ld a,h			;d362
	and 007h		;d363   ; el punto dentro del byte
	ex af,af'			;d365
	ld a,h			;d366
	and 0f8h		;d367   ; la columna, por ocho
	or c			;d369
	ld c,a			;d36a
	ex af,af'			;d36b
	ld h,b			;d36c
	ld l,c			;d36d
	pop bc			;d36e
	ret			;d36f
cambia_un_punto:		; Lo enciende o lo apaga; en el estallido, solo lo enciende (0xD38C)
	call sitio_en_la_vram		;d370
	push hl			;d373
	ld e,a			;d374   ; el punto
	ld d,000h		;d375
	ld hl,0d39bh		;d377   ; los ocho puntos de un byte
	add hl,de			;d37a
	ld e,(hl)			;d37b   ; su byte
	pop hl			;d37c
	di			;d37d
	ld a,l			;d37e
	out (099h),a		;d37f   ; al VDP, la direccion, parte baja
	ld a,h			;d381
	and 03fh		;d382
	out (099h),a		;d384   ; la parte alta: para leer
	nop			;d386
	nop			;d387
	nop			;d388
	nop			;d389
	in a,(098h)		;d38a   ; de la VRAM
	xor e			;d38c   ; lo cambia
	ld e,a			;d38d
	ld a,l			;d38e
	out (099h),a		;d38f   ; la parte alta: para escribir
	ld a,h			;d391
	or 040h		;d392
	out (099h),a		;d394   ; la parte alta: para escribir
	ld a,e			;d396
	out (098h),a		;d397   ; a la VRAM
	ei			;d399
	ret			;d39a

; ----------------------------------------------------------------------
; DATOS puntos_del_byte: Los ocho puntos de un byte
;   0xd39b..0xd3a3  (8 bytes)
DATA_puntos_del_byte:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; d39b  .@ .....

; ======================================================================
; CODIGO 0xd3a3..0xd44a  (167 bytes)
; ======================================================================


pinta_un_dibujo:		; DE: alto en lineas, ancho en casillas, dibujo y atributos. Con el acarreo, tambien los colores
	ex af,af'			;d3a3
	call casilla_a_vram		;d3a4
	push hl			;d3a7   ; el sitio, para los colores
	ld a,(de)			;d3a8   ; las lineas
	ld (0d3bfh),a		;d3a9   ; el alto
	srl a		;d3ac
	srl a		;d3ae   ; en casillas
	srl a		;d3b0
	ld (0d3e4h),a		;d3b2   ; escribe dentro de la instruccion de 0xD3E3
	inc de			;d3b5   ; las casillas de ancho
	ld a,(de)			;d3b6
	ld (pinta_un_dibujo_2+1),a		;d3b7   ; el ancho
	ld (pinta_un_dibujo_4+1),a		;d3ba   ; escribe dentro de la instruccion de 0xD3E5
	inc de			;d3bd
	ld c,000h		;d3be   ; lo cambia 0xD3A9
pinta_un_dibujo_2:
	ld b,000h		;d3c0   ; lo cambia 0xD3B7
	push hl			;d3c2
pinta_un_dibujo_3:
	di			;d3c3
	ld a,l			;d3c4
	out (099h),a		;d3c5   ; al VDP, la direccion, parte baja
	ld a,h			;d3c7
	out (099h),a		;d3c8   ; la parte alta: para escribir
	ld a,(de)			;d3ca   ; un byte
	out (098h),a		;d3cb   ; a la VRAM
	ei			;d3cd
	inc de			;d3ce
	ld a,l			;d3cf   ; la columna siguiente
	add a,008h		;d3d0
	ld l,a			;d3d2
	djnz pinta_un_dibujo_3		;d3d3
	pop hl			;d3d5
	call linea_siguiente		;d3d6   ; la linea de abajo
	dec c			;d3d9   ; una linea menos
	jp nz,pinta_un_dibujo_2		;d3da
	pop hl			;d3dd
	ex af,af'			;d3de
	ret nc			;d3df   ; sin colores
	call a_los_colores		;d3e0
	ld c,000h		;d3e3   ; lo cambia 0xD3B2
pinta_un_dibujo_4:
	ld b,000h		;d3e5   ; lo cambia 0xD3BA
	push hl			;d3e7
pinta_un_dibujo_5:
	di			;d3e8
	ld a,l			;d3e9
	out (099h),a		;d3ea   ; al VDP, la direccion, parte baja
	ld a,h			;d3ec
	out (099h),a		;d3ed   ; la parte alta: para escribir
	push bc			;d3ef
	ld b,008h		;d3f0   ; ocho lineas del mismo color
	ld a,(de)			;d3f2   ; un atributo
	call color_del_spectrum		;d3f3
pinta_un_dibujo_6:
	out (098h),a		;d3f6   ; a la VRAM
	djnz pinta_un_dibujo_6		;d3f8
	ei			;d3fa
	pop bc			;d3fb
	inc de			;d3fc
	ld a,l			;d3fd   ; la columna siguiente
	add a,008h		;d3fe
	ld l,a			;d400
	djnz pinta_un_dibujo_5		;d401
	pop hl			;d403
	inc h			;d404   ; la fila siguiente
	dec c			;d405
	jp nz,pinta_un_dibujo_4		;d406
	ret			;d409
color_del_spectrum:		; A, un atributo; devuelve el color del MSX
	push bc			;d40a
	push hl			;d40b
	push de			;d40c
	ld e,a			;d40d
	and 007h		;d40e   ; la tinta
	ld c,a			;d410   ; la tinta: 0 a 7
	ld b,000h		;d411
	bit 6,e		;d413   ; el brillo
	jp z,color_del_spectrum_2		;d415
	ld hl,0d452h		;d418   ; con brillo
	jp color_del_spectrum_3		;d41b
color_del_spectrum_2:
	ld hl,0d44ah		;d41e   ; los colores del MSX sin brillo
color_del_spectrum_3:
	add hl,bc			;d421
	ld d,(hl)			;d422   ; el color de la tinta, a la mitad alta
	rlc d		;d423
	rlc d		;d425
	rlc d		;d427
	rlc d		;d429
	ld a,e			;d42b   ; el papel
	and 038h		;d42c   ; el papel
	srl a		;d42e
	srl a		;d430
	srl a		;d432
	ld c,a			;d434
	bit 6,e		;d435
	jp z,color_del_spectrum_4		;d437
	ld hl,0d452h		;d43a   ; con brillo
	jp color_del_spectrum_5		;d43d
color_del_spectrum_4:
	ld hl,0d44ah		;d440   ; los colores del MSX sin brillo
color_del_spectrum_5:
	add hl,bc			;d443
	ld a,(hl)			;d444   ; el color del papel
	or d			;d445
	pop de			;d446
	pop hl			;d447   ; los junta
	pop bc			;d448
	ret			;d449

; ----------------------------------------------------------------------
; DATOS colores_sin_brillo: Los del Spectrum en el MSX: negro, azul, rojo,
;   magenta, verde, celeste, amarillo y blanco
;   0xd44a..0xd452  (8 bytes)
DATA_colores_sin_brillo:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh	; d44a  ........

; ----------------------------------------------------------------------
; DATOS colores_con_brillo: Los mismos, con brillo
;   0xd452..0xd45a  (8 bytes)
DATA_colores_con_brillo:
	defb 001h,004h,008h,00dh,002h,007h,00bh,00fh	; d452  ........

; ======================================================================
; CODIGO 0xd45a..0xd485  (43 bytes)
; ======================================================================


espera_b_interrupciones:
	halt			;d45a
	djnz espera_b_interrupciones		;d45b
	ret			;d45d
azar:		; Una cuenta de 16 bits sobre 0xD485; el resultado, en HL
	ld bc,(0d485h)		;d45e   ; el azar
	ld h,b			;d462
	ld l,c			;d463
	sla l		;d464   ; por dos
	rl h		;d466
	add hl,bc			;d468   ; mas el de antes: por tres
	ld b,h			;d469
	ld c,l			;d46a
	sla l		;d46b   ; por dos
	rl h		;d46d
	ld d,l			;d46f
	sla l		;d470
	rl h		;d472   ; por ocho mas
	sla l		;d474
	rl h		;d476
	add hl,bc			;d478   ; mas el de antes
	ld b,h			;d479
	ld c,l			;d47a
	ld h,d			;d47b
	ld l,029h		;d47c   ; lo mezcla y resta
	and a			;d47e
	sbc hl,bc		;d47f
	ld (0d485h),hl		;d481   ; guarda el azar
	ret			;d484

; ----------------------------------------------------------------------
; DATOS semilla: El azar
;   0xd485..0xd487  (2 bytes)
DATA_semilla:
	defw 00000h	; d485

; ======================================================================
; CODIGO 0xd487..0xd53b  (180 bytes)
; ======================================================================


rellena:		; BC bytes de A desde HL
	ld d,h			;d487   ; el primero, y los demas copian al de delante
	ld e,l			;d488
	inc de			;d489
	dec bc			;d48a
	ld (hl),a			;d48b
	ldir		;d48c
	ret			;d48e
tecla_pulsada:		; A: la fila por ocho mas el bit. Z: pulsada
	ld c,a			;d48f
	sla a		;d490   ; el bit, a su sitio en la instruccion
	sla a		;d492
	sla a		;d494
	or 047h		;d496
	and 07fh		;d498
	ld (0d4a8h),a		;d49a   ; cambia el bit de la instruccion de 0xD4A7
	ld a,c			;d49d
	srl a		;d49e   ; la fila
	srl a		;d4a0   ; la fila
	srl a		;d4a2
	call 00141h		;d4a4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;d4a7   ; el bit lo ha puesto 0xD49A
	ret			;d4a9
lee_una_tecla:		; Espera a que suelten todas y a que pulsen una
	call espera_a_que_suelte		;d4aa
lee_una_tecla_2:
	ld a,009h		;d4ad
lee_una_tecla_3:
	push af			;d4af
	call 00141h		;d4b0   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	inc a			;d4b3   ; algo pulsado
	jp nz,lee_una_tecla_4		;d4b4
	pop af			;d4b7
	dec a			;d4b8
	jp p,lee_una_tecla_3		;d4b9   ; otra fila
	jp lee_una_tecla_2		;d4bc
lee_una_tecla_4:
	dec a			;d4bf   ; el bit que esta a 0
	ld c,0ffh		;d4c0
lee_una_tecla_5:
	inc c			;d4c2   ; lo busca
	rrca			;d4c3
	jp c,lee_una_tecla_5		;d4c4
	pop af			;d4c7
	rlca			;d4c8   ; la fila por ocho mas el bit
	rlca			;d4c9
	rlca			;d4ca
	or c			;d4cb
	ret			;d4cc
lee_los_mandos:		; Cinco bits en 0xD53B: 0, pulsado
	ld a,(0d53bh)		;d4cd   ; las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	ld (0d53ch),a		;d4d0   ; guarda las teclas de la vuelta anterior
	ld a,(0be17h)		;d4d3   ; con la palanca
	dec a			;d4d6   ; 1: la palanca
	jp z,lee_la_palanca		;d4d7
	ld e,000h		;d4da   ; los bits entran por la derecha
	ld a,(0bd83h)		;d4dc   ; la tecla de disparo
	call tecla_pulsada		;d4df
	call tecla_a_acarreo		;d4e2
	rl e		;d4e5   ; disparo
	ld a,(0bd81h)		;d4e7   ; la tecla de arriba
	call tecla_pulsada		;d4ea   ; arriba
	call tecla_a_acarreo		;d4ed
	rl e		;d4f0   ; arriba
	ld a,(0bd82h)		;d4f2   ; la tecla de abajo
	call tecla_pulsada		;d4f5
	call tecla_a_acarreo		;d4f8   ; abajo
	rl e		;d4fb   ; abajo
	ld a,(0bd7fh)		;d4fd   ; la tecla de izquierda
	call tecla_pulsada		;d500
	call tecla_a_acarreo		;d503
	rl e		;d506   ; izquierda
	ld a,(0bd80h)		;d508   ; la tecla de derecha
	call tecla_pulsada		;d50b
	call tecla_a_acarreo		;d50e
	rl e		;d511   ; derecha
	ld a,e			;d513
	ld (0d53bh),a		;d514   ; derecha
	ret			;d517
lee_la_palanca:		; Solo la del puerto 1 y su primer boton
	ld a,001h		;d518   ; el puerto 1
	call 000d5h		;d51a   ; BIOS GTSTCK - Returns the joystick status
	ld e,a			;d51d
	ld d,000h		;d51e
	ld hl,0d53dh		;d520   ; las nueve posiciones de la palanca
	add hl,de			;d523
	ld a,(hl)			;d524
	cpl			;d525   ; 0, pulsado
	ld e,a			;d526
	ld a,001h		;d527
	call 000d8h		;d529   ; BIOS GTTRIG - Returns current trigger status | el boton 1
	and a			;d52c
	jp z,lee_la_palanca_2		;d52d   ; no
	res 4,e		;d530   ; disparo
lee_la_palanca_2:
	ld a,e			;d532
	ld (0d53bh),a		;d533   ; guarda las teclas: 0, pulsada. Bits 0 a 4: derecha, izquierda, abajo, arriba y disparo
	ret			;d536
tecla_a_acarreo:		; Acarreo: suelta
	scf			;d537   ; suelta
	ret nz			;d538
	and a			;d539   ; pulsada
	ret			;d53a

; ----------------------------------------------------------------------
; DATOS mandos_leidos: Los de ahora y los de antes
;   0xd53b..0xd53d  (2 bytes)
DATA_mandos_leidos:
	defb 000h	; d53b
	defb 000h	; d53c

; ----------------------------------------------------------------------
; DATOS palanca: Las nueve posiciones de la palanca, con los bits de las
;   teclas
;   0xd53d..0xd546  (9 bytes)
DATA_palanca:
	defb 000h,008h,009h,001h,005h,004h,006h,002h,00ah	; d53d  .........

; ======================================================================
; CODIGO 0xd546..0xd5cd  (135 bytes)
; ======================================================================


ram_en_las_paginas_0_y_1:		; La misma busqueda que hizo el traslado (traslado.asm, 0xCE20), ahora para quedarse
	di			;d546
	xor a			;d547   ; la pagina 0
	ld (0d5cdh),a		;d548   ; guarda la pagina que se cambia: 0 o 0x40
	call busca_ram		;d54b
	ld a,040h		;d54e   ; y la 1
	ld (0d5cdh),a		;d550   ; guarda la pagina que se cambia: 0 o 0x40
	call busca_ram		;d553
	ei			;d556
	ret			;d557
busca_ram:		; De la ranura 3 a la 0, y en las ampliadas, cada una de las cuatro
	ld a,003h		;d558   ; la ultima
busca_ram_2:
	ld (0d5ceh),a		;d55a   ; guarda la ranura primaria que se prueba
	ld e,a			;d55d   ; la ranura primaria
	ld d,000h		;d55e
	ld hl,0fcc1h		;d560   ; si cada ranura primaria esta ampliada
	add hl,de			;d563
	bit 7,(hl)		;d564   ; ampliada
	jr nz,busca_ram_en_la_ampliada		;d566
	ld a,(0d5cdh)		;d568   ; la pagina que se cambia: 0 o 0x40
	ld h,a			;d56b   ; el principio de la pagina
	ld l,000h		;d56c   ; el principio
	ld a,(0d5ceh)		;d56e   ; la ranura primaria que se prueba
	ld (0f934h),a		;d571   ; guarda la ranura que se prueba, donde la mira BASIC
	call pon_la_ranura		;d574
	call hay_ram		;d577
	ret z			;d57a   ; si es RAM, ya esta
busca_ram_3:
	ld a,(0d5ceh)		;d57b   ; la ranura primaria que se prueba
	sub 001h		;d57e   ; la anterior
	jr nc,busca_ram_2		;d580
	ld (0f934h),a		;d582   ; guarda la ranura que se prueba, donde la mira BASIC
	ret			;d585
busca_ram_en_la_ampliada:
	xor a			;d586   ; la primera de las cuatro
busca_ram_en_la_ampliada_2:
	ld (0d5cfh),a		;d587   ; guarda la ranura secundaria que se prueba
	rlca			;d58a   ; la secundaria, a los bits 2 y 3
	rlca			;d58b   ; la secundaria
	and 00ch		;d58c
	set 7,a		;d58e   ; y el bit 7: ampliada
	ld e,a			;d590
	ld a,(0d5ceh)		;d591   ; la ranura primaria que se prueba
	or e			;d594   ; mas la primaria
	ld e,a			;d595
	ld a,(0d5cdh)		;d596   ; la pagina que se cambia: 0 o 0x40
	ld h,a			;d599
	ld l,000h		;d59a
	ld a,e			;d59c
	ld (0f934h),a		;d59d   ; guarda la ranura que se prueba, donde la mira BASIC
	call pon_la_ranura		;d5a0
	call hay_ram		;d5a3
	ret z			;d5a6   ; si es RAM, ya esta
	ld a,(0d5cfh)		;d5a7   ; la ranura secundaria que se prueba
	inc a			;d5aa   ; la siguiente
	cp 004h		;d5ab   ; cuatro
	jr c,busca_ram_en_la_ampliada_2		;d5ad
	jr busca_ram_3		;d5af
hay_ram:		; Copia dieciseis bytes de si misma y mira si se han quedado
	ld a,(0d5cdh)		;d5b1   ; la pagina que se cambia: 0 o 0x40
	ld d,a			;d5b4   ; el principio de la pagina
	ld e,000h		;d5b5
	ld hl,busca_ram		;d5b7   ; el principio de esta misma busqueda
	ld bc,00010h		;d5ba   ; dieciseis bytes
	push hl			;d5bd
	push de			;d5be
	ldir		;d5bf   ; los copia
	pop de			;d5c1
	pop hl			;d5c2
	ld b,010h		;d5c3   ; y los repasa
hay_ram_2:
	ld a,(de)			;d5c5   ; lo que se lee|lo que se ha escrito|no es RAM
	cp (hl)			;d5c6
	ret nz			;d5c7
	inc hl			;d5c8
	inc de			;d5c9
	djnz hay_ram_2		;d5ca
	ret			;d5cc

; ----------------------------------------------------------------------
; DATOS variables_ranura: Pagina, ranura primaria y secundaria
;   0xd5cd..0xd5d0  (3 bytes)
DATA_variables_ranura:
	defb 000h	; d5cd
	defb 000h	; d5ce
	defb 000h	; d5cf

; ======================================================================
; CODIGO 0xd5d0..0xd75c  (396 bytes)
; ======================================================================


pon_la_ranura:
	call calcula_la_ranura		;d5d0
	jp m,pon_la_ranura_ampliada		;d5d3   ; el bit 7: la ranura esta ampliada
	in a,(0a8h)		;d5d6   ; las ranuras puestas|quita las de esa pagina|pone la nueva
	and c			;d5d8   ; solo cambia los dos bits de esa pagina
	or b			;d5d9
	out (0a8h),a		;d5da
	ret			;d5dc
pon_la_ranura_ampliada:
	push hl			;d5dd
	call escribe_la_ampliada		;d5de
	ld c,a			;d5e1   ; la ranura primaria
	ld b,000h		;d5e2   ; la mascara de las otras paginas
	ld a,l			;d5e4
	and h			;d5e5
	or d			;d5e6   ; la copia que guarda el sistema
	ld hl,0fcc5h		;d5e7   ; las copias de los registros de ranura secundaria
	add hl,bc			;d5ea
	ld (hl),a			;d5eb
	pop hl			;d5ec
	ld a,c			;d5ed
	jr pon_la_ranura		;d5ee
calcula_la_ranura:
	di			;d5f0
	push af			;d5f1
	ld a,h			;d5f2   ; la direccion: su pagina, en los dos bits altos
	rlca			;d5f3   ; a los dos bits bajos
	rlca			;d5f4
	and 003h		;d5f5
	ld e,a			;d5f7
	ld a,0c0h		;d5f8   ; una mascara con esa pagina
calcula_la_ranura_2:
	rlca			;d5fa   ; dos bits por pagina
	rlca			;d5fb   ; la pagina siguiente
	dec e			;d5fc
	jp p,calcula_la_ranura_2		;d5fd
	ld e,a			;d600
	cpl			;d601
	ld c,a			;d602   ; la mascara, al reves
	pop af			;d603
	push af			;d604
	and 003h		;d605   ; la ranura primaria
	inc a			;d607   ; una vuelta de mas: empieza en 0xAB
	ld b,a			;d608   ; 0x55 por cada una: la ranura, repetida en las cuatro paginas
	ld a,0abh		;d609   ; 0xAB mas 0x55 es 0
calcula_la_ranura_3:
	add a,055h		;d60b
	djnz calcula_la_ranura_3		;d60d
	ld d,a			;d60f
	and e			;d610   ; y se queda con los dos bits de la pagina
	ld b,a			;d611
	pop af			;d612
	and a			;d613
	ret			;d614
escribe_la_ampliada:
	push af			;d615
	ld a,d			;d616   ; la direccion
	and 0c0h		;d617   ; los dos bits altos
	ld c,a			;d619
	pop af			;d61a
	push af			;d61b
	ld d,a			;d61c   ; la ranura que se quiere
	in a,(0a8h)		;d61d   ; las que hay ahora
	ld b,a			;d61f
	and 03fh		;d620
	or c			;d622
	out (0a8h),a		;d623   ; pone esa ranura en la pagina 3
	ld a,d			;d625   ; la ranura
	rrca			;d626   ; la secundaria
	rrca			;d627
	and 003h		;d628
	ld d,a			;d62a
	ld a,0abh		;d62b   ; repetida en las cuatro paginas
escribe_la_ampliada_2:
	add a,055h		;d62d   ; una vez por ranura
	dec d			;d62f
	jp p,escribe_la_ampliada_2		;d630
	and e			;d633   ; se queda con los dos bits de la pagina
	ld d,a			;d634
	ld a,e			;d635
	cpl			;d636
	ld h,a			;d637   ; la mascara, al reves
	ld a,(0ffffh)		;d638   ; el registro se lee cambiado
	cpl			;d63b
	ld l,a			;d63c
	and h			;d63d   ; quita la de esa pagina
	or d			;d63e   ; pone la nueva
	ld (0ffffh),a		;d63f   ; y se escribe tal cual
	ld a,b			;d642
	out (0a8h),a		;d643   ; y devuelve la pagina 3
	pop af			;d645
	and 003h		;d646   ; la primaria, sola
	ret			;d648

; ----------------------------------------------------------------------
; ===== LOS EFECTOS =====
; Un efecto son parejas de bytes, una por interrupcion que cuenta (una de cada dos): volumen, si lleva tono y ruido, y periodo. Acaba en 0xFF.
; Suenan tres a la vez. El que llega ocupa el canal libre; si no lo hay, el de otro de numero mayor o igual.
; ----------------------------------------------------------------------
espera_a_los_efectos:		; Los mueve el mismo hasta que acaban los tres
	ld a,0ffh		;d649   ; que la interrupcion no los toque
	ld (0d1b5h),a		;d64b   ; guarda 0xFF: los efectos los esta moviendo otro
	halt			;d64e
	call mueve_los_efectos		;d64f
	ld hl,(0d76ah)		;d652   ; por donde va el efecto del canal A
	ld a,(hl)			;d655   ; 0xFF, acabado
	inc a			;d656   ; 0: acabado
	ld b,a			;d657
	ld hl,(0d76ch)		;d658   ; por donde va el efecto del canal B
	ld a,(hl)			;d65b   ; el del canal B
	inc a			;d65c
	or b			;d65d
	ld b,a			;d65e
	ld hl,(0d76eh)		;d65f   ; por donde va el efecto del canal C
	ld a,(hl)			;d662   ; el del canal C
	inc a			;d663   ; aun suena alguno
	or b			;d664
	jp nz,espera_a_los_efectos		;d665
	xor a			;d668
	ld (0d1b5h),a		;d669   ; guarda 0xFF: los efectos los esta moviendo otro
	ret			;d66c
suena:		; E: el numero de efecto
	ld hl,(0d76ah)		;d66d   ; por donde va el efecto del canal A
	ld a,(hl)			;d670   ; lo que le queda
	inc a			;d671   ; canal A libre
	jp z,suena_en_a		;d672   ; suena en el
	ld hl,(0d76ch)		;d675   ; por donde va el efecto del canal B
	ld a,(hl)			;d678   ; lo que le queda
	inc a			;d679
	jp z,suena_en_b		;d67a   ; canal B libre
	ld hl,(0d76eh)		;d67d   ; por donde va el efecto del canal C
	ld a,(hl)			;d680   ; lo que le queda
	inc a			;d681
	jp z,suena_en_c		;d682   ; canal C libre
	ld a,(0d772h)		;d685   ; que efecto suena en el canal C
	cp e			;d688   ; es el mismo: lo vuelve a empezar
	jp z,suena_en_c		;d689   ; lo empieza otra vez
	jp c,suena_2		;d68c   ; el que suena pesa mas
suena_en_c:
	ld a,e			;d68f
	ld (0d772h),a		;d690   ; guarda que efecto suena en el canal C
	ld iy,0d76eh		;d693   ; por donde va el efecto del canal C
	jp suena_pon		;d697
suena_2:
	ld a,(0d771h)		;d69a   ; que efecto suena en el canal B
	cp e			;d69d   ; es el mismo
	jp z,suena_en_b		;d69e   ; lo empieza otra vez
	jp c,suena_3		;d6a1   ; el que suena pesa mas
suena_en_b:
	ld a,e			;d6a4
	ld (0d771h),a		;d6a5   ; guarda que efecto suena en el canal B
	ld iy,0d76ch		;d6a8   ; por donde va el efecto del canal B
	jp suena_pon		;d6ac
suena_3:
	ld a,(0d770h)		;d6af   ; que efecto suena en el canal A
	cp e			;d6b2   ; es el mismo
	jp z,suena_en_a		;d6b3   ; lo empieza otra vez
	ret c			;d6b6   ; todos valen mas: no suena
suena_en_a:
	ld a,e			;d6b7
	ld (0d770h),a		;d6b8   ; guarda que efecto suena en el canal A
	ld iy,0d76ah		;d6bb   ; por donde va el efecto del canal A
suena_pon:
	sla e		;d6bf   ; dos bytes por efecto
	ld d,000h		;d6c1
	ld hl,0d774h		;d6c3   ; la tabla de efectos
	add hl,de			;d6c6   ; su casilla en la tabla
	ld e,(hl)			;d6c7   ; su direccion
	inc hl			;d6c8
	ld d,(hl)			;d6c9
	ld (iy+000h),e		;d6ca
	ld (iy+001h),d		;d6cd
	ret			;d6d0
mueve_los_efectos:
	ld iy,0d75ch		;d6d1   ; los registros del chip de sonido
	ld c,03fh		;d6d5   ; el mezclador, con todo apagado
	ld hl,(0d76ah)		;d6d7   ; por donde va el efecto del canal A
	call paso_del_efecto		;d6da
	ld (iy+008h),e		;d6dd   ; el volumen del canal A
	jp z,mueve_los_efectos_a		;d6e0   ; sin tono
	res 0,c		;d6e3   ; deja pasar el tono
mueve_los_efectos_a:
	jp nc,mueve_los_efectos_a_2		;d6e5   ; sin ruido
	res 3,c		;d6e8   ; deja pasar el ruido
mueve_los_efectos_a_2:
	ld (0d76ah),hl		;d6ea   ; guarda por donde va el efecto del canal A
	inc iy		;d6ed   ; dos bytes de periodo por canal
	inc iy		;d6ef
	ld hl,(0d76ch)		;d6f1   ; por donde va el efecto del canal B
	call paso_del_efecto		;d6f4
	ld (iy+007h),e		;d6f7   ; el volumen del canal B
	jp z,mueve_los_efectos_b		;d6fa   ; sin tono
	res 1,c		;d6fd   ; deja pasar el tono
mueve_los_efectos_b:
	jp nc,mueve_los_efectos_b_2		;d6ff   ; sin ruido
	res 4,c		;d702   ; deja pasar el ruido
mueve_los_efectos_b_2:
	ld (0d76ch),hl		;d704   ; guarda por donde va el efecto del canal B
	inc iy		;d707   ; el canal C
	inc iy		;d709
	ld hl,(0d76eh)		;d70b   ; por donde va el efecto del canal C
	call paso_del_efecto		;d70e
	ld (iy+006h),e		;d711   ; el volumen del canal C
	jp z,mueve_los_efectos_c		;d714   ; sin tono
	res 2,c		;d717   ; deja pasar el tono
mueve_los_efectos_c:
	jp nc,mueve_los_efectos_c_2		;d719   ; sin ruido
	res 5,c		;d71c   ; deja pasar el ruido
mueve_los_efectos_c_2:
	ld (0d76eh),hl		;d71e   ; guarda por donde va el efecto del canal C
	ld (iy+003h),c		;d721   ; el mezclador
	jp escribe_el_chip		;d724
paso_del_efecto:		; E, el volumen; Z apagada, lleva tono; sin acarreo, lleva ruido
	ld e,000h		;d727   ; volumen 0, por si ha acabado
	ld a,(hl)			;d729   ; el primer byte del paso
	inc a			;d72a   ; acabado
	ret z			;d72b   ; no hay efecto: Z
	dec a			;d72c
	srl a		;d72d   ; la mitad alta del primer byte, el volumen
	srl a		;d72f   ; al volumen
	srl a		;d731   ; cuatro veces: el volumen
	srl a		;d733
	ld e,a			;d735
	ld a,(hl)			;d736
	ld b,a			;d737
	and 003h		;d738   ; los dos bits bajos
	ld (iy+001h),a		;d73a   ; tono, parte alta
	inc hl			;d73d
	ld a,(hl)			;d73e   ; el periodo
	ld (iy+000h),a		;d73f   ; tono, parte baja (a 0xD75C)
	inc hl			;d742   ; el bit 3, tono; el 2, ruido
	ld a,001h		;d743
	rr b		;d745   ; los tres bits: ruido, tono y uno que nadie mira
	rr b		;d747   ; los bits 3 y 2, al acarreo y a Z
	rr b		;d749
	ret			;d74b
escribe_el_chip:
	xor a			;d74c   ; el registro 0
	ld hl,0d75ch		;d74d   ; los registros del chip de sonido
escribe_el_chip_2:
	ld e,(hl)			;d750   ; su valor
	call 00093h		;d751   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;d754   ; el siguiente
	inc a			;d755   ; catorce registros
	cp 00eh		;d756
	jp nz,escribe_el_chip_2		;d758
	ret			;d75b

; ----------------------------------------------------------------------
; DATOS registros_sonido: Los catorce del chip
;   0xd75c..0xd76a  (14 bytes)
DATA_registros_sonido:
	defb 000h,000h,000h,000h,000h,000h,010h,03fh,000h,000h,000h,000h,000h,004h	; d75c  .......?......

; ----------------------------------------------------------------------
; DATOS por_donde_van: El efecto de cada canal
;   0xd76a..0xd770  (6 bytes)
DATA_por_donde_van:
	defw 0d773h,0d773h,0d773h	; d76a  -> DATA_efecto_vacio DATA_efecto_vacio DATA_efecto_vacio

; ----------------------------------------------------------------------
; DATOS que_suena: El numero de efecto de cada canal
;   0xd770..0xd773  (3 bytes)
DATA_que_suena:
	defb 000h,000h,000h	; d770

; ----------------------------------------------------------------------
; DATOS efecto_vacio: 0xFF: nada que tocar
;   0xd773..0xd774  (1 bytes)
DATA_efecto_vacio:
	defb 0ffh	; d773

; ----------------------------------------------------------------------
; DATOS tabla_efectos: Los catorce efectos; el 0, vacio
;   0xd774..0xd790  (28 bytes)
DATA_tabla_efectos:
	defw 0d773h,06659h,06613h,065edh,065cch,0659ah,065b3h	; d774
	defw 06648h,0660eh,06559h,06568h,0657bh,06697h,0668ah	; d782

; ======================================================================
; CODIGO 0xd790..0xd7e2  (82 bytes)
; ======================================================================


titulos:		; Quien lo ha hecho; hasta que acaba el sonido y se pulsa una tecla
	call borra_la_pantalla		;d790
	ld c,002h		;d793   ; el degradado 2
	ld h,008h		;d795   ; fila 8, columna 9: COMANDO TRACER
	ld l,009h		;d797   ; columna 9
	ld de,0d7e2h		;d799   ; COMANDO TRACER
	call escribe_en		;d79c
	ld h,00ah		;d79f   ; fila 10, columna 3: ESCRITO POR
	ld l,003h		;d7a1   ; columna 3
	ld de,0d7f0h		;d7a3   ; ESCRITO POR
	call escribe_en		;d7a6
	ld h,00bh		;d7a9   ; fila 11: GRAFICOS
	ld l,006h		;d7ab   ; columna 6
	ld de,0d80ah		;d7ad   ; GRAFICOS
	call escribe_en		;d7b0
	ld h,00ch		;d7b3
	ld l,006h		;d7b5   ; fila 12: MUSICA
	ld de,0d81eh		;d7b7   ; columna 6
	call escribe_en		;d7ba
	ld h,00eh		;d7bd   ; fila 14
	ld l,006h		;d7bf
	ld de,0d832h		;d7c1   ; fila 14: ZEUS SOFTWARE
	call escribe_en		;d7c4
	ld h,00fh		;d7c7   ; columna 6
	ld l,006h		;d7c9   ; columna 6
	ld de,0d846h		;d7cb
	call escribe_en		;d7ce   ; fila 15: DINAMIC
	call pantalla_encendida		;d7d1
	ld e,001h		;d7d4   ; efecto 1: arranque, cabina y energia a puntos
	call suena		;d7d6
	call espera_a_los_efectos		;d7d9
	call espera_a_que_suelte		;d7dc
	jp espera_una_tecla		;d7df

; ----------------------------------------------------------------------
; DATOS textos_titulos: Los titulos: el juego, el programa, los graficos, la
;   musica y las dos casas
;   0xd7e2..0xd85a  (120 bytes)
DATA_textos_titulos:
	defb 043h,04fh,04dh,041h,04eh,044h,04fh,020h,054h,052h,041h,043h,045h,0d2h	; d7e2  COMANDO TRACE.
	defb 045h,053h,043h,052h,049h,054h,04fh,020h,050h,04fh,052h,020h,052h,049h,043h,041h,052h,044h,04fh,020h,050h,055h,045h,052h,054h,0cfh	; d7f0  ESCRITO POR RICARDO PUERT.
	defb 047h,052h,041h,046h,049h,043h,04fh,053h,03ah,020h,052h,041h,055h,04ch,020h,04ch,04fh,050h,045h,0dah	; d80a  GRAFICOS: RAUL LOPE.
	defb 04dh,055h,053h,049h,043h,041h,03ah,04ah,041h,056h,049h,045h,052h,020h,043h,055h,042h,045h,044h,0cfh	; d81e  MUSICA:JAVIER CUBED.
	defb 040h,020h,05ah,045h,055h,053h,020h,053h,04fh,046h,054h,057h,041h,052h,045h,020h,031h,039h,038h,0b8h	; d832  @ ZEUS SOFTWARE 198.
	defb 040h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,04fh,046h,054h,02eh,020h,031h,039h,038h,0b8h	; d846  @ DINAMIC SOFT. 198.

; ======================================================================
; CODIGO 0xd85a..0xd9ea  (400 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA =====
; Solo suena en el menu. La partitura (0x66F8) son filas de cuatro direcciones: lo que toca cada canal y la forma del volumen. Cada nota, tres
; bytes: interrupciones que dura y periodo.
; ----------------------------------------------------------------------
musica:
	ld hl,066f8h		;d85a   ; la partitura
	di			;d85d
	ld (0d9ech),hl		;d85e   ; guarda el principio de la partitura
musica_desde_el_principio:
	ld (0d9eah),hl		;d861   ; guarda por donde va la partitura
musica_fila:		; Tambien cuando un canal acaba la suya
	ld hl,(0d9eah)		;d864   ; por donde va la partitura
	ld iy,0da0eh		;d867   ; la ficha del primer canal
	ld b,003h		;d86b   ; tres canales
musica_canal:
	ld (iy+000h),000h		;d86d   ; por donde va la forma del volumen
	ld (iy+001h),000h		;d871   ; lo que le queda a la nota
	ld (iy+008h),000h		;d875   ; hay efecto en el canal
	ld e,(hl)			;d879   ; lo que toca el canal
	inc hl			;d87a
	ld d,(hl)			;d87b
	inc hl			;d87c
	ld a,e			;d87d
	and d			;d87e   ; 0xFFFF
	cp 0ffh		;d87f   ; fin de la partitura
	jr nz,musica_canal_2		;d881   ; 0xFFFF: se acabo, vuelta a empezar
	ld hl,(0d9ech)		;d883   ; el principio de la partitura
	jr musica_desde_el_principio		;d886
musica_canal_2:
	ld (iy+002h),e		;d888   ; lo que toca
	ld (iy+003h),d		;d88b   ; por donde va el canal, parte alta
	ld de,0000ch		;d88e   ; la ficha del canal siguiente
	add iy,de		;d891
	djnz musica_canal		;d893
	ld e,(hl)			;d895   ; la cuarta: la forma del volumen
	inc hl			;d896
	ld d,(hl)			;d897
	inc hl			;d898
	ld (0d9eah),hl		;d899   ; guarda por donde va la partitura
	ld hl,0d9f0h		;d89c   ; las tres formas del volumen
	ex de,hl			;d89f
	ld bc,0001eh		;d8a0   ; treinta bytes: diez pasos por canal
	ldir		;d8a3   ; las copia
	ld hl,interrupcion_de_la_musica		;d8a5   ; la que toca la musica
	ld (09798h),hl		;d8a8   ; la interrupcion pasa a ser la de la musica
	ld a,028h		;d8ab   ; 40 interrupciones
	di			;d8ad
	ld (ld900h),a		;d8ae   ; 40 por paso
	ld a,007h		;d8b1   ; el mezclador
	ld c,0b8h		;d8b3   ; solo tono
	call registro_al_chip		;d8b5
	ld a,006h		;d8b8   ; el ruido, a la mitad
	ld c,01fh		;d8ba   ; el ruido
	call registro_al_chip		;d8bc
	ld a,008h		;d8bf   ; los tres canales, callados
	call calla_un_canal		;d8c1
	ld a,009h		;d8c4   ; canal B
	call calla_un_canal		;d8c6
	ld a,00ah		;d8c9   ; canal C
	call calla_un_canal		;d8cb
L_D8CE:
	ei			;d8ce   ; 0xD924 lo cambia por un nop mientras lee la fila siguiente
	ret			;d8cf
calla_un_canal:
	ld c,000h		;d8d0   ; volumen 0
	jp registro_al_chip		;d8d2
donde_va_el_canal:
	ld l,(iy+002h)		;d8d5   ; por donde va el canal, parte baja
	ld h,(iy+003h)		;d8d8   ; por donde va el canal, parte alta
	ld a,h			;d8db   ; 0: callado
	or l			;d8dc
	ret			;d8dd
interrupcion_de_la_musica:
	push af			;d8de
	push bc			;d8df
	push de			;d8e0
	push hl			;d8e1
	push ix		;d8e2
	push iy		;d8e4
	in a,(099h)		;d8e6   ; el estado del VDP: apaga su peticion
	and a			;d8e8   ; no viene del VDP
	call m,mueve_la_musica		;d8e9
	pop iy		;d8ec
	pop ix		;d8ee
	pop hl			;d8f0
	pop de			;d8f1
	pop bc			;d8f2
	pop af			;d8f3
	ei			;d8f4
	ret			;d8f5
mueve_la_musica:
	ld iy,0da0eh		;d8f6   ; tres canales
	ld b,003h		;d8fa
mueve_un_canal:
	push bc			;d8fc
	call donde_va_el_canal		;d8fd
L_D900:
	jr z,efecto_del_canal		;d900
	ld a,(iy+001h)		;d902   ; callado: mira si tiene un efecto
	or a			;d905   ; no ha acabado la nota
	jr z,nota_siguiente		;d906
	dec (iy+001h)		;d908   ; lo que le queda a la nota
	jr volumen_de_la_nota		;d90b
nota_siguiente:
	ld a,(hl)			;d90d   ; la nota siguiente
	dec a			;d90e   ; la cuenta de la nota nueva
	ld (iy+001h),a		;d90f   ; lo que le queda a la nota
	ld (iy+000h),0ffh		;d912   ; el volumen, desde el principio
	inc hl			;d916   ; el periodo de la nota
	ld d,(iy+006h)		;d917   ; el registro del tono
	call periodo_al_chip		;d91a   ; el periodo
	ld a,(hl)			;d91d   ; 0xFF detras de la nota
	cp 0ffh		;d91e   ; fin del canal: pasa a la fila siguiente
	jr nz,nota_siguiente_2		;d920
	pop bc			;d922
	xor a			;d923   ; 0: un nop en 0xD8CE, para que no se enciendan las interrupciones
	ld (ld8ceh),a		;d924   ; escribe dentro de la instruccion de 0xD8CE
	call musica_fila		;d927
	ld a,0fbh		;d92a   ; 0xFB: el ei otra vez
	ld (ld8ceh),a		;d92c   ; escribe dentro de la instruccion de 0xD8CE
	ret			;d92f
nota_siguiente_2:
	ld (iy+002h),l		;d930   ; por donde va el canal, parte baja
	ld (iy+003h),h		;d933   ; por donde va el canal, parte alta
	pop bc			;d936   ; solo con las notas del primer canal
	push bc			;d937
	ld a,b			;d938   ; B vale 3 en el primer canal
	cp 003h		;d939   ; solo el primero
	jp nz,volumen_de_la_nota		;d93b
	ld a,(0d9efh)		;d93e   ; el estado de la luz de mayusculas
	xor 001h		;d941   ; encendida, apagada
	ld (0d9efh),a		;d943   ; guarda el estado de la luz de mayusculas
	call 00132h		;d946   ; BIOS CHGCAP - Alternates the CAPS lamp status | la luz de mayusculas cambia con cada nota
volumen_de_la_nota:
	ld a,(iy+000h)		;d949   ; por donde va la forma del volumen
	cp 009h		;d94c   ; diez pasos
	jr z,volumen_de_la_nota_2		;d94e
	inc (iy+000h)		;d950   ; por donde va la forma del volumen
volumen_de_la_nota_2:
	call volumen_al_chip		;d953
canal_siguiente:
	ld de,0000ch		;d956   ; doce bytes por canal
	add iy,de		;d959
	pop bc			;d95b
	djnz mueve_un_canal		;d95c
	ret			;d95e

; ----------------------------------------------------------------------
; Un canal callado puede llevar un efecto (campos 8 a 11), pero nadie los rellena: 0xD875 los borra y no hay otra escritura en el programa.
; ----------------------------------------------------------------------
efecto_del_canal:
	ld a,(iy+008h)		;d95f   ; hay efecto en el canal
	or a			;d962
	jr z,canal_siguiente		;d963
	ld a,(iy+009h)		;d965   ; lo que le queda al paso del efecto
	or a			;d968
	jr z,efecto_del_canal_2		;d969
	dec (iy+009h)		;d96b   ; lo que le queda al paso del efecto
	jr canal_siguiente		;d96e
efecto_del_canal_2:
	ld a,(0d9eeh)		;d970   ; lo que dura cada paso de un efecto de la musica
	ld (iy+009h),a		;d973   ; lo que le queda al paso del efecto
	ld l,(iy+00ah)		;d976   ; por donde va el efecto
	ld h,(iy+00bh)		;d979   ; por donde va el efecto
	ld a,(hl)			;d97c   ; 0xFF: se acabo
	cp 0ffh		;d97d   ; fin del efecto
	jr nz,efecto_del_canal_3		;d97f
	ld (iy+008h),000h		;d981   ; hay efecto en el canal
	ld c,000h		;d985
	jr efecto_del_canal_6		;d987
efecto_del_canal_3:
	ld d,a			;d989   ; el bit 2: ruido
	bit 2,d		;d98a   ; con ruido o sin el
	jr z,efecto_del_canal_4		;d98c
	ld c,0a8h		;d98e   ; tono y ruido
	jr efecto_del_canal_5		;d990
efecto_del_canal_4:
	ld c,0b8h		;d992   ; solo tono
efecto_del_canal_5:
	ld a,007h		;d994
	call registro_al_chip		;d996
	inc hl			;d999
	ld c,(hl)			;d99a
	inc hl			;d99b
	ld (iy+00ah),l		;d99c   ; por donde va el efecto
	ld (iy+00bh),h		;d99f   ; por donde va el efecto
	ld a,(iy+006h)		;d9a2   ; el registro del tono
	push af			;d9a5
	call registro_al_chip		;d9a6
	ld a,d			;d9a9   ; los dos bits bajos: la parte alta del periodo
	and 003h		;d9aa   ; los dos bits de mas peso
	ld c,a			;d9ac
	pop af			;d9ad
	inc a			;d9ae
	call registro_al_chip		;d9af   ; los cuatro altos: el volumen
	ld c,d			;d9b2   ; cuatro veces: el volumen
	srl c		;d9b3
	srl c		;d9b5
	srl c		;d9b7
	srl c		;d9b9
efecto_del_canal_6:
	call volumen_al_chip_2		;d9bb
	jr canal_siguiente		;d9be
periodo_al_chip:
	ld a,d			;d9c0   ; la parte baja
	ld c,(hl)			;d9c1   ; la parte baja del periodo
	inc hl			;d9c2
	call registro_al_chip		;d9c3
	ld a,d			;d9c6   ; la parte alta
	inc a			;d9c7   ; el registro siguiente
	ld c,(hl)			;d9c8
	inc hl			;d9c9
	jr registro_al_chip		;d9ca
volumen_al_chip:
	ld c,000h		;d9cc   ; la nota que suena|||su periodo
	dec hl			;d9ce
	ld a,(hl)			;d9cf
	dec hl			;d9d0
	or (hl)			;d9d1   ; periodo 0: silencio
	jr z,volumen_al_chip_2		;d9d2
	ld e,(iy+000h)		;d9d4   ; por donde va la forma del volumen
	ld d,000h		;d9d7   ; el paso
	ld l,(iy+004h)		;d9d9   ; la forma del volumen
	ld h,(iy+005h)		;d9dc   ; la forma del volumen
	add hl,de			;d9df   ; el volumen
	ld c,(hl)			;d9e0
volumen_al_chip_2:
	ld a,(iy+007h)		;d9e1   ; el registro del volumen
registro_al_chip:		; A, el registro; C, el valor
	ld e,c			;d9e4   ; el registro 0 a 13
	call 00093h		;d9e5   ; BIOS WRTPSG - Writes data to PSG-register
	di			;d9e8
	ret			;d9e9

; ----------------------------------------------------------------------
; DATOS variables_musica: Por donde va la partitura, su principio, el paso de
;   los efectos y la luz
;   0xd9ea..0xd9f0  (6 bytes)
DATA_variables_musica:
	defw 00000h,00000h	; d9ea
	defb 001h	; d9ee
	defb 000h	; d9ef

; ----------------------------------------------------------------------
; DATOS formas_del_volumen: Diez pasos por canal
;   0xd9f0..0xda0e  (30 bytes)
DATA_formas_del_volumen:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9f0  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d9fa  ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da04  ..........

; ----------------------------------------------------------------------
; DATOS canales: Tres fichas de doce bytes
;   0xda0e..0xda32  (36 bytes)
DATA_canales:
	defb 000h,000h,000h,000h,0f0h,0d9h,000h,008h,000h,000h,000h,000h	; da0e  ............
	defb 000h,000h,000h,000h,0fah,0d9h,002h,009h,000h,000h,000h,000h	; da1a  ............
	defb 000h,000h,000h,000h,004h,0dah,004h,00ah,000h,000h,000h,000h	; da26  ............

; ----------------------------------------------------------------------
; DATOS resto_final: Un byte que nadie lee
;   0xda32..0xda33  (1 bytes)
DATA_resto_final:
	defb 02ch	; da32
