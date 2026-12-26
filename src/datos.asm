; ==========================================================================
; COMANDO TRACER - MSX (Dinamic) - fondos, letras, rotulos, musica y efectos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS suelo_zorax: La franja del suelo de Zorax: 32x16, se repite
;   0x4000..0x4040  (64 bytes)

; ----------------------------------------------------------------------
; ===== FONDOS, LETRAS, ROTULOS, MUSICA Y EFECTOS =====
; En la cinta cargan en 0x8E20; 0xCE6F los trae aqui, a la RAM de debajo del BASIC. Los colores van como atributos del Spectrum.
; ----------------------------------------------------------------------
DATA_suelo_zorax:
	defb 055h,055h,055h,054h	; 4000
	defb 0ffh,0f7h,0fdh,0f6h	; 4004
	defb 0aeh,0efh,0f9h,0fah	; 4008
	defb 097h,01fh,0feh,0e2h	; 400c
	defb 0adh,059h,0eeh,092h	; 4010
	defb 092h,02ah,0d9h,04ch	; 4014
	defb 089h,055h,055h,090h	; 4018
	defb 040h,008h,0a2h,000h	; 401c
	defb 004h,000h,000h,042h	; 4020
	defb 099h,026h,045h,008h	; 4024
	defb 028h,098h,028h,0a9h	; 4028
	defb 006h,095h,025h,012h	; 402c
	defb 094h,06ah,056h,0d6h	; 4030
	defb 0aah,08eh,0bbh,0a9h	; 4034
	defb 0c6h,0d7h,0afh,07dh	; 4038
	defb 0fbh,0ffh,07fh,0ffh	; 403c

; ----------------------------------------------------------------------
; DATOS suelo_alfard: La franja del suelo de Alfard: 32x16, se repite
;   0x4040..0x4080  (64 bytes)
DATA_suelo_alfard:
	defb 03fh,0ffh,0ffh,0f8h	; 4040
	defb 07bh,056h,05ch,0ech	; 4044
	defb 060h,089h,035h,0a4h	; 4048
	defb 0d5h,014h,052h,04eh	; 404c
	defb 0e0h,091h,008h,012h	; 4050
	defb 092h,000h,001h,026h	; 4054
	defb 040h,000h,000h,00ah	; 4058
	defb 000h,000h,000h,004h	; 405c
	defb 000h,000h,000h,000h	; 4060
	defb 021h,040h,008h,021h	; 4064
	defb 08ah,004h,045h,04ah	; 4068
	defb 055h,055h,00ah,055h	; 406c
	defb 0aah,0b2h,035h,0aeh	; 4070
	defb 0fdh,0ddh,057h,07fh	; 4074
	defb 0ffh,0ffh,0ffh,0ffh	; 4078
	defb 0ffh,0ffh,0ffh,0ffh	; 407c

; ----------------------------------------------------------------------
; DATOS suelo_grisum: La franja del suelo de Grisum: 32x16, se repite
;   0x4080..0x40c0  (64 bytes)
DATA_suelo_grisum:
	defb 0f8h,03fh,0ffh,0ffh	; 4080
	defb 09ch,0c0h,0aah,0aah	; 4084
	defb 059h,087h,0ffh,0ffh	; 4088
	defb 0b3h,02fh,0ffh,0ffh	; 408c
	defb 0e6h,07fh,0ffh,0ffh	; 4090
	defb 0cdh,0ffh,0ffh,0ffh	; 4094
	defb 09fh,0ffh,0ebh,0beh	; 4098
	defb 02fh,0feh,0d1h,015h	; 409c
	defb 05dh,08dh,0a6h,0cah	; 40a0
	defb 02ah,06bh,015h,058h	; 40a4
	defb 006h,0c6h,00ch,070h	; 40a8
	defb 08eh,0d6h,0aeh,09ah	; 40ac
	defb 03ch,06eh,06fh,05dh	; 40b0
	defb 0fah,0f6h,0f7h,0aeh	; 40b4
	defb 0efh,0ffh,07dh,0edh	; 40b8
	defb 0ffh,0ffh,0dfh,0dfh	; 40bc

; ----------------------------------------------------------------------
; DATOS casillas_zorax: Las 64 casillas del fondo lejano de Zorax: ocho bytes
;   de dibujo y cuatro atributos del Spectrum, uno por cada color que puede
;   llevar
;   0x40c0..0x43c0  (768 bytes)
DATA_casillas_zorax:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 40c0  ........
	defb 007h,045h,044h,043h	; 40c8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 40cc  ........
	defb 005h,005h,005h,005h	; 40d4
	defb 060h,020h,00dh,016h,002h,001h,000h,000h	; 40d8  ` ......
	defb 007h,007h,007h,007h	; 40e0
	defb 000h,000h,020h,0f8h,027h,002h,001h,000h	; 40e4  .. .'...
	defb 007h,007h,007h,007h	; 40ec
	defb 000h,000h,0d0h,0b8h,010h,014h,003h,000h	; 40f0  ........
	defb 007h,007h,007h,007h	; 40f8
	defb 002h,007h,005h,008h,008h,014h,0b8h,0e0h	; 40fc  ........
	defb 007h,007h,007h,007h	; 4104
	defb 000h,000h,000h,084h,00eh,01eh,009h,004h	; 4108  ........
	defb 007h,007h,007h,007h	; 4110
	defb 000h,000h,000h,000h,001h,007h,03bh,0d1h	; 4114  ......;.
	defb 007h,007h,007h,007h	; 411c
	defb 003h,00ah,01ch,030h,068h,0a0h,010h,000h	; 4120  ...0h...
	defb 007h,007h,007h,007h	; 4128
	defb 088h,000h,001h,001h,000h,002h,000h,000h	; 412c  ........
	defb 007h,007h,007h,007h	; 4134
	defb 042h,000h,080h,001h,003h,000h,000h,000h	; 4138  B.......
	defb 007h,007h,007h,017h	; 4140
	defb 03fh,096h,0aah,001h,010h,000h,000h,000h	; 4144  ?.......
	defb 007h,007h,017h,017h	; 414c
	defb 083h,082h,020h,058h,008h,000h,010h,000h	; 4150  .. X....
	defb 007h,017h,017h,017h	; 4158
	defb 004h,006h,00eh,01ah,02eh,02dh,048h,0c1h	; 415c  .....-H.
	defb 007h,007h,007h,007h	; 4164
	defb 000h,000h,008h,018h,05ch,0b4h,0a2h,027h	; 4168  ....\..'
	defb 007h,007h,007h,007h	; 4170
	defb 000h,000h,000h,000h,000h,000h,000h,0e4h	; 4174  ........
	defb 007h,007h,007h,016h	; 417c
	defb 000h,000h,000h,000h,000h,030h,068h,0c8h	; 4180  .....0h.
	defb 007h,007h,016h,017h	; 4188
	defb 001h,003h,006h,034h,072h,048h,0e0h,080h	; 418c  ...4rH..
	defb 007h,016h,017h,045h	; 4194
	defb 000h,000h,020h,04bh,052h,034h,05ah,0c0h	; 4198  .. KR4Z.
	defb 044h,044h,044h,044h	; 41a0
	defb 000h,000h,000h,000h,011h,08ch,064h,03ah	; 41a4  ......d:
	defb 044h,044h,044h,017h	; 41ac
	defb 000h,000h,000h,004h,002h,0a6h,0d9h,010h	; 41b0  ........
	defb 044h,044h,017h,017h	; 41b8
	defb 000h,000h,000h,000h,044h,0a2h,06eh,019h	; 41bc  ....D.n.
	defb 044h,017h,017h,017h	; 41c4
	defb 00fh,079h,0d2h,061h,011h,006h,0c5h,011h	; 41c8  .y.a....
	defb 046h,046h,046h,046h	; 41d0
	defb 000h,080h,0e1h,03fh,0ach,046h,014h,022h	; 41d4  ...?.F."
	defb 046h,046h,046h,017h	; 41dc
	defb 000h,00fh,0f9h,02ch,091h,04ah,0c6h,022h	; 41e0  ...,.J."
	defb 046h,046h,017h,006h	; 41e8
	defb 000h,0e0h,033h,076h,02dh,0d7h,04dh,090h	; 41ec  ..3v-.M.
	defb 046h,017h,006h,006h	; 41f4
	defb 001h,00fh,035h,04ah,081h,040h,014h,001h	; 41f8  ..5J.@..
	defb 044h,044h,044h,017h	; 4200
	defb 0ffh,0abh,055h,0aah,055h,0aah,000h,055h	; 4204  ..U.U..U
	defb 044h,044h,017h,044h	; 420c
	defb 080h,0f0h,04ch,0a2h,041h,002h,008h,010h	; 4210  ..L.A...
	defb 044h,017h,044h,044h	; 4218
	defb 090h,008h,02eh,013h,008h,002h,000h,000h	; 421c  ........
	defb 045h,045h,045h,045h	; 4224
	defb 003h,00ch,039h,0d4h,008h,020h,000h,001h	; 4228  ..9.. ..
	defb 045h,045h,045h,045h	; 4230
	defb 0e0h,070h,028h,014h,014h,039h,050h,020h	; 4234  .p(..9P 
	defb 045h,045h,045h,017h	; 423c
	defb 022h,012h,011h,023h,031h,041h,082h,001h	; 4240  "..#1A..
	defb 045h,045h,017h,044h	; 4248
	defb 000h,000h,000h,01ch,024h,028h,042h,080h	; 424c  ....$(B.
	defb 045h,017h,044h,017h	; 4254
	defb 000h,00fh,03dh,04ah,085h,040h,014h,001h	; 4258  ..=J.@..
	defb 044h,044h,044h,017h	; 4260
	defb 0ffh,0ebh,055h,0aah,055h,02ah,000h,041h	; 4264  ..U.U*.A
	defb 044h,044h,017h,044h	; 426c
	defb 000h,0f0h,07ch,0aah,051h,002h,028h,000h	; 4270  ..|.Q.(.
	defb 044h,017h,044h,017h	; 4278
	defb 01ch,01eh,02eh,017h,00bh,041h,022h,008h	; 427c  .....A".
	defb 045h,017h,017h,017h	; 4284
	defb 020h,018h,00ch,014h,00ch,00ah,008h,0c8h	; 4288   .......
	defb 044h,017h,055h,017h	; 4290
	defb 0a8h,018h,008h,018h,009h,016h,008h,010h	; 4294  ........
	defb 044h,017h,054h,017h	; 429c
	defb 008h,010h,02ch,052h,028h,010h,028h,014h	; 42a0  ..,R(.(.
	defb 044h,017h,054h,017h	; 42a8
	defb 000h,000h,018h,034h,024h,010h,000h,000h	; 42ac  ...4$...
	defb 043h,017h,043h,017h	; 42b4
	defb 000h,03ch,07eh,06ah,050h,042h,028h,000h	; 42b8  .<~jPB(.
	defb 043h,017h,043h,017h	; 42c0
	defb 03ch,07ah,0fdh,0e8h,0b5h,090h,042h,014h	; 42c4  <z....B.
	defb 043h,017h,054h,044h	; 42cc
	defb 003h,00fh,01fh,02fh,05fh,055h,0a2h,090h	; 42d0  .../_U..
	defb 045h,045h,054h,054h	; 42d8
	defb 0f8h,0a6h,0f1h,0e9h,082h,04dh,012h,062h	; 42dc  .....M.b
	defb 045h,054h,054h,055h	; 42e4
	defb 083h,09ch,061h,006h,023h,019h,006h,029h	; 42e8  ..a.#..)
	defb 005h,005h,054h,054h	; 42f0
	defb 090h,000h,000h,020h,022h,0e9h,0feh,0f8h	; 42f4  ... "...
	defb 005h,054h,054h,045h	; 42fc
	defb 074h,06bh,053h,06ah,054h,069h,034h,029h	; 4300  tkSjTi4)
	defb 044h,044h,044h,054h	; 4308
	defb 000h,000h,080h,040h,0c0h,080h,000h,080h	; 430c  ...@....
	defb 044h,044h,054h,005h	; 4314
	defb 007h,019h,032h,020h,070h,060h,0d0h,0c0h	; 4318  ..2 p`..
	defb 044h,054h,005h,005h	; 4320
	defb 000h,000h,000h,000h,001h,062h,0b6h,00ah	; 4324  .....b..
	defb 044h,044h,044h,044h	; 432c
	defb 000h,001h,003h,006h,08ah,0cah,031h,020h	; 4330  ......1 
	defb 044h,044h,044h,044h	; 4338
	defb 015h,01ah,00bh,005h,005h,00dh,03ah,0e4h	; 433c  ......:.
	defb 044h,044h,044h,044h	; 4344
	defb 000h,006h,00ch,09ch,098h,050h,0a0h,018h	; 4348  .....P..
	defb 044h,044h,044h,044h	; 4350
	defb 0aeh,0cbh,081h,0a2h,0d0h,071h,03bh,00eh	; 4354  .....q;.
	defb 044h,044h,044h,044h	; 435c
	defb 001h,007h,00eh,00ch,02ah,075h,0c0h,000h	; 4360  ....*u..
	defb 044h,044h,044h,054h	; 4368
	defb 0f3h,0abh,006h,00ch,02ch,06ch,08eh,013h	; 436c  ....,l..
	defb 044h,044h,054h,03fh	; 4374
	defb 0a0h,000h,000h,080h,046h,05ah,0d1h,0a0h	; 4378  ....FZ..
	defb 044h,054h,03fh,015h	; 4380
	defb 000h,003h,00ch,011h,02fh,078h,068h,0c8h	; 4384  ..../xh.
	defb 045h,045h,054h,015h	; 438c
	defb 000h,0c0h,030h,068h,0fch,01eh,016h,003h	; 4390  ..0h....
	defb 045h,054h,015h,015h	; 4398
	defb 082h,085h,002h,055h,050h,032h,01ah,007h	; 439c  ...UP2..
	defb 005h,005h,054h,015h	; 43a4
	defb 021h,051h,0a8h,042h,00ah,04ch,058h,0e0h	; 43a8  !Q.B.LX.
	defb 005h,054h,015h,015h	; 43b0
	defb 04ch,042h,0a8h,004h,021h,000h,048h,001h	; 43b4  LB..!.H.
	defb 006h,006h,006h,006h	; 43bc

; ----------------------------------------------------------------------
; DATOS casillas_alfard: Las 64 casillas del fondo lejano de Alfard: ocho
;   bytes de dibujo y cuatro atributos del Spectrum, uno por cada color que
;   puede llevar
;   0x43c0..0x46c0  (768 bytes)
DATA_casillas_alfard:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 43c0  ........
	defb 007h,043h,046h,044h	; 43c8
	defb 000h,03ch,076h,07ah,050h,040h,028h,000h	; 43cc  .<vzP@(.
	defb 043h,043h,043h,043h	; 43d4
	defb 000h,000h,018h,034h,020h,010h,000h,000h	; 43d8  ...4 ...
	defb 043h,043h,043h,005h	; 43e0
	defb 03ch,07ah,0f5h,0d8h,091h,080h,040h,028h	; 43e4  <z....@(
	defb 043h,043h,005h,005h	; 43ec
	defb 003h,00ch,011h,02ah,075h,07bh,0bdh,0ffh	; 43f0  ...*u{..
	defb 043h,043h,005h,005h	; 43f8
	defb 0c0h,0b0h,018h,0d4h,0aah,0f2h,0f9h,0e9h	; 43fc  ........
	defb 043h,005h,005h,005h	; 4404
	defb 0b7h,09ah,055h,04ah,020h,010h,004h,000h	; 4408  ..UJ ...
	defb 043h,043h,005h,005h	; 4410
	defb 054h,0a0h,000h,000h,000h,000h,000h,000h	; 4414  T.......
	defb 043h,005h,005h,005h	; 441c
	defb 000h,015h,020h,055h,07fh,015h,000h,000h	; 4420  .. U....
	defb 005h,046h,046h,046h	; 4428
	defb 000h,055h,000h,055h,0ffh,055h,000h,000h	; 442c  .U.U.U..
	defb 005h,005h,005h,043h	; 4434
	defb 000h,050h,004h,052h,0feh,054h,000h,000h	; 4438  .P.R.T..
	defb 005h,043h,007h,007h	; 4440
	defb 081h,042h,024h,018h,018h,024h,042h,081h	; 4444  .B$..$B.
	defb 007h,046h,046h,046h	; 444c
	defb 000h,000h,000h,000h,020h,040h,046h,089h	; 4450  .... @F.
	defb 007h,007h,007h,007h	; 4458
	defb 000h,000h,040h,020h,020h,040h,086h,081h	; 445c  ..@  @..
	defb 007h,007h,007h,007h	; 4464
	defb 000h,000h,000h,010h,020h,04ch,052h,081h	; 4468  .... LR.
	defb 007h,007h,007h,005h	; 4470
	defb 000h,000h,000h,080h,040h,04ch,0c2h,081h	; 4474  ....@L..
	defb 007h,007h,005h,046h	; 447c
	defb 000h,000h,000h,000h,030h,040h,082h,081h	; 4480  ....0@..
	defb 007h,005h,046h,046h	; 4488
	defb 021h,012h,014h,008h,008h,054h,042h,081h	; 448c  !....TB.
	defb 007h,007h,007h,007h	; 4494
	defb 080h,040h,000h,000h,000h,032h,042h,081h	; 4498  .@...2B.
	defb 007h,047h,047h,047h	; 44a0
	defb 000h,001h,006h,01ah,030h,040h,080h,000h	; 44a4  ....0@..
	defb 044h,044h,044h,044h	; 44ac
	defb 061h,0d0h,08ah,00ch,00ah,005h,001h,000h	; 44b0  a.......
	defb 044h,044h,044h,044h	; 44b8
	defb 042h,080h,000h,000h,001h,082h,071h,018h	; 44bc  B.....q.
	defb 044h,044h,044h,044h	; 44c4
	defb 088h,05ch,026h,061h,0c1h,080h,000h,000h	; 44c8  .\&a....
	defb 044h,044h,044h,044h	; 44d0
	defb 001h,006h,008h,080h,062h,03ch,008h,000h	; 44d4  ....b<..
	defb 044h,044h,044h,044h	; 44dc
	defb 08ch,08ah,005h,000h,000h,000h,000h,000h	; 44e0  ........
	defb 044h,044h,044h,053h	; 44e8
	defb 018h,068h,0a4h,084h,006h,005h,002h,000h	; 44ec  .h......
	defb 044h,044h,053h,043h	; 44f4
	defb 000h,000h,008h,018h,014h,024h,0c2h,000h	; 44f8  .....$..
	defb 044h,053h,043h,043h	; 4500
	defb 008h,018h,028h,024h,044h,062h,0c6h,083h	; 4504  ..($Db..
	defb 044h,053h,053h,044h	; 450c
	defb 000h,000h,000h,010h,030h,050h,048h,0c8h	; 4510  ....0PH.
	defb 044h,053h,053h,053h	; 4518
	defb 000h,003h,00ch,010h,020h,040h,040h,0bbh	; 451c  .... @@.
	defb 047h,047h,047h,007h	; 4524
	defb 07eh,081h,01bh,009h,000h,000h,000h,0f7h	; 4528  ~.......
	defb 047h,047h,007h,007h	; 4530
	defb 000h,0c0h,0f0h,0e8h,074h,012h,002h,0ddh	; 4534  ....t...
	defb 047h,007h,007h,045h	; 453c
	defb 0a9h,000h,027h,012h,00dh,000h,000h,000h	; 4540  ..'.....
	defb 046h,046h,046h,007h	; 4548
	defb 055h,000h,0eah,0d4h,000h,0c3h,03ch,000h	; 454c  U.....<.
	defb 046h,046h,007h,007h	; 4554
	defb 055h,000h,024h,048h,0b0h,000h,000h,000h	; 4558  U.$H....
	defb 046h,007h,007h,045h	; 4560
	defb 014h,020h,014h,034h,034h,034h,034h,034h	; 4564  . .44444
	defb 045h,004h,007h,007h	; 456c
	defb 034h,034h,072h,000h,034h,034h,034h,034h	; 4570  44r.4444
	defb 045h,045h,045h,045h	; 4578
	defb 034h,014h,034h,010h,024h,010h,004h,020h	; 457c  4.4.$.. 
	defb 045h,045h,045h,045h	; 4584
	defb 000h,000h,007h,018h,020h,040h,04ah,037h	; 4588  .... @J7
	defb 047h,047h,047h,047h	; 4590
	defb 000h,0ffh,016h,003h,001h,0a8h,055h,07eh	; 4594  ......U~
	defb 047h,047h,047h,047h	; 459c
	defb 000h,000h,0e0h,0d8h,0e4h,002h,002h,0ech	; 45a0  ........
	defb 047h,047h,047h,047h	; 45a8
	defb 000h,000h,000h,000h,000h,002h,000h,000h	; 45ac  ........
	defb 007h,007h,007h,047h	; 45b4
	defb 000h,072h,020h,072h,020h,0dbh,000h,072h	; 45b8  .r r ..r
	defb 007h,007h,047h,047h	; 45c0
	defb 000h,000h,000h,000h,000h,040h,000h,000h	; 45c4  .....@..
	defb 007h,047h,047h,047h	; 45cc
	defb 000h,000h,000h,000h,013h,011h,027h,000h	; 45d0  ......'.
	defb 047h,047h,047h,047h	; 45d8
	defb 020h,072h,020h,052h,0ffh,066h,0ffh,000h	; 45dc   r R.f..
	defb 047h,047h,047h,047h	; 45e4
	defb 000h,000h,000h,000h,0c8h,088h,0e4h,000h	; 45e8  ........
	defb 047h,047h,047h,047h	; 45f0
	defb 000h,001h,006h,008h,010h,010h,020h,020h	; 45f4  ......  
	defb 047h,047h,047h,047h	; 45fc
	defb 000h,0ffh,000h,00bh,001h,000h,000h,000h	; 4600  ........
	defb 047h,047h,047h,047h	; 4608
	defb 000h,0f0h,03ch,07ah,07dh,00dh,002h,000h	; 460c  ..<z}...
	defb 047h,047h,047h,047h	; 4614
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; 4618  ........
	defb 047h,047h,047h,047h	; 4620
	defb 020h,040h,040h,040h,040h,040h,040h,040h	; 4624   @@@@@@@
	defb 007h,057h,057h,007h	; 462c
	defb 040h,040h,040h,040h,040h,040h,020h,000h	; 4630  @@@@@@ .
	defb 007h,057h,057h,007h	; 4638
	defb 080h,040h,040h,040h,040h,040h,040h,040h	; 463c  .@@@@@@@
	defb 007h,047h,047h,047h	; 4644
	defb 040h,040h,040h,040h,040h,040h,080h,000h	; 4648  @@@@@@..
	defb 007h,047h,047h,047h	; 4650
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4654  ........
	defb 047h,046h,006h,045h	; 465c
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4660  ........
	defb 000h,000h,000h,000h	; 4668
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 466c  ........
	defb 000h,000h,000h,000h	; 4674
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4678  ........
	defb 000h,000h,000h,000h	; 4680
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4684  ........
	defb 000h,000h,000h,000h	; 468c
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4690  ........
	defb 000h,000h,000h,000h	; 4698
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 469c  ........
	defb 005h,005h,005h,005h	; 46a4
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 46a8  ........
	defb 045h,045h,045h,045h	; 46b0
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 46b4  ........
	defb 000h,000h,000h,000h	; 46bc

; ----------------------------------------------------------------------
; DATOS casillas_grisum: Las 64 casillas del fondo lejano de Grisum: ocho
;   bytes de dibujo y cuatro atributos del Spectrum, uno por cada color que
;   puede llevar
;   0x46c0..0x49c0  (768 bytes)
DATA_casillas_grisum:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 46c0  ........
	defb 045h,044h,046h,043h	; 46c8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 46cc  ........
	defb 005h,007h,005h,005h	; 46d4
	defb 000h,000h,018h,030h,034h,018h,000h,000h	; 46d8  ...04...
	defb 043h,045h,043h,043h	; 46e0
	defb 038h,050h,0b0h,0f4h,0f8h,0b5h,04ah,03ch	; 46e4  8P....J<
	defb 043h,045h,015h,044h	; 46ec
	defb 007h,019h,023h,057h,07fh,0bfh,0fdh,0beh	; 46f0  ..#W....
	defb 043h,043h,041h,041h	; 46f8
	defb 0e0h,058h,094h,08ah,0c0h,0a9h,044h,011h	; 46fc  .X....D.
	defb 043h,041h,041h,041h	; 4704
	defb 0ddh,0beh,09fh,04fh,055h,022h,018h,007h	; 4708  ...OU"..
	defb 043h,043h,007h,045h	; 4710
	defb 000h,081h,000h,0a2h,040h,084h,010h,040h	; 4714  ....@..@
	defb 043h,007h,045h,045h	; 471c
	defb 000h,055h,000h,055h,0ffh,055h,000h,000h	; 4720  .U.U.U..
	defb 046h,046h,046h,046h	; 4728
	defb 0a8h,051h,0a2h,045h,08ah,015h,02ah,07ch	; 472c  .Q.E..*|
	defb 005h,005h,005h,005h	; 4734
	defb 0f8h,0f1h,0e3h,0c7h,08fh,01fh,03eh,07ch	; 4738  ......>|
	defb 045h,045h,045h,045h	; 4740
	defb 0f8h,0f1h,0e3h,0c7h,08fh,01fh,03ah,074h	; 4744  ......:t
	defb 045h,045h,045h,045h	; 474c
	defb 007h,04dh,007h,047h,0cfh,015h,000h,05bh	; 4750  .M.G...[
	defb 046h,046h,046h,046h	; 4758
	defb 0ffh,088h,0ffh,0ffh,0ffh,055h,000h,0beh	; 475c  .....U..
	defb 046h,046h,046h,046h	; 4764
	defb 0ffh,000h,0f8h,0fch,0feh,055h,000h,0fdh	; 4768  .....U..
	defb 046h,046h,046h,046h	; 4770
	defb 0e0h,015h,020h,025h,013h,009h,000h,0dah	; 4774  .. %....
	defb 046h,046h,046h,046h	; 477c
	defb 000h,020h,040h,040h,0a0h,018h,027h,070h	; 4780  . @@..'p
	defb 005h,005h,005h,005h	; 4788
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h	; 478c  ........
	defb 005h,005h,005h,005h	; 4794
	defb 000h,02eh,006h,000h,000h,000h,0ffh,000h	; 4798  ........
	defb 005h,005h,005h,005h	; 47a0
	defb 000h,0f4h,0f2h,032h,004h,019h,0e2h,00ch	; 47a4  ...2....
	defb 005h,005h,005h,005h	; 47ac
	defb 000h,040h,020h,040h,080h,000h,000h,000h	; 47b0  .@ @....
	defb 046h,015h,015h,044h	; 47b8
	defb 020h,040h,080h,000h,080h,000h,000h,000h	; 47bc   @......
	defb 005h,044h,044h,044h	; 47c4
	defb 000h,015h,040h,035h,01fh,005h,000h,000h	; 47c8  ..@5....
	defb 046h,046h,046h,046h	; 47d0
	defb 000h,001h,002h,005h,00ah,015h,02ah,07ch	; 47d4  ......*|
	defb 005h,005h,005h,005h	; 47dc
	defb 008h,051h,0e3h,0c6h,08fh,01eh,03eh,07ch	; 47e0  .Q....>|
	defb 045h,045h,045h,045h	; 47e8
	defb 080h,001h,003h,087h,00eh,01dh,03eh,07ch	; 47ec  ......>|
	defb 045h,045h,045h,045h	; 47f4
	defb 080h,050h,0a2h,045h,00bh,01fh,03eh,07ch	; 47f8  .P.E..>|
	defb 045h,045h,045h,045h	; 4800
	defb 020h,040h,0c2h,081h,08ah,015h,02eh,07ch	; 4804   @.....|
	defb 045h,045h,045h,044h	; 480c
	defb 000h,000h,000h,001h,006h,01dh,03ah,07ch	; 4810  ......:|
	defb 045h,045h,044h,044h	; 4818
	defb 000h,000h,080h,000h,084h,008h,01ah,074h	; 481c  .......t
	defb 045h,044h,044h,044h	; 4824
	defb 010h,008h,002h,000h,000h,010h,020h,074h	; 4828  ...... t
	defb 044h,044h,044h,044h	; 4830
	defb 07eh,03dh,03eh,0b5h,066h,042h,000h,034h	; 4834  ~=>.fB.4
	defb 044h,044h,044h,044h	; 483c
	defb 009h,049h,08ah,00ah,092h,000h,001h,058h	; 4840  .I.....X
	defb 044h,044h,044h,044h	; 4848
	defb 01eh,02ah,074h,0a8h,044h,080h,028h,054h	; 484c  .*t.D.(T
	defb 044h,044h,044h,044h	; 4854
	defb 000h,000h,013h,03fh,00eh,084h,072h,038h	; 4858  ...?..r8
	defb 044h,044h,044h,045h	; 4860
	defb 03fh,07fh,0fch,0eah,084h,011h,022h,070h	; 4864  ?....."p
	defb 044h,044h,045h,045h	; 486c
	defb 091h,012h,025h,062h,084h,00ah,054h,000h	; 4870  ..%b..T.
	defb 044h,045h,045h,045h	; 4878
	defb 000h,001h,002h,001h,003h,017h,02eh,07ch	; 487c  .......|
	defb 045h,045h,045h,045h	; 4884
	defb 007h,01fh,03dh,06ah,050h,0c0h,080h,000h	; 4888  ..=jP...
	defb 044h,044h,044h,044h	; 4890
	defb 0e0h,0f0h,074h,02fh,025h,002h,000h,000h	; 4894  ..t/%...
	defb 044h,044h,044h,044h	; 489c
	defb 000h,000h,003h,08fh,0dfh,0cah,060h,00ah	; 48a0  ......`.
	defb 044h,044h,044h,044h	; 48a8
	defb 057h,0cah,0e0h,0c1h,044h,010h,0a0h,000h	; 48ac  W...D...
	defb 044h,044h,044h,044h	; 48b4
	defb 0aah,051h,002h,051h,004h,001h,000h,000h	; 48b8  .Q.Q....
	defb 044h,044h,044h,044h	; 48c0
	defb 09ah,05eh,08dh,04eh,027h,003h,041h,020h	; 48c4  .^.N'.A 
	defb 044h,044h,044h,044h	; 48cc
	defb 039h,08eh,003h,0a0h,0d0h,0f2h,0c4h,01fh	; 48d0  9.......
	defb 044h,044h,044h,044h	; 48d8
	defb 083h,040h,080h,0e0h,030h,010h,008h,008h	; 48dc  .@..0...
	defb 044h,044h,044h,044h	; 48e4
	defb 060h,0b0h,058h,058h,04ch,05ch,04ch,0aeh	; 48e8  `.XXL\L.
	defb 044h,044h,044h,044h	; 48f0
	defb 014h,08ch,078h,030h,000h,000h,000h,000h	; 48f4  ..x0....
	defb 044h,044h,044h,015h	; 48fc
	defb 000h,00ch,00eh,006h,003h,000h,005h,00bh	; 4900  ........
	defb 044h,044h,015h,005h	; 4908
	defb 080h,080h,0c0h,040h,024h,022h,011h,092h	; 490c  ...@$"..
	defb 044h,015h,005h,005h	; 4914
	defb 000h,000h,003h,004h,008h,017h,03fh,03fh	; 4918  ......??
	defb 044h,044h,044h,044h	; 4920
	defb 00eh,0feh,016h,03fh,0feh,0fdh,0feh,0f5h	; 4924  ...?....
	defb 044h,044h,044h,044h	; 492c
	defb 062h,072h,06ah,072h,021h,004h,038h,03ch	; 4930  brjr!.8<
	defb 044h,044h,044h,044h	; 4938
	defb 000h,0e0h,0b8h,05ch,03eh,0d6h,04bh,063h	; 493c  ...\>.Kc
	defb 044h,044h,044h,044h	; 4944
	defb 000h,000h,000h,001h,002h,004h,005h,004h	; 4948  ........
	defb 044h,044h,044h,044h	; 4950
	defb 000h,000h,06ah,091h,03bh,0f8h,0e0h,0c0h	; 4954  ..j.;...
	defb 044h,044h,044h,015h	; 495c
	defb 000h,000h,000h,040h,0a0h,0d0h,038h,038h	; 4960  ...@..88
	defb 044h,044h,015h,046h	; 4968
	defb 0e8h,0c8h,064h,044h,032h,01ah,019h,00dh	; 496c  ..dD2...
	defb 044h,015h,046h,046h	; 4974
	defb 0c8h,048h,008h,048h,0e4h,0c4h,0e4h,0d4h	; 4978  .H.H....
	defb 044h,015h,015h,015h	; 4980
	defb 020h,060h,070h,050h,070h,050h,050h,0c8h	; 4984   `pPpPP.
	defb 044h,015h,007h,045h	; 498c
	defb 000h,000h,001h,007h,01fh,03ch,073h,041h	; 4990  .....<sA
	defb 044h,044h,015h,007h	; 4998
	defb 01ch,07eh,0f5h,0c2h,062h,0d4h,0e4h,0c4h	; 499c  .~..b...
	defb 044h,015h,007h,007h	; 49a4
	defb 0b8h,071h,0e3h,0c7h,08fh,01fh,03eh,07ch	; 49a8  .q....>|
	defb 045h,045h,045h,045h	; 49b0
	defb 0f8h,0f1h,0e2h,0c5h,08fh,01fh,03eh,07ch	; 49b4  ......>|
	defb 045h,045h,045h,045h	; 49bc

; ----------------------------------------------------------------------
; DATOS mapa_zorax: El fondo lejano de Zorax: 256 columnas de cinco casillas,
;   de arriba abajo. Bits 0 a 5, la casilla; 6 y 7, cual de sus colores
;   0x49c0..0x4ec0  (1280 bytes)
DATA_mapa_zorax:
	defb 00dh,009h,022h,01fh,016h	; 49c0
	defb 00eh,00ah,023h,020h,017h	; 49c5
	defb 00fh,00bh,024h,021h,018h	; 49ca
	defb 010h,00ch,080h,040h,019h	; 49cf
	defb 001h,002h,001h,000h,016h	; 49d4
	defb 029h,003h,000h,013h,017h	; 49d9
	defb 0c0h,004h,000h,014h,018h	; 49de
	defb 000h,005h,000h,015h,019h	; 49e3
	defb 000h,006h,000h,012h,016h	; 49e8
	defb 000h,007h,000h,013h,017h	; 49ed
	defb 000h,008h,000h,014h,018h	; 49f2
	defb 00dh,009h,01ah,080h,019h	; 49f7
	defb 00eh,00ah,01bh,000h,016h	; 49fc
	defb 00fh,00bh,01ch,01dh,017h	; 4a01
	defb 000h,00ch,080h,01eh,018h	; 4a06
	defb 000h,002h,000h,01fh,019h	; 4a0b
	defb 000h,003h,000h,040h,016h	; 4a10
	defb 000h,004h,000h,013h,017h	; 4a15
	defb 000h,005h,000h,014h,018h	; 4a1a
	defb 02bh,006h,000h,015h,019h	; 4a1f
	defb 0c0h,007h,000h,012h,016h	; 4a24
	defb 000h,008h,000h,013h,017h	; 4a29
	defb 00dh,009h,000h,080h,019h	; 4a2e
	defb 00eh,00ah,000h,000h,017h	; 4a33
	defb 00fh,00bh,000h,000h,016h	; 4a38
	defb 000h,00ch,000h,000h,017h	; 4a3d
	defb 000h,000h,029h,000h,016h	; 4a42
	defb 000h,000h,0c0h,015h,017h	; 4a47
	defb 000h,000h,000h,012h,016h	; 4a4c
	defb 000h,02ah,000h,013h,017h	; 4a51
	defb 000h,0c0h,000h,014h,018h	; 4a56
	defb 000h,000h,01ah,015h,017h	; 4a5b
	defb 000h,000h,01bh,080h,016h	; 4a60
	defb 000h,000h,01ch,01dh,017h	; 4a65
	defb 000h,000h,080h,01eh,016h	; 4a6a
	defb 000h,000h,022h,01fh,017h	; 4a6f
	defb 025h,026h,023h,020h,018h	; 4a74
	defb 040h,080h,024h,021h,017h	; 4a79
	defb 000h,000h,080h,040h,016h	; 4a7e
	defb 000h,000h,000h,013h,017h	; 4a83
	defb 02bh,000h,000h,014h,018h	; 4a88
	defb 0c0h,000h,029h,015h,017h	; 4a8d
	defb 000h,000h,0c0h,080h,018h	; 4a92
	defb 025h,026h,027h,028h,019h	; 4a97
	defb 040h,080h,080h,080h,016h	; 4a9c
	defb 000h,025h,026h,027h,017h	; 4aa1
	defb 000h,040h,080h,080h,016h	; 4aa6
	defb 000h,000h,000h,000h,019h	; 4aab
	defb 000h,000h,000h,000h,016h	; 4ab0
	defb 000h,02ah,000h,000h,017h	; 4ab5
	defb 000h,0c0h,025h,026h,016h	; 4aba
	defb 000h,000h,040h,080h,019h	; 4abf
	defb 000h,000h,000h,000h,016h	; 4ac4
	defb 025h,026h,027h,028h,017h	; 4ac9
	defb 040h,080h,080h,080h,018h	; 4ace
	defb 000h,000h,000h,000h,019h	; 4ad3
	defb 000h,000h,000h,012h,016h	; 4ad8
	defb 000h,029h,000h,033h,017h	; 4add
	defb 000h,0c0h,000h,034h,018h	; 4ae2
	defb 02ch,02eh,030h,035h,018h	; 4ae7
	defb 02dh,02fh,031h,036h,016h	; 4aec
	defb 040h,041h,080h,037h,017h	; 4af1
	defb 000h,000h,000h,038h,018h	; 4af6
	defb 000h,03bh,03dh,039h,019h	; 4afb
	defb 000h,03ch,03eh,03ah,016h	; 4b00
	defb 000h,040h,041h,013h,017h	; 4b05
	defb 000h,000h,000h,080h,018h	; 4b0a
	defb 025h,026h,027h,028h,019h	; 4b0f
	defb 040h,080h,080h,012h,016h	; 4b14
	defb 000h,000h,000h,013h,017h	; 4b19
	defb 029h,000h,000h,014h,018h	; 4b1e
	defb 0c0h,000h,000h,080h,019h	; 4b23
	defb 000h,000h,000h,000h,016h	; 4b28
	defb 000h,025h,026h,028h,017h	; 4b2d
	defb 000h,040h,080h,080h,018h	; 4b32
	defb 000h,000h,000h,000h,016h	; 4b37
	defb 000h,000h,029h,000h,017h	; 4b3c
	defb 02ah,000h,0c0h,000h,018h	; 4b41
	defb 0c0h,000h,000h,000h,019h	; 4b46
	defb 025h,026h,027h,028h,016h	; 4b4b
	defb 040h,080h,080h,033h,017h	; 4b50
	defb 000h,000h,000h,038h,019h	; 4b55
	defb 000h,03bh,03dh,039h,018h	; 4b5a
	defb 000h,03ch,03eh,03ah,019h	; 4b5f
	defb 000h,040h,041h,012h,016h	; 4b64
	defb 000h,000h,000h,013h,017h	; 4b69
	defb 029h,000h,000h,013h,018h	; 4b6e
	defb 0c0h,000h,000h,014h,016h	; 4b73
	defb 000h,000h,02ah,015h,017h	; 4b78
	defb 01ah,000h,0c0h,015h,019h	; 4b7d
	defb 01bh,000h,000h,014h,019h	; 4b82
	defb 01ch,01dh,022h,080h,016h	; 4b87
	defb 080h,01eh,023h,025h,017h	; 4b8c
	defb 000h,01fh,024h,040h,018h	; 4b91
	defb 000h,040h,080h,012h,016h	; 4b96
	defb 029h,000h,000h,013h,017h	; 4b9b
	defb 0c0h,000h,000h,014h,018h	; 4ba0
	defb 000h,022h,000h,01eh,019h	; 4ba5
	defb 000h,023h,020h,040h,016h	; 4baa
	defb 000h,024h,040h,01fh,017h	; 4baf
	defb 000h,080h,000h,021h,018h	; 4bb4
	defb 000h,000h,000h,040h,016h	; 4bb9
	defb 000h,000h,029h,000h,017h	; 4bbe
	defb 000h,000h,0c0h,00dh,018h	; 4bc3
	defb 000h,000h,000h,00eh,019h	; 4bc8
	defb 000h,000h,000h,010h,016h	; 4bcd
	defb 000h,02bh,000h,011h,017h	; 4bd2
	defb 000h,0c0h,007h,000h,018h	; 4bd7
	defb 000h,000h,008h,000h,016h	; 4bdc
	defb 000h,00dh,009h,000h,017h	; 4be1
	defb 000h,00eh,00ah,000h,018h	; 4be6
	defb 000h,00fh,00bh,000h,016h	; 4beb
	defb 000h,010h,00ch,000h,017h	; 4bf0
	defb 000h,000h,002h,000h,018h	; 4bf5
	defb 02ah,000h,003h,000h,019h	; 4bfa
	defb 0c0h,000h,004h,012h,016h	; 4bff
	defb 000h,000h,005h,013h,017h	; 4c04
	defb 000h,000h,006h,014h,016h	; 4c09
	defb 000h,029h,007h,015h,017h	; 4c0e
	defb 000h,0c0h,008h,080h,018h	; 4c13
	defb 000h,00dh,009h,000h,019h	; 4c18
	defb 000h,000h,002h,000h,019h	; 4c1d
	defb 000h,02bh,004h,000h,016h	; 4c22
	defb 000h,0c0h,011h,000h,017h	; 4c27
	defb 000h,005h,000h,000h,019h	; 4c2c
	defb 000h,006h,000h,000h,019h	; 4c31
	defb 000h,007h,000h,012h,016h	; 4c36
	defb 000h,008h,01ah,013h,017h	; 4c3b
	defb 00dh,009h,01bh,080h,018h	; 4c40
	defb 00eh,00ah,01bh,01dh,019h	; 4c45
	defb 00fh,00bh,01ch,01eh,016h	; 4c4a
	defb 010h,00ch,080h,01fh,017h	; 4c4f
	defb 000h,002h,000h,040h,018h	; 4c54
	defb 000h,003h,000h,012h,016h	; 4c59
	defb 000h,004h,000h,013h,017h	; 4c5e
	defb 029h,005h,000h,014h,018h	; 4c63
	defb 0c0h,006h,000h,015h,016h	; 4c68
	defb 000h,007h,000h,080h,017h	; 4c6d
	defb 000h,008h,000h,000h,018h	; 4c72
	defb 00dh,009h,01ah,000h,016h	; 4c77
	defb 00eh,00ah,01bh,000h,017h	; 4c7c
	defb 00fh,00bh,01ch,01dh,018h	; 4c81
	defb 010h,00ch,080h,01eh,016h	; 4c86
	defb 000h,004h,022h,01fh,017h	; 4c8b
	defb 029h,000h,023h,020h,016h	; 4c90
	defb 0c0h,000h,024h,021h,017h	; 4c95
	defb 000h,000h,080h,040h,016h	; 4c9a
	defb 000h,02bh,000h,000h,017h	; 4c9f
	defb 000h,0c0h,000h,000h,018h	; 4ca4
	defb 000h,026h,027h,028h,019h	; 4ca9
	defb 000h,080h,080h,012h,016h	; 4cae
	defb 000h,000h,000h,013h,017h	; 4cb3
	defb 029h,000h,000h,014h,018h	; 4cb8
	defb 0c0h,000h,000h,033h,016h	; 4cbd
	defb 000h,000h,000h,034h,017h	; 4cc2
	defb 02ch,02eh,030h,035h,016h	; 4cc7
	defb 02dh,02fh,031h,036h,017h	; 4ccc
	defb 040h,041h,080h,034h,018h	; 4cd1
	defb 000h,000h,000h,038h,016h	; 4cd6
	defb 000h,03bh,03dh,039h,017h	; 4cdb
	defb 000h,03ch,03eh,03ah,018h	; 4ce0
	defb 000h,040h,041h,033h,019h	; 4ce5
	defb 000h,000h,000h,034h,016h	; 4cea
	defb 029h,000h,000h,080h,017h	; 4cef
	defb 0c0h,000h,000h,029h,019h	; 4cf4
	defb 000h,000h,000h,0c0h,017h	; 4cf9
	defb 000h,02ah,000h,012h,016h	; 4cfe
	defb 000h,0c0h,000h,013h,019h	; 4d03
	defb 000h,000h,000h,014h,016h	; 4d08
	defb 000h,000h,000h,015h,017h	; 4d0d
	defb 02bh,000h,000h,032h,018h	; 4d12
	defb 0c0h,000h,000h,033h,019h	; 4d17
	defb 000h,000h,000h,034h,016h	; 4d1c
	defb 02ch,02eh,030h,035h,017h	; 4d21
	defb 02dh,02fh,031h,036h,018h	; 4d26
	defb 040h,041h,080h,037h,019h	; 4d2b
	defb 029h,000h,000h,038h,016h	; 4d30
	defb 0c0h,03bh,03dh,039h,017h	; 4d35
	defb 000h,03ch,03eh,03ah,018h	; 4d3a
	defb 000h,040h,041h,080h,019h	; 4d3f
	defb 000h,000h,000h,000h,018h	; 4d44
	defb 000h,000h,029h,000h,019h	; 4d49
	defb 000h,000h,0c0h,000h,018h	; 4d4e
	defb 025h,026h,027h,028h,019h	; 4d53
	defb 040h,080h,080h,080h,016h	; 4d58
	defb 040h,000h,000h,000h,017h	; 4d5d
	defb 000h,000h,000h,000h,018h	; 4d62
	defb 000h,000h,000h,000h,019h	; 4d67
	defb 02bh,000h,000h,012h,016h	; 4d6c
	defb 0c0h,000h,000h,013h,017h	; 4d71
	defb 000h,000h,000h,014h,018h	; 4d76
	defb 000h,000h,000h,034h,019h	; 4d7b
	defb 000h,02ch,02eh,030h,017h	; 4d80
	defb 000h,02dh,02fh,0b3h,018h	; 4d85
	defb 000h,040h,041h,033h,019h	; 4d8a
	defb 029h,000h,000h,034h,019h	; 4d8f
	defb 0c0h,000h,000h,038h,016h	; 4d94
	defb 000h,03bh,03dh,039h,017h	; 4d99
	defb 000h,03ch,03eh,03ah,018h	; 4d9e
	defb 000h,040h,041h,080h,019h	; 4da3
	defb 000h,000h,000h,000h,016h	; 4da8
	defb 000h,000h,029h,000h,017h	; 4dad
	defb 000h,000h,0c0h,000h,018h	; 4db2
	defb 000h,000h,000h,000h,019h	; 4db7
	defb 000h,000h,000h,000h,019h	; 4dbc
	defb 000h,000h,000h,000h,016h	; 4dc1
	defb 000h,000h,000h,000h,017h	; 4dc6
	defb 029h,000h,000h,000h,018h	; 4dcb
	defb 0c0h,000h,000h,000h,019h	; 4dd0
	defb 000h,000h,000h,012h,016h	; 4dd5
	defb 000h,000h,000h,013h,017h	; 4dda
	defb 000h,02bh,000h,014h,018h	; 4ddf
	defb 000h,0c0h,000h,015h,019h	; 4de4
	defb 000h,025h,026h,027h,016h	; 4de9
	defb 000h,040h,080h,034h,017h	; 4dee
	defb 000h,000h,000h,032h,018h	; 4df3
	defb 000h,000h,000h,033h,019h	; 4df8
	defb 02ch,02eh,030h,035h,016h	; 4dfd
	defb 02dh,02fh,080h,036h,017h	; 4e02
	defb 040h,041h,000h,037h,018h	; 4e07
	defb 000h,000h,000h,038h,019h	; 4e0c
	defb 000h,03bh,03dh,039h,016h	; 4e11
	defb 000h,03ch,03eh,03ah,017h	; 4e16
	defb 000h,040h,041h,033h,018h	; 4e1b
	defb 029h,000h,000h,036h,019h	; 4e20
	defb 0c0h,000h,000h,037h,016h	; 4e25
	defb 000h,000h,000h,038h,017h	; 4e2a
	defb 000h,03bh,03dh,039h,018h	; 4e2f
	defb 000h,03ch,03eh,03ah,019h	; 4e34
	defb 000h,040h,041h,012h,016h	; 4e39
	defb 000h,000h,000h,013h,017h	; 4e3e
	defb 025h,026h,027h,028h,018h	; 4e43
	defb 040h,080h,080h,015h,019h	; 4e48
	defb 000h,000h,025h,026h,018h	; 4e4d
	defb 000h,000h,040h,080h,019h	; 4e52
	defb 000h,000h,000h,000h,016h	; 4e57
	defb 000h,02bh,000h,000h,017h	; 4e5c
	defb 000h,0c0h,000h,000h,018h	; 4e61
	defb 000h,000h,000h,000h,019h	; 4e66
	defb 000h,000h,000h,000h,016h	; 4e6b
	defb 000h,000h,000h,00dh,017h	; 4e70
	defb 000h,029h,000h,011h,018h	; 4e75
	defb 000h,0c0h,007h,000h,019h	; 4e7a
	defb 000h,000h,008h,000h,016h	; 4e7f
	defb 000h,00dh,009h,000h,017h	; 4e84
	defb 000h,00eh,00ah,000h,018h	; 4e89
	defb 000h,00fh,00bh,000h,017h	; 4e8e
	defb 000h,010h,00ch,012h,016h	; 4e93
	defb 029h,000h,002h,014h,016h	; 4e98
	defb 0c0h,000h,008h,015h,017h	; 4e9d
	defb 000h,007h,000h,012h,018h	; 4ea2
	defb 000h,004h,000h,015h,019h	; 4ea7
	defb 000h,005h,01ah,080h,016h	; 4eac
	defb 000h,006h,01bh,000h,017h	; 4eb1
	defb 000h,007h,01ch,01dh,018h	; 4eb6
	defb 000h,008h,080h,01eh,019h	; 4ebb

; ----------------------------------------------------------------------
; DATOS mapa_alfard: El fondo lejano de Alfard: 256 columnas de cinco
;   casillas, de arriba abajo. Bits 0 a 5, la casilla; 6 y 7, cual de sus
;   colores
;   0x4ec0..0x53c0  (1280 bytes)
DATA_mapa_alfard:
	defb 000h,000h,000h,000h,01ah	; 4ec0
	defb 000h,000h,000h,000h,0c0h	; 4ec5
	defb 000h,000h,000h,000h,008h	; 4eca
	defb 000h,000h,000h,000h,009h	; 4ecf
	defb 000h,01dh,020h,000h,009h	; 4ed4
	defb 000h,01eh,021h,023h,009h	; 4ed9
	defb 000h,01fh,022h,0feh,009h	; 4ede
	defb 000h,037h,080h,02fh,009h	; 4ee3
	defb 000h,000h,000h,031h,009h	; 4ee8
	defb 01dh,020h,000h,037h,009h	; 4eed
	defb 01eh,021h,023h,024h,009h	; 4ef2
	defb 01fh,022h,0feh,0feh,009h	; 4ef7
	defb 037h,080h,000h,02fh,009h	; 4efc
	defb 003h,000h,000h,031h,009h	; 4f01
	defb 040h,01dh,020h,037h,009h	; 4f06
	defb 000h,01eh,021h,023h,009h	; 4f0b
	defb 000h,01fh,022h,0feh,009h	; 4f10
	defb 000h,037h,080h,02fh,009h	; 4f15
	defb 000h,000h,000h,031h,009h	; 4f1a
	defb 000h,000h,000h,032h,009h	; 4f1f
	defb 002h,000h,000h,037h,009h	; 4f24
	defb 040h,000h,000h,000h,00ah	; 4f29
	defb 000h,000h,000h,000h,0fdh	; 4f2e
	defb 000h,000h,003h,000h,00ch	; 4f33
	defb 000h,000h,040h,000h,00dh	; 4f38
	defb 000h,000h,000h,000h,00eh	; 4f3d
	defb 000h,004h,006h,000h,00fh	; 4f42
	defb 000h,005h,007h,000h,010h	; 4f47
	defb 000h,040h,040h,000h,00eh	; 4f4c
	defb 000h,000h,000h,008h,011h	; 4f51
	defb 000h,000h,000h,009h,00bh	; 4f56
	defb 000h,000h,000h,009h,00bh	; 4f5b
	defb 026h,029h,02ch,009h,00bh	; 4f60
	defb 027h,02ah,02dh,009h,00bh	; 4f65
	defb 028h,02bh,02eh,009h,00dh	; 4f6a
	defb 037h,000h,037h,009h,00ch	; 4f6f
	defb 000h,000h,000h,009h,011h	; 4f74
	defb 002h,000h,000h,009h,00bh	; 4f79
	defb 040h,000h,013h,009h,00bh	; 4f7e
	defb 000h,000h,014h,009h,00bh	; 4f83
	defb 000h,01bh,015h,009h,00bh	; 4f88
	defb 000h,0c0h,016h,009h,00bh	; 4f8d
	defb 000h,000h,017h,009h,011h	; 4f92
	defb 000h,01ch,018h,009h,00dh	; 4f97
	defb 000h,0c0h,019h,009h,00bh	; 4f9c
	defb 000h,000h,01ah,009h,00bh	; 4fa1
	defb 000h,000h,0c0h,009h,00bh	; 4fa6
	defb 000h,000h,000h,009h,00bh	; 4fab
	defb 026h,029h,02ch,009h,00bh	; 4fb0
	defb 027h,02ah,02dh,009h,00bh	; 4fb5
	defb 028h,02bh,02eh,009h,00bh	; 4fba
	defb 037h,000h,037h,009h,00bh	; 4fbf
	defb 000h,000h,000h,009h,00bh	; 4fc4
	defb 000h,000h,000h,00ah,012h	; 4fc9
	defb 000h,000h,000h,0fdh,000h	; 4fce
	defb 000h,000h,002h,000h,008h	; 4fd3
	defb 000h,000h,040h,000h,009h	; 4fd8
	defb 000h,000h,000h,000h,009h	; 4fdd
	defb 000h,000h,000h,02fh,009h	; 4fe2
	defb 000h,000h,000h,031h,009h	; 4fe7
	defb 000h,000h,000h,032h,009h	; 4fec
	defb 01dh,020h,000h,037h,009h	; 4ff1
	defb 01eh,021h,023h,024h,009h	; 4ff6
	defb 01fh,022h,0feh,0feh,009h	; 4ffb
	defb 037h,080h,000h,000h,009h	; 5000
	defb 000h,000h,000h,02fh,009h	; 5005
	defb 000h,000h,000h,030h,009h	; 500a
	defb 000h,000h,000h,031h,009h	; 500f
	defb 003h,000h,000h,032h,009h	; 5014
	defb 040h,000h,000h,037h,00ah	; 5019
	defb 000h,000h,000h,000h,0fdh	; 501e
	defb 000h,000h,000h,000h,00ch	; 5023
	defb 002h,000h,000h,000h,010h	; 5028
	defb 040h,000h,000h,000h,000h	; 502d
	defb 000h,000h,000h,000h,013h	; 5032
	defb 000h,000h,000h,000h,014h	; 5037
	defb 000h,000h,000h,01bh,015h	; 503c
	defb 000h,000h,000h,0c0h,016h	; 5041
	defb 004h,006h,000h,000h,017h	; 5046
	defb 005h,007h,000h,01ch,018h	; 504b
	defb 040h,040h,000h,0c0h,019h	; 5050
	defb 000h,000h,000h,000h,017h	; 5055
	defb 000h,000h,000h,000h,019h	; 505a
	defb 000h,000h,000h,000h,01ah	; 505f
	defb 000h,000h,000h,000h,0c0h	; 5064
	defb 000h,000h,000h,000h,00fh	; 5069
	defb 000h,000h,003h,000h,000h	; 506e
	defb 000h,000h,040h,000h,008h	; 5073
	defb 000h,000h,000h,000h,009h	; 5078
	defb 01dh,020h,000h,000h,009h	; 507d
	defb 01eh,021h,023h,024h,009h	; 5082
	defb 01fh,022h,0feh,0feh,009h	; 5087
	defb 037h,080h,000h,000h,009h	; 508c
	defb 000h,000h,000h,000h,009h	; 5091
	defb 000h,000h,000h,000h,00ah	; 5096
	defb 000h,002h,000h,000h,0fdh	; 509b
	defb 000h,040h,000h,008h,011h	; 50a0
	defb 000h,000h,000h,009h,00bh	; 50a5
	defb 026h,029h,02ch,009h,00bh	; 50aa
	defb 027h,02ah,02dh,009h,00bh	; 50af
	defb 028h,02bh,02eh,009h,00bh	; 50b4
	defb 037h,000h,037h,009h,00bh	; 50b9
	defb 000h,000h,000h,009h,00bh	; 50be
	defb 000h,000h,000h,009h,00bh	; 50c3
	defb 000h,000h,000h,009h,00bh	; 50c8
	defb 000h,000h,02fh,009h,00bh	; 50cd
	defb 000h,000h,030h,009h,00bh	; 50d2
	defb 000h,000h,031h,009h,00bh	; 50d7
	defb 000h,000h,037h,009h,00bh	; 50dc
	defb 000h,003h,000h,009h,00bh	; 50e1
	defb 000h,040h,000h,009h,00bh	; 50e6
	defb 000h,000h,000h,009h,00bh	; 50eb
	defb 026h,029h,02ch,009h,00bh	; 50f0
	defb 027h,02ah,02dh,009h,00bh	; 50f5
	defb 028h,02bh,02eh,009h,00bh	; 50fa
	defb 037h,000h,037h,009h,00bh	; 50ff
	defb 000h,000h,000h,00ah,012h	; 5104
	defb 000h,000h,000h,0fdh,000h	; 5109
	defb 000h,000h,000h,000h,008h	; 510e
	defb 000h,000h,000h,000h,009h	; 5113
	defb 000h,000h,001h,000h,009h	; 5118
	defb 000h,000h,040h,000h,009h	; 511d
	defb 000h,000h,000h,000h,009h	; 5122
	defb 01dh,020h,000h,000h,009h	; 5127
	defb 01eh,021h,023h,025h,009h	; 512c
	defb 01fh,022h,0feh,0feh,009h	; 5131
	defb 037h,080h,000h,000h,009h	; 5136
	defb 000h,000h,000h,000h,009h	; 513b
	defb 000h,02fh,033h,034h,009h	; 5140
	defb 000h,030h,000h,000h,009h	; 5145
	defb 000h,031h,000h,000h,009h	; 514a
	defb 000h,032h,035h,036h,00ah	; 514f
	defb 000h,037h,000h,000h,0fdh	; 5154
	defb 003h,000h,000h,000h,013h	; 5159
	defb 040h,000h,000h,000h,014h	; 515e
	defb 000h,000h,000h,01bh,015h	; 5163
	defb 000h,000h,000h,0c0h,016h	; 5168
	defb 000h,000h,000h,000h,019h	; 516d
	defb 000h,002h,000h,000h,01ah	; 5172
	defb 000h,040h,000h,000h,0c0h	; 5177
	defb 000h,000h,000h,000h,008h	; 517c
	defb 000h,000h,000h,02fh,009h	; 5181
	defb 000h,000h,000h,030h,009h	; 5186
	defb 000h,000h,000h,031h,009h	; 518b
	defb 002h,000h,000h,072h,009h	; 5190
	defb 040h,000h,000h,037h,009h	; 5195
	defb 000h,000h,000h,000h,009h	; 519a
	defb 000h,000h,000h,000h,009h	; 519f
	defb 000h,000h,000h,000h,009h	; 51a4
	defb 000h,000h,003h,000h,009h	; 51a9
	defb 002h,000h,040h,000h,009h	; 51ae
	defb 040h,000h,000h,000h,009h	; 51b3
	defb 000h,000h,000h,000h,009h	; 51b8
	defb 000h,000h,000h,000h,009h	; 51bd
	defb 000h,000h,000h,02fh,009h	; 51c2
	defb 000h,000h,000h,030h,009h	; 51c7
	defb 000h,000h,000h,031h,009h	; 51cc
	defb 000h,000h,000h,032h,009h	; 51d1
	defb 000h,001h,000h,037h,00ah	; 51d6
	defb 000h,040h,000h,000h,0fdh	; 51db
	defb 000h,000h,008h,000h,011h	; 51e0
	defb 000h,000h,009h,011h,00bh	; 51e5
	defb 000h,02fh,009h,00bh,00bh	; 51ea
	defb 000h,030h,009h,00bh,00bh	; 51ef
	defb 000h,031h,009h,00bh,00bh	; 51f4
	defb 000h,032h,009h,00bh,00bh	; 51f9
	defb 000h,037h,00ah,010h,011h	; 51fe
	defb 000h,000h,0fdh,000h,000h	; 5203
	defb 000h,000h,000h,000h,008h	; 5208
	defb 01dh,020h,000h,000h,009h	; 520d
	defb 01eh,021h,023h,024h,009h	; 5212
	defb 01fh,022h,0feh,0feh,009h	; 5217
	defb 037h,080h,000h,000h,009h	; 521c
	defb 000h,000h,000h,000h,00ah	; 5221
	defb 000h,000h,002h,000h,0fdh	; 5226
	defb 000h,000h,040h,000h,013h	; 522b
	defb 003h,000h,000h,000h,014h	; 5230
	defb 040h,000h,000h,01bh,015h	; 5235
	defb 000h,000h,000h,0c0h,016h	; 523a
	defb 000h,000h,000h,000h,017h	; 523f
	defb 000h,000h,000h,01ch,018h	; 5244
	defb 000h,000h,000h,0c0h,019h	; 5249
	defb 000h,000h,001h,000h,019h	; 524e
	defb 000h,000h,040h,000h,01ah	; 5253
	defb 002h,000h,000h,000h,0c0h	; 5258
	defb 040h,000h,000h,000h,008h	; 525d
	defb 000h,000h,001h,000h,009h	; 5262
	defb 000h,000h,040h,000h,009h	; 5267
	defb 01dh,020h,000h,000h,009h	; 526c
	defb 01eh,021h,023h,025h,009h	; 5271
	defb 01fh,022h,0feh,0feh,009h	; 5276
	defb 037h,080h,000h,02fh,009h	; 527b
	defb 000h,000h,000h,030h,009h	; 5280
	defb 000h,000h,000h,031h,009h	; 5285
	defb 000h,000h,000h,032h,009h	; 528a
	defb 000h,000h,000h,037h,009h	; 528f
	defb 000h,000h,000h,000h,00ah	; 5294
	defb 000h,000h,003h,000h,0fdh	; 5299
	defb 000h,000h,040h,000h,013h	; 529e
	defb 000h,000h,000h,000h,014h	; 52a3
	defb 000h,000h,000h,01bh,015h	; 52a8
	defb 000h,000h,000h,0c0h,016h	; 52ad
	defb 000h,000h,000h,000h,0c0h	; 52b2
	defb 000h,000h,000h,000h,008h	; 52b7
	defb 000h,000h,000h,02fh,009h	; 52bc
	defb 000h,000h,000h,030h,009h	; 52c1
	defb 000h,002h,000h,031h,009h	; 52c6
	defb 000h,040h,000h,032h,009h	; 52cb
	defb 000h,000h,000h,037h,009h	; 52d0
	defb 000h,000h,000h,000h,009h	; 52d5
	defb 003h,02fh,033h,034h,009h	; 52da
	defb 002h,030h,000h,000h,009h	; 52df
	defb 040h,031h,000h,000h,009h	; 52e4
	defb 000h,032h,035h,036h,009h	; 52e9
	defb 000h,037h,000h,000h,009h	; 52ee
	defb 000h,000h,000h,000h,009h	; 52f3
	defb 000h,000h,000h,000h,009h	; 52f8
	defb 000h,003h,000h,000h,009h	; 52fd
	defb 000h,040h,000h,013h,009h	; 5302
	defb 000h,000h,000h,014h,009h	; 5307
	defb 000h,000h,013h,013h,009h	; 530c
	defb 000h,000h,017h,014h,00ah	; 5311
	defb 000h,01bh,016h,0c0h,0fdh	; 5316
	defb 000h,0c0h,017h,008h,011h	; 531b
	defb 000h,000h,014h,009h,00bh	; 5320
	defb 000h,01bh,015h,009h,00bh	; 5325
	defb 000h,0c0h,016h,009h,00bh	; 532a
	defb 000h,000h,017h,009h,00bh	; 532f
	defb 000h,01ch,018h,009h,00bh	; 5334
	defb 000h,0c0h,019h,009h,00bh	; 5339
	defb 001h,000h,01ah,009h,00bh	; 533e
	defb 040h,000h,0c0h,009h,00bh	; 5343
	defb 000h,000h,000h,00ah,012h	; 5348
	defb 000h,000h,000h,0fdh,00eh	; 534d
	defb 000h,000h,000h,000h,00fh	; 5352
	defb 01dh,020h,000h,000h,000h	; 5357
	defb 01eh,021h,023h,024h,025h	; 535c
	defb 01fh,022h,0feh,0feh,0feh	; 5361
	defb 037h,080h,000h,000h,013h	; 5366
	defb 000h,000h,000h,000h,014h	; 536b
	defb 000h,000h,000h,01bh,015h	; 5370
	defb 000h,003h,000h,0c0h,016h	; 5375
	defb 000h,040h,000h,000h,017h	; 537a
	defb 000h,000h,000h,01ch,018h	; 537f
	defb 000h,000h,000h,0c0h,019h	; 5384
	defb 000h,000h,000h,000h,01ah	; 5389
	defb 000h,000h,000h,000h,013h	; 538e
	defb 000h,000h,000h,000h,014h	; 5393
	defb 000h,004h,006h,01bh,015h	; 5398
	defb 000h,005h,007h,0c0h,016h	; 539d
	defb 002h,040h,040h,000h,017h	; 53a2
	defb 040h,003h,000h,01ch,018h	; 53a7
	defb 000h,040h,000h,0c0h,019h	; 53ac
	defb 000h,000h,000h,000h,017h	; 53b1
	defb 000h,000h,000h,01ch,018h	; 53b6
	defb 000h,000h,000h,0c0h,019h	; 53bb

; ----------------------------------------------------------------------
; DATOS mapa_grisum: El fondo lejano de Grisum: 256 columnas de cinco
;   casillas, de arriba abajo. Bits 0 a 5, la casilla; 6 y 7, cual de sus
;   colores
;   0x53c0..0x58c0  (1280 bytes)
DATA_mapa_grisum:
	defb 041h,01ch,00ah,008h,009h	; 53c0
	defb 041h,01ah,00ah,008h,009h	; 53c5
	defb 041h,01bh,00ah,008h,009h	; 53ca
	defb 016h,000h,00ah,008h,009h	; 53cf
	defb 008h,017h,00bh,008h,009h	; 53d4
	defb 008h,009h,00ah,008h,009h	; 53d9
	defb 008h,009h,00ah,008h,009h	; 53de
	defb 008h,009h,00ah,008h,009h	; 53e3
	defb 008h,009h,00ah,00ch,010h	; 53e8
	defb 008h,009h,00ah,00dh,011h	; 53ed
	defb 008h,009h,00bh,00dh,011h	; 53f2
	defb 008h,009h,00bh,00dh,011h	; 53f7
	defb 008h,009h,00ah,00eh,012h	; 53fc
	defb 008h,009h,00ah,00fh,013h	; 5401
	defb 008h,009h,00ah,008h,009h	; 5406
	defb 008h,009h,00ah,008h,009h	; 540b
	defb 008h,009h,00ah,008h,009h	; 5410
	defb 008h,009h,00ah,008h,009h	; 5415
	defb 008h,009h,00bh,008h,009h	; 541a
	defb 008h,009h,00ah,008h,009h	; 541f
	defb 008h,009h,00ah,008h,009h	; 5424
	defb 008h,009h,00ah,008h,009h	; 5429
	defb 008h,009h,00bh,008h,009h	; 542e
	defb 008h,015h,0ffh,008h,009h	; 5433
	defb 014h,001h,01bh,008h,009h	; 5438
	defb 080h,041h,01dh,008h,009h	; 543d
	defb 041h,041h,000h,008h,009h	; 5442
	defb 002h,041h,041h,00ch,010h	; 5447
	defb 0c0h,041h,041h,00dh,012h	; 544c
	defb 041h,041h,041h,00fh,013h	; 5451
	defb 041h,041h,041h,008h,009h	; 5456
	defb 041h,041h,041h,008h,009h	; 545b
	defb 041h,003h,041h,008h,009h	; 5460
	defb 041h,0c0h,041h,014h,015h	; 5465
	defb 041h,041h,041h,080h,001h	; 546a
	defb 041h,041h,041h,026h,01ah	; 546f
	defb 041h,041h,002h,027h,01ah	; 5474
	defb 003h,041h,0c0h,028h,01bh	; 5479
	defb 0c0h,041h,032h,029h,01ch	; 547e
	defb 041h,041h,033h,02ah,01dh	; 5483
	defb 03bh,03ah,034h,02bh,01eh	; 5488
	defb 040h,040h,035h,02ch,01fh	; 548d
	defb 002h,041h,036h,02dh,020h	; 5492
	defb 0c0h,041h,037h,02eh,021h	; 5497
	defb 041h,03ch,038h,02fh,022h	; 549c
	defb 041h,03dh,039h,030h,023h	; 54a1
	defb 041h,040h,040h,031h,024h	; 54a6
	defb 041h,041h,041h,040h,040h	; 54ab
	defb 041h,041h,041h,041h,025h	; 54b0
	defb 041h,041h,016h,017h,00ah	; 54b5
	defb 041h,041h,008h,009h,00ah	; 54ba
	defb 041h,041h,008h,009h,00ah	; 54bf
	defb 041h,002h,008h,009h,00ah	; 54c4
	defb 041h,0c0h,008h,009h,03fh	; 54c9
	defb 041h,041h,008h,009h,00ah	; 54ce
	defb 041h,041h,008h,009h,00ah	; 54d3
	defb 004h,006h,008h,009h,00ah	; 54d8
	defb 005h,007h,00ch,010h,00ah	; 54dd
	defb 0c0h,0c0h,00dh,011h,00ah	; 54e2
	defb 041h,041h,00eh,012h,00ah	; 54e7
	defb 041h,041h,00fh,013h,00ah	; 54ec
	defb 041h,041h,008h,009h,00ah	; 54f1
	defb 041h,003h,008h,009h,00ah	; 54f6
	defb 041h,0c0h,008h,009h,00ah	; 54fb
	defb 041h,041h,008h,009h,00ah	; 5500
	defb 041h,041h,008h,009h,00ah	; 5505
	defb 002h,041h,008h,009h,00ah	; 550a
	defb 0c0h,041h,008h,009h,00ah	; 550f
	defb 041h,041h,008h,009h,03fh	; 5514
	defb 041h,041h,014h,001h,01ah	; 5519
	defb 041h,041h,080h,032h,01ch	; 551e
	defb 041h,041h,02eh,029h,01dh	; 5523
	defb 002h,041h,028h,02ah,01ch	; 5528
	defb 0c0h,032h,029h,02bh,01dh	; 552d
	defb 041h,033h,02ah,02ch,01ch	; 5532
	defb 02eh,034h,02bh,02dh,01bh	; 5537
	defb 040h,035h,02ch,026h,019h	; 553c
	defb 041h,040h,02dh,027h,01bh	; 5541
	defb 041h,002h,035h,028h,01ch	; 5546
	defb 041h,0c0h,032h,029h,01dh	; 554b
	defb 041h,041h,033h,02ah,000h	; 5550
	defb 03bh,03ah,034h,02bh,01eh	; 5555
	defb 040h,040h,035h,02ch,01fh	; 555a
	defb 041h,041h,036h,02dh,020h	; 555f
	defb 003h,041h,037h,02eh,021h	; 5564
	defb 0c0h,03ch,038h,02fh,022h	; 5569
	defb 041h,03dh,039h,030h,023h	; 556e
	defb 041h,040h,040h,031h,024h	; 5573
	defb 041h,041h,041h,040h,040h	; 5578
	defb 041h,041h,041h,016h,017h	; 557d
	defb 041h,002h,041h,008h,009h	; 5582
	defb 041h,0c0h,041h,008h,009h	; 5587
	defb 004h,006h,041h,008h,009h	; 558c
	defb 005h,007h,041h,008h,009h	; 5591
	defb 0c0h,0c0h,041h,008h,009h	; 5596
	defb 041h,041h,026h,008h,009h	; 559b
	defb 041h,041h,027h,008h,009h	; 55a0
	defb 041h,041h,028h,00ch,010h	; 55a5
	defb 041h,032h,029h,00fh,013h	; 55aa
	defb 03ch,033h,02ah,008h,009h	; 55af
	defb 03dh,034h,02bh,008h,009h	; 55b4
	defb 040h,035h,02ch,008h,009h	; 55b9
	defb 041h,036h,02dh,008h,009h	; 55be
	defb 041h,037h,02eh,008h,009h	; 55c3
	defb 041h,038h,03ch,008h,009h	; 55c8
	defb 002h,040h,03dh,008h,009h	; 55cd
	defb 0c0h,041h,040h,008h,009h	; 55d2
	defb 041h,041h,041h,00ch,010h	; 55d7
	defb 041h,003h,041h,00dh,011h	; 55dc
	defb 041h,0c0h,041h,00dh,011h	; 55e1
	defb 041h,041h,041h,00dh,011h	; 55e6
	defb 041h,041h,041h,00eh,012h	; 55eb
	defb 041h,041h,041h,00fh,013h	; 55f0
	defb 041h,041h,041h,008h,009h	; 55f5
	defb 041h,041h,041h,008h,009h	; 55fa
	defb 041h,041h,041h,008h,009h	; 55ff
	defb 004h,006h,041h,008h,009h	; 5604
	defb 005h,007h,041h,008h,009h	; 5609
	defb 0c0h,0c0h,041h,008h,009h	; 560e
	defb 041h,041h,041h,008h,009h	; 5613
	defb 041h,041h,041h,008h,009h	; 5618
	defb 041h,041h,002h,008h,009h	; 561d
	defb 041h,041h,0c0h,008h,009h	; 5622
	defb 041h,041h,041h,00ch,010h	; 5627
	defb 041h,041h,041h,00fh,013h	; 562c
	defb 003h,041h,041h,008h,009h	; 5631
	defb 0c0h,041h,01ch,008h,009h	; 5636
	defb 041h,041h,018h,008h,009h	; 563b
	defb 002h,041h,018h,008h,009h	; 5640
	defb 0c0h,041h,019h,008h,009h	; 5645
	defb 041h,017h,00ah,008h,009h	; 564a
	defb 041h,017h,00ah,008h,009h	; 564f
	defb 016h,017h,00ah,008h,009h	; 5654
	defb 008h,009h,00ah,008h,009h	; 5659
	defb 008h,009h,00ah,008h,009h	; 565e
	defb 00ch,010h,00ah,008h,009h	; 5663
	defb 00dh,011h,00ah,00ch,010h	; 5668
	defb 00dh,011h,00ah,00eh,012h	; 566d
	defb 00eh,012h,00ah,00fh,013h	; 5672
	defb 00fh,013h,00ah,008h,009h	; 5677
	defb 008h,009h,00ah,008h,009h	; 567c
	defb 008h,009h,03fh,008h,009h	; 5681
	defb 008h,015h,01bh,008h,009h	; 5686
	defb 014h,001h,01ch,008h,009h	; 568b
	defb 080h,041h,01dh,008h,009h	; 5690
	defb 041h,041h,000h,008h,009h	; 5695
	defb 041h,041h,041h,008h,009h	; 569a
	defb 041h,041h,041h,008h,009h	; 569f
	defb 041h,041h,041h,008h,009h	; 56a4
	defb 002h,03ch,041h,00ch,010h	; 56a9
	defb 0c0h,03dh,039h,00fh,013h	; 56ae
	defb 041h,040h,03bh,008h,009h	; 56b3
	defb 041h,041h,040h,008h,009h	; 56b8
	defb 041h,041h,041h,008h,009h	; 56bd
	defb 041h,041h,026h,008h,009h	; 56c2
	defb 041h,003h,027h,008h,009h	; 56c7
	defb 041h,0c0h,028h,008h,009h	; 56cc
	defb 041h,032h,029h,008h,009h	; 56d1
	defb 03ch,033h,02ah,008h,009h	; 56d6
	defb 03dh,034h,02bh,008h,009h	; 56db
	defb 040h,035h,02ch,008h,009h	; 56e0
	defb 041h,036h,02dh,008h,009h	; 56e5
	defb 041h,037h,02eh,008h,009h	; 56ea
	defb 03ch,038h,02fh,008h,009h	; 56ef
	defb 03dh,034h,02bh,008h,009h	; 56f4
	defb 040h,031h,02ch,008h,009h	; 56f9
	defb 041h,032h,02dh,008h,009h	; 56fe
	defb 041h,033h,02eh,008h,009h	; 5703
	defb 02eh,034h,02bh,008h,009h	; 5708
	defb 040h,035h,02ch,008h,009h	; 570d
	defb 041h,036h,02dh,008h,009h	; 5712
	defb 041h,037h,02eh,008h,009h	; 5717
	defb 002h,040h,040h,008h,009h	; 571c
	defb 0c0h,041h,026h,008h,009h	; 5721
	defb 041h,041h,027h,008h,009h	; 5726
	defb 041h,041h,028h,008h,009h	; 572b
	defb 041h,041h,028h,008h,009h	; 5730
	defb 041h,041h,02eh,008h,009h	; 5735
	defb 041h,041h,040h,008h,009h	; 573a
	defb 041h,041h,041h,008h,009h	; 573f
	defb 041h,041h,041h,008h,009h	; 5744
	defb 003h,041h,041h,008h,009h	; 5749
	defb 0c0h,041h,041h,008h,009h	; 574e
	defb 041h,041h,041h,008h,009h	; 5753
	defb 041h,041h,041h,008h,009h	; 5758
	defb 041h,041h,041h,008h,009h	; 575d
	defb 041h,041h,041h,008h,009h	; 5762
	defb 041h,041h,002h,008h,009h	; 5767
	defb 003h,041h,0c0h,008h,010h	; 576c
	defb 0c0h,041h,041h,014h,011h	; 5771
	defb 041h,041h,041h,080h,011h	; 5776
	defb 041h,041h,041h,041h,011h	; 577b
	defb 041h,041h,041h,041h,011h	; 5780
	defb 002h,041h,004h,006h,011h	; 5785
	defb 0c0h,041h,005h,007h,011h	; 578a
	defb 041h,041h,0c0h,002h,011h	; 578f
	defb 041h,041h,041h,0c0h,011h	; 5794
	defb 041h,041h,002h,041h,011h	; 5799
	defb 041h,041h,0c0h,041h,011h	; 579e
	defb 041h,041h,003h,041h,011h	; 57a3
	defb 002h,041h,0c0h,041h,011h	; 57a8
	defb 0c0h,041h,041h,041h,011h	; 57ad
	defb 041h,041h,041h,041h,011h	; 57b2
	defb 041h,041h,041h,002h,011h	; 57b7
	defb 041h,041h,041h,0c0h,011h	; 57bc
	defb 041h,041h,041h,041h,011h	; 57c1
	defb 003h,041h,041h,041h,011h	; 57c6
	defb 0c0h,041h,041h,041h,011h	; 57cb
	defb 002h,041h,004h,006h,011h	; 57d0
	defb 0c0h,041h,005h,007h,011h	; 57d5
	defb 041h,041h,0c0h,0c0h,011h	; 57da
	defb 041h,041h,041h,041h,011h	; 57df
	defb 041h,003h,041h,016h,011h	; 57e4
	defb 041h,0c0h,041h,00ch,011h	; 57e9
	defb 041h,041h,041h,00dh,011h	; 57ee
	defb 041h,002h,041h,00eh,012h	; 57f3
	defb 041h,0c0h,041h,00fh,013h	; 57f8
	defb 041h,041h,026h,008h,009h	; 57fd
	defb 003h,041h,027h,008h,009h	; 5802
	defb 0c0h,041h,028h,008h,009h	; 5807
	defb 041h,032h,029h,008h,009h	; 580c
	defb 03ch,033h,02ah,008h,009h	; 5811
	defb 03dh,034h,02bh,008h,009h	; 5816
	defb 040h,035h,02ch,008h,009h	; 581b
	defb 041h,036h,02dh,008h,009h	; 5820
	defb 002h,037h,02eh,00ch,010h	; 5825
	defb 0c0h,038h,040h,00dh,011h	; 582a
	defb 041h,03ch,02eh,00eh,012h	; 582f
	defb 041h,03dh,039h,00fh,013h	; 5834
	defb 041h,040h,027h,008h,009h	; 5839
	defb 002h,041h,028h,008h,009h	; 583e
	defb 0c0h,041h,027h,008h,009h	; 5843
	defb 041h,041h,028h,008h,009h	; 5848
	defb 041h,032h,029h,008h,009h	; 584d
	defb 041h,033h,02ah,008h,009h	; 5852
	defb 02eh,034h,02bh,008h,009h	; 5857
	defb 040h,035h,02ch,008h,009h	; 585c
	defb 041h,036h,02dh,008h,009h	; 5861
	defb 041h,037h,02eh,008h,009h	; 5866
	defb 041h,040h,03bh,008h,015h	; 586b
	defb 041h,041h,040h,014h,001h	; 5870
	defb 041h,002h,041h,080h,01bh	; 5875
	defb 041h,0c0h,041h,041h,01ch	; 587a
	defb 041h,041h,041h,041h,018h	; 587f
	defb 041h,041h,041h,041h,01ah	; 5884
	defb 002h,041h,003h,041h,01bh	; 5889
	defb 0c0h,041h,0c0h,041h,01bh	; 588e
	defb 041h,041h,041h,041h,01ch	; 5893
	defb 041h,041h,041h,016h,01dh	; 5898
	defb 041h,041h,041h,008h,000h	; 589d
	defb 041h,002h,01ch,008h,017h	; 58a2
	defb 041h,0c0h,01dh,00ch,010h	; 58a7
	defb 041h,041h,01ch,00eh,012h	; 58ac
	defb 003h,041h,018h,00fh,013h	; 58b1
	defb 0c0h,041h,01bh,008h,009h	; 58b6
	defb 041h,01ch,00bh,008h,009h	; 58bb

; ----------------------------------------------------------------------
; DATOS letras: Las letras, de 8x8: del espacio (0x20) a la 0x5B
;   0x58c0..0x5aa0  (480 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 58c0  ........
	defb 018h,018h,018h,018h,000h,018h,018h,000h	; 58c8  ........
	defb 066h,066h,0cch,000h,000h,000h,000h,000h	; 58d0  ff......
	defb 060h,080h,086h,088h,084h,082h,06ch,000h	; 58d8  `.....l.
	defb 060h,080h,086h,048h,024h,022h,0cch,000h	; 58e0  `..H$"..
	defb 060h,080h,08ch,04ah,02ch,028h,0c8h,000h	; 58e8  `..J,(..
	defb 060h,080h,080h,0cah,08eh,08ah,06ah,000h	; 58f0  `.....j.
	defb 0c6h,0ceh,01ch,038h,070h,0e6h,0c6h,000h	; 58f8  ...8p...
	defb 000h,001h,003h,007h,00fh,003h,003h,000h	; 5900  ........
	defb 000h,080h,0c0h,0e0h,0f0h,0c0h,0c0h,000h	; 5908  ........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 5910  ........
	defb 000h,010h,010h,07ch,010h,010h,000h,000h	; 5918  ...|....
	defb 000h,000h,000h,000h,000h,018h,018h,030h	; 5920  .......0
	defb 000h,000h,000h,07eh,07eh,000h,000h,000h	; 5928  ...~~...
	defb 000h,000h,000h,000h,038h,038h,038h,000h	; 5930  ....888.
	defb 006h,00eh,01ch,038h,070h,0e0h,0c0h,000h	; 5938  ...8p...
	defb 07ch,0e2h,0e6h,0eah,0f2h,0e2h,07ch,000h	; 5940  |.....|.
	defb 038h,078h,038h,038h,038h,038h,0feh,000h	; 5948  8x8888..
	defb 07ch,08eh,00eh,07ch,0e0h,0e2h,0feh,000h	; 5950  |..|....
	defb 07ch,08eh,00eh,01ch,00eh,08eh,07ch,000h	; 5958  |.....|.
	defb 01ch,03ch,05ch,09ch,0feh,01ch,01ch,000h	; 5960  .<\.....
	defb 0feh,0e0h,0fch,00eh,00eh,08eh,07ch,000h	; 5968  ......|.
	defb 07ch,0e2h,0e0h,0fch,0e2h,0e2h,07ch,000h	; 5970  |.....|.
	defb 0fch,00eh,00eh,00eh,00eh,00eh,00eh,000h	; 5978  ........
	defb 07ch,0e2h,0e2h,07ch,0e2h,0e2h,07ch,000h	; 5980  |..|..|.
	defb 07ch,08eh,08eh,07eh,00eh,08eh,07ch,000h	; 5988  |..~..|.
	defb 000h,018h,018h,000h,018h,018h,000h,000h	; 5990  ........
	defb 000h,000h,018h,018h,000h,018h,018h,030h	; 5998  .......0
	defb 010h,030h,07eh,0feh,07eh,030h,010h,000h	; 59a0  .0~.~0..
	defb 000h,010h,038h,07ch,038h,038h,000h,000h	; 59a8  ..8|88..
	defb 010h,018h,07ch,07eh,07ch,018h,010h,000h	; 59b0  ..|~|...
	defb 07ch,0ceh,00eh,01ch,000h,038h,038h,000h	; 59b8  |....88.
	defb 07ch,082h,0bah,0a2h,0bah,082h,07ch,000h	; 59c0  |.....|.
	defb 07ch,0e6h,0e6h,0e6h,0e6h,0feh,0e6h,000h	; 59c8  |.......
	defb 0fch,0e6h,0fch,0e6h,0e6h,0e6h,0fch,000h	; 59d0  ........
	defb 07ch,0e6h,0e0h,0e0h,0e0h,0e6h,07ch,000h	; 59d8  |.....|.
	defb 0f8h,0ech,0e6h,0e6h,0e6h,0e6h,0fch,000h	; 59e0  ........
	defb 0feh,0e2h,0ech,0fch,0ech,0e2h,0feh,000h	; 59e8  ........
	defb 0feh,0e2h,0e0h,0ech,0fch,0ech,0e0h,000h	; 59f0  ........
	defb 07ch,0e6h,0e0h,0e0h,0eeh,0e6h,07ch,000h	; 59f8  |.....|.
	defb 0e6h,0e6h,0e6h,0e6h,0feh,0e6h,0e6h,000h	; 5a00  ........
	defb 038h,038h,000h,078h,038h,038h,07ch,000h	; 5a08  88.x88|.
	defb 006h,006h,000h,006h,006h,0e6h,07ch,000h	; 5a10  ......|.
	defb 0e6h,0ech,0f8h,0f0h,0f8h,0ech,0e6h,000h	; 5a18  ........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e2h,0feh,000h	; 5a20  ........
	defb 0c6h,0eeh,0f6h,0e6h,0e6h,0e6h,0e6h,000h	; 5a28  ........
	defb 0e6h,0f6h,0eeh,0e6h,0e6h,0e6h,0e6h,000h	; 5a30  ........
	defb 07ch,0e6h,0e6h,0e6h,0e6h,0e6h,07ch,000h	; 5a38  |.....|.
	defb 0fch,0e6h,0e6h,0e6h,0e6h,0fch,0e0h,000h	; 5a40  ........
	defb 07ch,0e6h,0e6h,0e6h,0fah,0ech,076h,000h	; 5a48  |.....v.
	defb 0fch,0e6h,0e6h,0e6h,0e6h,0fch,0e6h,000h	; 5a50  ........
	defb 07eh,0e2h,0e0h,07ch,006h,086h,0fch,000h	; 5a58  ~..|....
	defb 0feh,038h,038h,038h,038h,038h,038h,000h	; 5a60  .888888.
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,0e6h,07ch,000h	; 5a68  ......|.
	defb 0e6h,0e6h,0e6h,0e6h,0e6h,064h,038h,000h	; 5a70  .....d8.
	defb 0e6h,0e6h,0e6h,0e6h,0f6h,0eeh,0c6h,000h	; 5a78  ........
	defb 0e2h,0e2h,07ch,0e6h,0e6h,0e6h,0e6h,000h	; 5a80  ..|.....
	defb 0e6h,07ch,038h,038h,038h,038h,038h,000h	; 5a88  .|88888.
	defb 0feh,08eh,01ch,038h,070h,0e2h,0feh,000h	; 5a90  ...8p...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 5a98  ........

; ----------------------------------------------------------------------
; DATOS relleno_letras: Un cero
;   0x5aa0..0x5aa1  (1 bytes)
DATA_relleno_letras:
	defb 000h	; 5aa0

; ----------------------------------------------------------------------
; DATOS tambor: El tambor de cifras: diez de 16 lineas y otra vez el principio
;   del 0, para que al girar no se acabe
;   0x5aa1..0x5b50  (175 bytes)
DATA_tambor:
	defb 03ch,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,03ch,000h,000h	; 5aa1  <ffffffffffff<..
	defb 018h,038h,038h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,07eh,000h,000h	; 5ab1  .88..........~..
	defb 03ch,066h,006h,006h,006h,006h,03ch,060h,060h,060h,060h,060h,060h,07eh,000h,000h	; 5ac1  <f....<``````~..
	defb 03ch,066h,006h,006h,006h,006h,01ch,006h,006h,006h,006h,006h,066h,03ch,000h,000h	; 5ad1  <f..........f<..
	defb 066h,066h,066h,066h,066h,066h,03fh,006h,006h,006h,006h,006h,006h,006h,000h,000h	; 5ae1  ffffff?.........
	defb 07eh,060h,060h,060h,060h,060h,03ch,006h,006h,006h,006h,006h,066h,03ch,000h,000h	; 5af1  ~`````<.....f<..
	defb 03ch,066h,060h,060h,060h,060h,07ch,066h,066h,066h,066h,066h,066h,03ch,000h,000h	; 5b01  <f````|ffffff<..
	defb 07ch,006h,006h,006h,006h,006h,00eh,006h,006h,006h,006h,006h,006h,006h,000h,000h	; 5b11  |...............
	defb 03ch,066h,066h,066h,066h,066h,03ch,066h,066h,066h,066h,066h,066h,03ch,000h,000h	; 5b21  <fffff<ffffff<..
	defb 03ch,066h,066h,066h,066h,066h,03eh,006h,006h,006h,006h,006h,066h,03ch,000h,000h	; 5b31  <fffff>.....f<..
	defb 03ch,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,066h,03ch,000h	; 5b41  <ffffffffffff<.

; ----------------------------------------------------------------------
; DATOS dibujo_zeus: El rotulo ZEUS de los lados del menu: alto en lineas,
;   ancho en casillas, dibujo por lineas y atributos del Spectrum. 64x32
;   0x5b50..0x5c72  (290 bytes)
DATA_dibujo_zeus:
	defb 020h,008h	; 5b50
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 5b52  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5b5a  ........
	defb 001h,000h,000h,001h,000h,002h,000h,010h	; 5b62  ........
	defb 000h,09fh,0ffh,0f2h,01ch,004h,0ffh,0a0h	; 5b6a  ........
	defb 0ffh,09fh,0ffh,0e7h,0e3h,0f9h,0ffh,03fh	; 5b72  .......?
	defb 000h,0dfh,0ffh,0c0h,009h,013h,0feh,060h	; 5b7a  .......`
	defb 000h,048h,001h,087h,0c5h,027h,08eh,040h	; 5b82  .H...'.@
	defb 000h,063h,0f3h,02fh,0e5h,04fh,004h,0c0h	; 5b8a  .c./.O..
	defb 0ffh,0ffh,0e6h,04ch,02dh,0ceh,071h,0ffh	; 5b92  ...L-.q.
	defb 000h,004h,00ch,018h,06dh,04eh,0fbh,000h	; 5b9a  ....mN..
	defb 000h,009h,0ffh,031h,0cdh,026h,04fh,000h	; 5ba2  ...1.&O.
	defb 000h,013h,0feh,06fh,09ah,053h,026h,000h	; 5baa  ...o.S&.
	defb 000h,027h,0fch,0feh,01ah,059h,090h,000h	; 5bb2  .'...Y..
	defb 0ffh,0e8h,0c1h,0c0h,037h,0d8h,0cfh,0ffh	; 5bba  ....7...
	defb 000h,021h,093h,010h,074h,0bah,064h,000h	; 5bc2  .!..t.d.
	defb 000h,013h,026h,022h,067h,0b3h,032h,000h	; 5bca  ..&"g.2.
	defb 000h,026h,077h,00ch,070h,076h,099h,000h	; 5bd2  .&w.pv..
	defb 000h,04ch,003h,0f9h,03fh,0e6h,04dh,000h	; 5bda  .L..?.M.
	defb 0ffh,09fh,0e1h,0e3h,08fh,0cfh,0ech,0ffh	; 5be2  ........
	defb 001h,03fh,0f8h,00fh,080h,01ch,026h,080h	; 5bea  .?....&.
	defb 002h,07fh,0feh,079h,024h,0f8h,026h,080h	; 5bf2  ...y$.&.
	defb 004h,0fch,01fh,032h,042h,070h,06eh,080h	; 5bfa  ...2Bpn.
	defb 009h,0f1h,0c7h,09ah,0c3h,040h,0cch,080h	; 5c02  .....@..
	defb 0f0h,007h,0f1h,0c6h,0e7h,07fh,01dh,0ffh	; 5c0a  ........
	defb 01fh,0ffh,0fch,0f0h,04eh,038h,079h,080h	; 5c12  ....N8y.
	defb 01fh,0fch,00eh,07ch,03dh,083h,0f3h,000h	; 5c1a  ...|=...
	defb 000h,000h,007h,01fh,0fbh,0ffh,0e7h,000h	; 5c22  ........
	defb 0ffh,0ffh,0ffh,0c7h,0e0h,07fh,08fh,0ffh	; 5c2a  ........
	defb 000h,000h,000h,0f0h,00fh,000h,03ch,000h	; 5c32  ......<.
	defb 000h,000h,000h,03fh,0ffh,0ffh,0f8h,000h	; 5c3a  ...?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5c42  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 5c4a  ........
	defb 039h,039h,039h,039h,039h,039h,039h,039h	; 5c52  99999999
	defb 079h,079h,079h,079h,079h,079h,079h,079h	; 5c5a  yyyyyyyy
	defb 079h,079h,079h,079h,079h,079h,079h,079h	; 5c62  yyyyyyyy
	defb 039h,039h,039h,039h,039h,039h,039h,039h	; 5c6a  99999999

; ----------------------------------------------------------------------
; DATOS dibujo_tablero: El tablero de abajo: alto en lineas, ancho en
;   casillas, dibujo por lineas y atributos del Spectrum. 144x24
;   0x5c72..0x5e5a  (488 bytes)
DATA_dibujo_tablero:
	defb 018h,012h	; 5c72
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5c74  ..................
	defb 003h,0ffh,0ffh,000h,000h,000h,09fh,0bfh,03fh,0ffh,0ffh,0ffh,0ffh,0fch,000h,03fh,0ffh,0fch	; 5c86  ........?......?..
	defb 001h,000h,007h,000h,000h,000h,0efh,0deh,0aah,0aah,08ah,0aah,0aah,0a2h,0aah,040h,0c7h,0a2h	; 5c98  ...............@..
	defb 000h,080h,02bh,000h,000h,000h,0f7h,0cdh,0ffh,0ffh,0afh,0ffh,0ffh,0eah,000h,082h,043h,0f1h	; 5caa  ..+.............C.
	defb 000h,040h,067h,000h,000h,000h,0fbh,0b7h,0ffh,0ffh,0dfh,0ffh,0ffh,0f2h,0aah,084h,027h,0e9h	; 5cbc  .@g.............'.
	defb 000h,020h,09fh,000h,000h,000h,078h,000h,000h,000h,000h,000h,000h,01fh,0feh,088h,03fh,0d2h	; 5cce  . ....x.........?.
	defb 000h,010h,01fh,000h,000h,000h,094h,000h,000h,000h,000h,000h,000h,01ah,0aah,090h,07fh,044h	; 5ce0  .................D
	defb 000h,008h,01fh,000h,000h,000h,0edh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0deh,0aah,098h,0feh,088h	; 5cf2  ..................
	defb 000h,004h,02fh,000h,000h,000h,0f1h,000h,000h,000h,000h,000h,000h,0dah,000h,09fh,0fdh,010h	; 5d04  ../...............
	defb 000h,002h,00bh,000h,000h,000h,0edh,008h,000h,000h,000h,000h,010h,0deh,07ch,0bfh,0feh,020h	; 5d16  ..............|.. 
	defb 000h,001h,003h,000h,000h,000h,0ddh,018h,000h,000h,000h,000h,018h,05ah,0feh,0bfh,0f8h,040h	; 5d28  .............Z...@
	defb 000h,000h,087h,000h,000h,000h,09ch,03eh,07eh,07eh,07eh,07eh,07ch,0deh,0feh,0bfh,0f4h,080h	; 5d3a  .......>~~~~|.....
	defb 000h,000h,04bh,000h,000h,000h,06dh,07eh,07eh,07eh,07eh,07eh,07eh,09ah,0feh,0bfh,0e9h,000h	; 5d4c  ..K...m~~~~~~.....
	defb 000h,000h,021h,000h,000h,000h,0f5h,03eh,054h,054h,054h,054h,07ch,05eh,0feh,0ffh,052h,000h	; 5d5e  ..!....>TTTT|^..R.
	defb 000h,000h,013h,000h,000h,000h,0f8h,018h,000h,000h,000h,000h,018h,01ah,0feh,0feh,0a4h,000h	; 5d70  ..................
	defb 000h,000h,009h,000h,000h,000h,0f5h,008h,000h,000h,000h,000h,010h,05eh,07ch,0f5h,048h,000h	; 5d82  .............^|.H.
	defb 000h,000h,004h,0ffh,0ffh,0ffh,0f4h,000h,000h,000h,000h,000h,000h,01bh,001h,0aah,090h,000h	; 5d94  ..................
	defb 000h,000h,002h,055h,055h,055h,06fh,0aah,0aah,0aah,0aah,0abh,0ffh,0fbh,0ffh,041h,020h,000h	; 5da6  ...UUUo........A .
	defb 000h,000h,001h,000h,000h,000h,075h,000h,000h,000h,000h,002h,0feh,0a2h,08ah,080h,020h,000h	; 5db8  ......u......... .
	defb 000h,000h,000h,0d5h,055h,055h,070h,000h,000h,000h,000h,000h,057h,0fdh,001h,006h,040h,000h	; 5dca  ....UUp.....W...@.
	defb 000h,000h,000h,07fh,0ffh,0ffh,0e4h,000h,000h,000h,000h,000h,003h,0feh,038h,019h,040h,000h	; 5ddc  ..............8.@.
	defb 000h,000h,000h,03fh,0ffh,0ffh,0dch,000h,000h,000h,000h,000h,001h,07ch,0c6h,020h,080h,000h	; 5dee  ...?.........|. ..
	defb 000h,000h,000h,01fh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,0c1h,001h,040h,000h,000h	; 5e00  ...............@..
	defb 000h,000h,000h,00fh,0ffh,0ffh,0dch,000h,000h,000h,000h,000h,000h,03eh,000h,080h,000h,000h	; 5e12  .............>....
	defb 041h,041h,041h,047h,047h,047h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 5e24  AAAGGGAAAAAAAAAAAA
	defb 047h,041h,041h,007h,007h,007h,041h,041h,045h,045h,045h,045h,041h,041h,040h,041h,041h,041h	; 5e36  GAA...AAEEEEAA@AAA
	defb 047h,047h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,007h	; 5e48  GGAAAAAAAAAAAAAAA.

; ----------------------------------------------------------------------
; DATOS dibujo_zorax: Zorax: alto en lineas, ancho en casillas, dibujo por
;   lineas y atributos del Spectrum. 40x40
;   0x5e5a..0x5f3d  (227 bytes)
DATA_dibujo_zorax:
	defb 028h,005h	; 5e5a
	defb 000h,000h,010h,008h,000h	; 5e5c
	defb 000h,000h,0dfh,081h,000h	; 5e61
	defb 000h,007h,010h,070h,080h	; 5e66
	defb 000h,00eh,037h,008h,080h	; 5e6b
	defb 000h,034h,057h,0e7h,000h	; 5e70
	defb 000h,04ah,032h,0fah,010h	; 5e75
	defb 000h,096h,059h,0f4h,0b0h	; 5e7a
	defb 001h,04ah,0ffh,018h,040h	; 5e7f
	defb 002h,0b4h,06eh,059h,0a0h	; 5e84
	defb 004h,06ch,03eh,0abh,018h	; 5e89
	defb 005h,074h,07bh,0edh,090h	; 5e8e
	defb 008h,0eah,03bh,05fh,0e9h	; 5e93
	defb 011h,076h,075h,0bfh,0feh	; 5e98
	defb 013h,0dbh,023h,09fh,0e4h	; 5e9d
	defb 015h,0b5h,00bh,0afh,054h	; 5ea2
	defb 023h,059h,007h,09fh,0a2h	; 5ea7
	defb 027h,02ah,0e0h,0cdh,00eh	; 5eac
	defb 02eh,09dh,058h,0dch,036h	; 5eb1
	defb 025h,0ffh,0ach,02dh,02ah	; 5eb6
	defb 02fh,0f7h,0d2h,048h,052h	; 5ebb
	defb 025h,0f3h,0aah,06eh,06ah	; 5ec0
	defb 032h,0fdh,0d5h,034h,0d2h	; 5ec5
	defb 024h,057h,083h,03ch,072h	; 5eca
	defb 020h,020h,01dh,018h,0e2h	; 5ecf
	defb 015h,006h,00ah,080h,0d4h	; 5ed4
	defb 086h,0ebh,01ch,0c2h,0e4h	; 5ed9
	defb 037h,0d7h,05eh,065h,0c4h	; 5ede
	defb 00bh,0e7h,07fh,0afh,0a8h	; 5ee3
	defb 007h,0fch,07ah,0f7h,0d0h	; 5ee8
	defb 00fh,0eeh,0f9h,06fh,090h	; 5eed
	defb 013h,076h,0cch,07dh,020h	; 5ef2
	defb 005h,0aeh,086h,0f8h,040h	; 5ef7
	defb 000h,096h,026h,0f4h,080h	; 5efc
	defb 060h,05eh,057h,0c9h,000h	; 5f01
	defb 044h,03fh,012h,0a6h,000h	; 5f06
	defb 004h,077h,025h,008h,000h	; 5f0b
	defb 002h,0e7h,00ah,070h,000h	; 5f10
	defb 001h,082h,05fh,080h,000h	; 5f15
	defb 000h,002h,000h,000h,000h	; 5f1a
	defb 000h,001h,000h,000h,000h	; 5f1f
	defb 044h,004h,045h,045h,045h	; 5f24
	defb 004h,004h,045h,045h,045h	; 5f29
	defb 004h,004h,004h,045h,004h	; 5f2e
	defb 045h,045h,004h,004h,004h	; 5f33
	defb 045h,045h,004h,004h,044h	; 5f38

; ----------------------------------------------------------------------
; DATOS dibujo_alfard: Alfard: alto en lineas, ancho en casillas, dibujo por
;   lineas y atributos del Spectrum. 32x32
;   0x5f3d..0x5fcf  (146 bytes)
DATA_dibujo_alfard:
	defb 020h,004h	; 5f3d
	defb 000h,020h,000h,000h	; 5f3f
	defb 000h,020h,000h,000h	; 5f43
	defb 000h,000h,000h,000h	; 5f47
	defb 000h,020h,0c0h,000h	; 5f4b
	defb 000h,020h,070h,000h	; 5f4f
	defb 001h,060h,05ch,000h	; 5f53
	defb 003h,002h,062h,000h	; 5f57
	defb 005h,062h,055h,000h	; 5f5b
	defb 00bh,060h,06ah,080h	; 5f5f
	defb 012h,007h,055h,040h	; 5f63
	defb 014h,0d0h,061h,0c8h	; 5f67
	defb 02ah,0d2h,0d7h,088h	; 5f6b
	defb 024h,000h,0adh,028h	; 5f6f
	defb 04ah,06eh,0c9h,008h	; 5f73
	defb 055h,028h,0ach,074h	; 5f77
	defb 043h,00ch,0d8h,028h	; 5f7b
	defb 045h,0e1h,098h,028h	; 5f7f
	defb 042h,0bdh,02fh,0fdh	; 5f83
	defb 048h,057h,01ah,000h	; 5f87
	defb 041h,02ah,0bdh,050h	; 5f8b
	defb 023h,095h,02fh,0a0h	; 5f8f
	defb 021h,0a6h,09fh,0e0h	; 5f93
	defb 010h,0d1h,05fh,040h	; 5f97
	defb 010h,08ah,0dbh,0c0h	; 5f9b
	defb 008h,015h,04eh,080h	; 5f9f
	defb 004h,03ah,0a1h,000h	; 5fa3
	defb 002h,018h,052h,000h	; 5fa7
	defb 001h,082h,0ach,000h	; 5fab
	defb 000h,060h,070h,000h	; 5faf
	defb 000h,01fh,0c0h,000h	; 5fb3
	defb 000h,000h,000h,000h	; 5fb7
	defb 000h,000h,000h,000h	; 5fbb
	defb 001h,005h,041h,044h	; 5fbf
	defb 001h,005h,041h,001h	; 5fc3
	defb 001h,001h,041h,041h	; 5fc7
	defb 001h,001h,001h,001h	; 5fcb

; ----------------------------------------------------------------------
; DATOS dibujo_grisum_1: Grisum, la parte de arriba: alto en lineas, ancho en
;   casillas, dibujo por lineas y atributos del Spectrum. 24x16
;   0x5fcf..0x6007  (56 bytes)
DATA_dibujo_grisum_1:
	defb 010h,003h	; 5fcf
	defb 000h,000h,008h	; 5fd1
	defb 000h,000h,010h	; 5fd4
	defb 000h,000h,010h	; 5fd7
	defb 000h,000h,020h	; 5fda
	defb 000h,000h,020h	; 5fdd
	defb 000h,000h,060h	; 5fe0
	defb 000h,000h,040h	; 5fe3
	defb 000h,000h,0c0h	; 5fe6
	defb 002h,000h,080h	; 5fe9
	defb 002h,001h,080h	; 5fec
	defb 002h,001h,000h	; 5fef
	defb 004h,003h,000h	; 5ff2
	defb 004h,003h,000h	; 5ff5
	defb 004h,006h,000h	; 5ff8
	defb 00ch,006h,000h	; 5ffb
	defb 00ch,00ch,004h	; 5ffe
	defb 044h,044h,007h	; 6001
	defb 007h,007h,007h	; 6004

; ----------------------------------------------------------------------
; DATOS dibujo_grisum_2: Grisum, el resto: alto en lineas, ancho en casillas,
;   dibujo por lineas y atributos del Spectrum. 48x48
;   0x6007..0x614d  (326 bytes)
DATA_dibujo_grisum_2:
	defb 030h,006h	; 6007
	defb 000h,000h,000h,008h,00ch,008h	; 6009
	defb 000h,000h,000h,018h,019h,018h	; 600f
	defb 008h,000h,000h,019h,01ah,030h	; 6015
	defb 004h,000h,020h,039h,032h,060h	; 601b
	defb 006h,020h,020h,012h,036h,040h	; 6021
	defb 002h,010h,02eh,0bah,06ch,0c0h	; 6027
	defb 003h,010h,0edh,01eh,0b9h,080h	; 602d
	defb 001h,09bh,0fbh,0b7h,07bh,080h	; 6033
	defb 000h,0cdh,0deh,0f6h,0d7h,000h	; 6039
	defb 004h,0efh,063h,067h,03fh,000h	; 603f
	defb 002h,059h,0f6h,089h,04eh,000h	; 6045
	defb 003h,078h,068h,06eh,09eh,001h	; 604b
	defb 001h,0d2h,0fdh,0eeh,0aah,006h	; 6051
	defb 003h,0fdh,07bh,0f1h,053h,03ch	; 6057
	defb 00eh,00fh,0feh,0d6h,0ffh,0f0h	; 605d
	defb 010h,000h,00fh,06bh,0c3h,0e0h	; 6063
	defb 004h,067h,000h,0adh,030h,0c0h	; 6069
	defb 005h,06ah,0ech,0fdh,074h,0c0h	; 606f
	defb 008h,09ch,0eeh,09bh,02ah,060h	; 6075
	defb 009h,07bh,072h,09eh,0d4h,060h	; 607b
	defb 008h,027h,014h,0aeh,0d8h,060h	; 6081
	defb 012h,0d4h,0eeh,09eh,022h,070h	; 6087
	defb 014h,0dbh,076h,0beh,0dch,0d0h	; 608d
	defb 012h,03bh,04ch,09fh,038h,0b0h	; 6093
	defb 015h,09dh,031h,0bdh,081h,0d0h	; 6099
	defb 013h,06ah,0bbh,03ch,0ffh,0b0h	; 609f
	defb 012h,0f6h,0d2h,07eh,034h,0d0h	; 60a5
	defb 014h,0ceh,0c7h,0feh,08ah,0d0h	; 60ab
	defb 013h,050h,08dh,0feh,0d6h,010h	; 60b1
	defb 015h,03bh,01bh,0ffh,0dbh,090h	; 60b7
	defb 008h,0b7h,033h,0ffh,065h,020h	; 60bd
	defb 00ah,0d6h,065h,0ffh,09eh,0a0h	; 60c3
	defb 008h,008h,0cbh,0fdh,0feh,020h	; 60c9
	defb 004h,0ddh,08fh,0ffh,0adh,0c0h	; 60cf
	defb 004h,043h,01fh,0feh,065h,0c0h	; 60d5
	defb 002h,00eh,03fh,0ffh,0dah,070h	; 60db
	defb 001h,03ch,05fh,057h,046h,098h	; 60e1
	defb 000h,06ah,0bbh,0fah,097h,000h	; 60e7
	defb 000h,0feh,07eh,00fh,043h,000h	; 60ed
	defb 000h,099h,0f0h,001h,0a5h,080h	; 60f3
	defb 005h,0cdh,001h,068h,0c8h,0e0h	; 60f9
	defb 013h,0deh,02bh,036h,050h,030h	; 60ff
	defb 006h,03ch,094h,051h,060h,008h	; 6105
	defb 00ch,030h,000h,0a2h,080h,000h	; 610b
	defb 018h,060h,0e0h,00ch,000h,000h	; 6111
	defb 020h,080h,01fh,0f0h,000h,000h	; 6117
	defb 040h,000h,000h,000h,000h,000h	; 611d
	defb 000h,000h,000h,000h,000h,000h	; 6123
	defb 007h,047h,047h,007h,007h,007h	; 6129
	defb 047h,047h,047h,047h,007h,007h	; 612f
	defb 006h,046h,046h,047h,006h,007h	; 6135
	defb 006h,046h,047h,047h,007h,007h	; 613b
	defb 006h,047h,047h,047h,007h,007h	; 6141
	defb 007h,047h,006h,006h,007h,007h	; 6147

; ----------------------------------------------------------------------
; DATOS dibujo_escudo: Aviso de invulnerabilidad en la pantallita: alto en
;   lineas, ancho en casillas, dibujo por lineas y atributos del Spectrum.
;   24x24
;   0x614d..0x61a0  (83 bytes)
DATA_dibujo_escudo:
	defb 018h,003h	; 614d
	defb 00ah,060h,000h	; 614f
	defb 014h,0b3h,000h	; 6152
	defb 011h,0d7h,098h	; 6155
	defb 02fh,0d7h,0bch	; 6158
	defb 03fh,0b7h,0bch	; 615b
	defb 06fh,077h,03ch	; 615e
	defb 078h,0f7h,0bch	; 6161
	defb 07eh,0d7h,03eh	; 6164
	defb 07ch,0a2h,0bch	; 6167
	defb 07ah,055h,02ah	; 616a
	defb 07ch,002h,010h	; 616d
	defb 071h,048h,00ah	; 6170
	defb 07eh,094h,044h	; 6173
	defb 06fh,0c8h,0eah	; 6176
	defb 03fh,0f1h,074h	; 6179
	defb 03fh,0fbh,0f8h	; 617c
	defb 01fh,0fdh,0f4h	; 617f
	defb 017h,0fdh,0f8h	; 6182
	defb 00ah,0ffh,0f4h	; 6185
	defb 005h,07fh,0e8h	; 6188
	defb 002h,0ffh,0f0h	; 618b
	defb 001h,07bh,0a8h	; 618e
	defb 000h,0ddh,040h	; 6191
	defb 001h,07fh,0a0h	; 6194
	defb 047h,047h,047h	; 6197
	defb 047h,007h,007h	; 619a
	defb 047h,047h,007h	; 619d

; ----------------------------------------------------------------------
; DATOS dibujo_metralla: Aviso de disparo continuo en la pantallita: alto en
;   lineas, ancho en casillas, dibujo por lineas y atributos del Spectrum.
;   24x24
;   0x61a0..0x61f3  (83 bytes)
DATA_dibujo_metralla:
	defb 018h,003h	; 61a0
	defb 060h,000h,070h	; 61a2
	defb 030h,001h,088h	; 61a5
	defb 039h,0c2h,040h	; 61a8
	defb 026h,034h,000h	; 61ab
	defb 010h,00ch,000h	; 61ae
	defb 01ch,003h,000h	; 61b1
	defb 006h,001h,000h	; 61b4
	defb 001h,002h,000h	; 61b7
	defb 001h,0c2h,000h	; 61ba
	defb 002h,077h,020h	; 61bd
	defb 004h,015h,0c0h	; 61c0
	defb 006h,00dh,000h	; 61c3
	defb 00ah,008h,080h	; 61c6
	defb 001h,008h,060h	; 61c9
	defb 000h,08ch,010h	; 61cc
	defb 000h,00ah,000h	; 61cf
	defb 000h,01ah,000h	; 61d2
	defb 000h,011h,000h	; 61d5
	defb 000h,030h,080h	; 61d8
	defb 000h,040h,080h	; 61db
	defb 000h,080h,040h	; 61de
	defb 000h,000h,060h	; 61e1
	defb 000h,000h,090h	; 61e4
	defb 000h,000h,018h	; 61e7
	defb 047h,047h,007h	; 61ea
	defb 007h,047h,047h	; 61ed
	defb 046h,047h,007h	; 61f0

; ----------------------------------------------------------------------
; DATOS dibujo_maquina: La maquina de la cabina: alto en lineas, ancho en
;   casillas, dibujo por lineas y atributos del Spectrum. 64x56
;   0x61f3..0x63ed  (506 bytes)
DATA_dibujo_maquina:
	defb 038h,008h	; 61f3
	defb 000h,000h,006h,000h,000h,060h,000h,000h	; 61f5  .....`..
	defb 005h,055h,050h,03ch,03ch,00ah,0aah,0a0h	; 61fd  .UP<<...
	defb 01fh,0ffh,0e6h,066h,066h,067h,0ffh,0f8h	; 6205  ...ffg..
	defb 03fh,0ffh,0f6h,066h,066h,06fh,0ffh,0fch	; 620d  ?..ffo..
	defb 03ch,000h,030h,066h,066h,00ch,000h,03ch	; 6215  <.0ff..<
	defb 079h,055h,056h,066h,066h,06ah,0aah,09eh	; 621d  yUVffj..
	defb 07ah,000h,016h,066h,066h,068h,000h,05eh	; 6225  z..ffh.^
	defb 070h,000h,056h,066h,066h,06ah,000h,01eh	; 622d  p.Vffj..
	defb 07ah,02ah,016h,066h,066h,068h,02ah,04eh	; 6235  z*.ffh*N
	defb 070h,055h,056h,066h,066h,06ah,055h,01eh	; 623d  pUVffjU.
	defb 07ah,02ah,010h,066h,066h,008h,02ah,04eh	; 6245  z*.ff.*N
	defb 070h,055h,056h,066h,066h,06ah,055h,016h	; 624d  pUVffjU.
	defb 06ah,02ah,016h,066h,066h,068h,02ah,04ah	; 6255  j*.ffh*J
	defb 050h,055h,070h,066h,066h,00eh,055h,016h	; 625d  PUpff.U.
	defb 06ah,02ah,006h,03ch,03ch,060h,02ah,042h	; 6265  j*.<<`*B
	defb 000h,055h,000h,000h,000h,000h,055h,000h	; 626d  .U....U.
	defb 0e8h,000h,000h,000h,000h,000h,000h,0f4h	; 6275  ........
	defb 0d4h,000h,000h,000h,000h,000h,000h,0e8h	; 627d  ........
	defb 0d0h,07fh,0feh,07fh,0feh,07fh,0feh,0f4h	; 6285  ........
	defb 0e8h,07fh,0feh,07fh,0feh,07fh,0feh,0f4h	; 628d  ........
	defb 0d0h,07fh,0feh,07fh,0feh,07fh,0feh,0f8h	; 6295  ........
	defb 0f4h,07fh,0feh,07fh,0feh,07fh,0feh,0f0h	; 629d  ........
	defb 0e8h,000h,000h,000h,000h,000h,000h,0d4h	; 62a5  ........
	defb 0e8h,000h,000h,000h,000h,000h,000h,0e8h	; 62ad  ........
	defb 0f0h,05bh,0bdh,0f7h,0efh,0bdh,0dah,0f8h	; 62b5  .[......
	defb 0f0h,05bh,0bdh,0f7h,0efh,0bdh,0dah,0e8h	; 62bd  .[......
	defb 0e0h,000h,000h,000h,000h,000h,000h,0f4h	; 62c5  ........
	defb 0e8h,000h,000h,000h,000h,000h,000h,0f0h	; 62cd  ........
	defb 0d0h,00ah,0aah,0aah,0aah,0aah,0a8h,0e8h	; 62d5  ........
	defb 0f0h,000h,000h,000h,000h,000h,002h,0e8h	; 62dd  ........
	defb 0e8h,022h,0aah,0aah,0aah,0aah,0a0h,0d0h	; 62e5  ."......
	defb 0c0h,001h,055h,055h,055h,055h,040h,0e8h	; 62ed  ..UUUU@.
	defb 0d0h,00ah,0aah,0aah,0aah,0aah,0a8h,017h	; 62f5  ........
	defb 0e8h,001h,055h,055h,055h,055h,050h,02fh	; 62fd  ..UUUUP/
	defb 0e8h,02ah,0aah,0aah,0aah,0aah,0aah,027h	; 6305  .*.....'
	defb 0d4h,005h,055h,055h,055h,055h,050h,01fh	; 630d  ..UUUUP.
	defb 0d0h,02ah,0aah,0aah,0aah,0aah,0aah,02fh	; 6315  .*...../
	defb 0e8h,005h,055h,055h,055h,055h,050h,05fh	; 631d  ..UUUUP_
	defb 0f0h,02ah,0aah,0aah,0aah,0aah,0aah,017h	; 6325  .*......
	defb 0e8h,005h,055h,000h,000h,055h,050h,02eh	; 632d  ..U..UP.
	defb 0fch,000h,000h,07fh,0ffh,000h,000h,000h	; 6335  ........
	defb 0f1h,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0fch	; 633d  ........
	defb 067h,0ffh,0ffh,07fh,0ffh,07fh,0ffh,0feh	; 6345  g.......
	defb 00fh,0fdh,0cch,07dh,0f7h,0ffh,07fh,07eh	; 634d  ...}...~
	defb 01fh,0f5h,032h,04ah,069h,04ch,0b4h,0beh	; 6355  ..2JiL..
	defb 03fh,0aah,049h,011h,084h,012h,049h,07eh	; 635d  ?.I...I~
	defb 03dh,050h,010h,048h,021h,024h,010h,02eh	; 6365  =P.H!$..
	defb 07ah,080h,000h,020h,002h,000h,000h,016h	; 636d  z.. ....
	defb 07ch,000h,000h,000h,000h,000h,000h,00eh	; 6375  |.......
	defb 078h,001h,080h,001h,080h,001h,080h,016h	; 637d  x.......
	defb 074h,003h,0c0h,003h,0c0h,003h,0c0h,02eh	; 6385  t.......
	defb 05ah,007h,0e0h,007h,0e0h,007h,0e0h,006h	; 638d  Z.......
	defb 050h,00fh,0f0h,00fh,0f0h,00fh,0f0h,00ah	; 6395  P.......
	defb 048h,003h,0c0h,003h,0c0h,003h,0c0h,016h	; 639d  H.......
	defb 044h,003h,0c0h,003h,0c0h,003h,0c0h,004h	; 63a5  D.......
	defb 020h,000h,000h,000h,000h,000h,000h,008h	; 63ad   .......
	defb 045h,045h,045h,047h,047h,045h,045h,045h	; 63b5  EEEGGEEE
	defb 005h,006h,005h,007h,007h,005h,006h,005h	; 63bd  ........
	defb 05fh,042h,002h,044h,004h,047h,007h,07bh	; 63c5  _B.D.G.{
	defb 05fh,006h,006h,006h,006h,006h,006h,07bh	; 63cd  _......{
	defb 05fh,006h,046h,046h,046h,046h,006h,05fh	; 63d5  _.FFFF._
	defb 047h,047h,007h,046h,046h,047h,047h,047h	; 63dd  GG.FFGGG
	defb 007h,047h,043h,047h,043h,047h,043h,007h	; 63e5  .GCGCGC.

; ----------------------------------------------------------------------
; DATOS dibujo_columna: La columna de la cabina: alto en lineas, ancho en
;   casillas, dibujo por lineas y atributos del Spectrum. 8x32
;   0x63ed..0x6413  (38 bytes)
DATA_dibujo_columna:
	defb 020h,001h	; 63ed
	defb 000h	; 63ef
	defb 000h	; 63f0
	defb 000h	; 63f1
	defb 000h	; 63f2
	defb 05ah	; 63f3
	defb 000h	; 63f4
	defb 034h	; 63f5
	defb 034h	; 63f6
	defb 000h	; 63f7
	defb 010h	; 63f8
	defb 008h	; 63f9
	defb 010h	; 63fa
	defb 008h	; 63fb
	defb 03ch	; 63fc
	defb 010h	; 63fd
	defb 018h	; 63fe
	defb 018h	; 63ff
	defb 018h	; 6400
	defb 018h	; 6401
	defb 010h	; 6402
	defb 008h	; 6403
	defb 010h	; 6404
	defb 008h	; 6405
	defb 000h	; 6406
	defb 034h	; 6407
	defb 034h	; 6408
	defb 05ah	; 6409
	defb 000h	; 640a
	defb 000h	; 640b
	defb 000h	; 640c
	defb 000h	; 640d
	defb 000h	; 640e
	defb 046h	; 640f
	defb 005h	; 6410
	defb 045h	; 6411
	defb 046h	; 6412

; ----------------------------------------------------------------------
; DATOS dibujo_rotulo: El rotulo TRACER: alto en lineas, ancho en casillas,
;   dibujo por lineas y atributos del Spectrum. 96x24
;   0x6413..0x6559  (326 bytes)
DATA_dibujo_rotulo:
	defb 018h,00ch	; 6413
	defb 000h,000h,000h,000h,000h,00eh,000h,000h,000h,000h,000h,000h	; 6415  ............
	defb 000h,008h,020h,000h,000h,038h,000h,003h,080h,0a0h,000h,010h	; 6421  .. ..8......
	defb 000h,010h,083h,080h,000h,0f1h,000h,084h,0e1h,050h,004h,000h	; 642d  .........P..
	defb 000h,030h,044h,0e2h,001h,0e2h,006h,000h,07ah,088h,002h,004h	; 6439  .0D.....z...
	defb 000h,060h,080h,071h,003h,0e5h,00ch,000h,03dh,040h,003h,002h	; 6445  .`.q....=@..
	defb 010h,061h,050h,072h,007h,0f2h,08ch,020h,03eh,080h,003h,003h	; 6451  .aPr... >...
	defb 020h,0f2h,0aah,0f5h,01fh,0f9h,05eh,050h,07fh,040h,007h,0c3h	; 645d   .....^P.@..
	defb 060h,0fdh,045h,0fah,0bfh,0ffh,0afh,0aah,0ffh,0a8h,05fh,0e7h	; 6469  `.E......._.
	defb 041h,080h,038h,000h,000h,03eh,000h,000h,000h,000h,000h,03eh	; 6475  A.8..>.....>
	defb 0c1h,03fh,0c7h,0ffh,0fbh,09ch,0ffh,0f7h,0feh,0ffh,0ffh,09eh	; 6481  .?..........
	defb 0e2h,040h,030h,000h,004h,05dh,000h,008h,001h,000h,000h,05ch	; 648d  .@0..].....\
	defb 0fch,0bfh,0e7h,0ffh,0e1h,049h,07fh,0e7h,0fch,0ffh,0fch,098h	; 6499  .....I......
	defb 079h,07fh,0cfh,0ffh,0cbh,0aah,0ffh,0cfh,0f9h,0ffh,0f9h,032h	; 64a5  y..........2
	defb 07ah,0c0h,018h,007h,09bh,0a2h,0f0h,00fh,013h,000h,0f2h,07ch	; 64b1  z..........|
	defb 039h,02fh,023h,0cfh,037h,0d5h,0e7h,0deh,000h,079h,0e4h,0f8h	; 64bd  9/#.7....y..
	defb 01ch,0efh,033h,0deh,057h,0d5h,0e4h,05eh,0cch,07bh,0c9h,0e0h	; 64c9  ..3.W..^.{..
	defb 00eh,05eh,057h,0bch,0aeh,0ebh,0c8h,0bdh,092h,0f7h,093h,0c0h	; 64d5  .^W.........
	defb 00ch,05eh,057h,0f9h,02eh,0ebh,0cfh,0bdh,08ah,0ffh,021h,0c0h	; 64e1  .^W.......!.
	defb 01ch,0bch,0afh,03ch,0dch,077h,080h,078h,015h,0e7h,090h,0e0h	; 64ed  ...<.w.x....
	defb 0b8h,0bch,0afh,05eh,05fh,077h,0ffh,07fh,0f9h,0ebh,0c8h,010h	; 64f9  ...^_w......
	defb 070h,059h,016h,0afh,03fh,0bbh,0ffh,0bfh,0fch,0d5h,0e4h,000h	; 6505  pY..?.......
	defb 000h,029h,00ah,097h,0bfh,0bbh,0ffh,0dfh,0feh,052h,0f2h,004h	; 6511  .).......R..
	defb 000h,012h,005h,008h,040h,044h,000h,020h,001h,021h,001h,000h	; 651d  ....@D. .!..
	defb 000h,00eh,002h,007h,0bfh,0bbh,0ffh,0dfh,0feh,0e0h,0feh,000h	; 6529  ............
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 6535  FFFFFFFFFFFF
	defb 046h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h	; 6541  FGGGGGGGGGGF
	defb 046h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,046h	; 654d  FDDDDDDDDDDF

; ----------------------------------------------------------------------
; DATOS efecto_09: Efecto 9 (no lo pide nadie): volumen, tono, ruido y parte
;   alta del periodo; parte baja. 0xFF, fin
;   0x6559..0x6568  (15 bytes)
DATA_efecto_09:
	defb 0f0h,00ah	; 6559
	defb 0d0h,014h	; 655b
	defb 0b0h,01eh	; 655d
	defb 090h,028h	; 655f
	defb 070h,032h	; 6561
	defb 050h,03ch	; 6563
	defb 000h,03ch	; 6565
	defb 0ffh	; 6567

; ----------------------------------------------------------------------
; DATOS efecto_10: Efecto 10 (no lo pide nadie): volumen, tono, ruido y parte
;   alta del periodo; parte baja. 0xFF, fin
;   0x6568..0x657b  (19 bytes)
DATA_efecto_10:
	defb 064h,03ch	; 6568
	defb 074h,046h	; 656a
	defb 084h,050h	; 656c
	defb 094h,05ah	; 656e
	defb 0a4h,050h	; 6570
	defb 0b4h,046h	; 6572
	defb 0c4h,03ch	; 6574
	defb 0d4h,032h	; 6576
	defb 004h,032h	; 6578
	defb 0ffh	; 657a

; ----------------------------------------------------------------------
; DATOS efecto_11: Efecto 11 (la cortina): volumen, tono, ruido y parte alta
;   del periodo; parte baja. 0xFF, fin
;   0x657b..0x659a  (31 bytes)
DATA_efecto_11:
	defb 0f4h,00ah	; 657b
	defb 0e4h,028h	; 657d
	defb 0d4h,046h	; 657f
	defb 0c4h,064h	; 6581
	defb 0b4h,082h	; 6583
	defb 0a4h,0a0h	; 6585
	defb 094h,0beh	; 6587
	defb 084h,0dch	; 6589
	defb 074h,0fah	; 658b
	defb 065h,018h	; 658d
	defb 055h,036h	; 658f
	defb 045h,054h	; 6591
	defb 035h,072h	; 6593
	defb 025h,090h	; 6595
	defb 005h,090h	; 6597
	defb 0ffh	; 6599

; ----------------------------------------------------------------------
; DATOS efecto_05: Efecto 5 (disparo): volumen, tono, ruido y parte alta del
;   periodo; parte baja. 0xFF, fin
;   0x659a..0x65b3  (25 bytes)
DATA_efecto_05:
	defb 0f0h,004h	; 659a
	defb 0d0h,010h	; 659c
	defb 0b0h,01ch	; 659e
	defb 090h,028h	; 65a0
	defb 070h,034h	; 65a2
	defb 050h,040h	; 65a4
	defb 030h,04ch	; 65a6
	defb 010h,058h	; 65a8
	defb 010h,064h	; 65aa
	defb 010h,070h	; 65ac
	defb 010h,07ch	; 65ae
	defb 000h,07ch	; 65b0
	defb 0ffh	; 65b2

; ----------------------------------------------------------------------
; DATOS efecto_06: Efecto 6 (tropezon con una piedra): volumen, tono, ruido y
;   parte alta del periodo; parte baja. 0xFF, fin
;   0x65b3..0x65cc  (25 bytes)
DATA_efecto_06:
	defb 0f6h,0c6h	; 65b3
	defb 0e5h,0a4h	; 65b5
	defb 0d4h,096h	; 65b7
	defb 0c6h,037h	; 65b9
	defb 0b5h,044h	; 65bb
	defb 0b5h,044h	; 65bd
	defb 095h,044h	; 65bf
	defb 075h,044h	; 65c1
	defb 055h,044h	; 65c3
	defb 035h,044h	; 65c5
	defb 015h,044h	; 65c7
	defb 005h,044h	; 65c9
	defb 0ffh	; 65cb

; ----------------------------------------------------------------------
; DATOS efecto_04: Efecto 4 (enemigo destruido): volumen, tono, ruido y parte
;   alta del periodo; parte baja. 0xFF, fin
;   0x65cc..0x65ed  (33 bytes)
DATA_efecto_04:
	defb 0f4h,00ah	; 65cc
	defb 0e4h,021h	; 65ce
	defb 0d4h,038h	; 65d0
	defb 0c4h,04fh	; 65d2
	defb 0b4h,066h	; 65d4
	defb 0a4h,07dh	; 65d6
	defb 094h,094h	; 65d8
	defb 084h,0abh	; 65da
	defb 074h,0c2h	; 65dc
	defb 064h,0d9h	; 65de
	defb 054h,0f0h	; 65e0
	defb 045h,007h	; 65e2
	defb 035h,01eh	; 65e4
	defb 025h,035h	; 65e6
	defb 015h,04ch	; 65e8
	defb 005h,063h	; 65ea
	defb 0ffh	; 65ec

; ----------------------------------------------------------------------
; DATOS efecto_03: Efecto 3 (dano): volumen, tono, ruido y parte alta del
;   periodo; parte baja. 0xFF, fin
;   0x65ed..0x660e  (33 bytes)
DATA_efecto_03:
	defb 0f4h,064h	; 65ed
	defb 0f4h,05ah	; 65ef
	defb 0f4h,050h	; 65f1
	defb 0f4h,046h	; 65f3
	defb 0f4h,03ch	; 65f5
	defb 0c4h,064h	; 65f7
	defb 0c4h,05ah	; 65f9
	defb 0c4h,050h	; 65fb
	defb 0c4h,046h	; 65fd
	defb 094h,064h	; 65ff
	defb 094h,05ah	; 6601
	defb 094h,050h	; 6603
	defb 064h,064h	; 6605
	defb 064h,05ah	; 6607
	defb 034h,064h	; 6609
	defb 004h,064h	; 660b
	defb 0ffh	; 660d

; ----------------------------------------------------------------------
; DATOS efecto_08: Efecto 8 (no lo pide nadie): volumen, tono, ruido y parte
;   alta del periodo; parte baja. 0xFF, fin
;   0x660e..0x6613  (5 bytes)
DATA_efecto_08:
	defb 0c4h,000h	; 660e
	defb 004h,000h	; 6610
	defb 0ffh	; 6612

; ----------------------------------------------------------------------
; DATOS efecto_02: Efecto 2 (recoger, elegir planeta y el tiempo que se hace
;   puntos): volumen, tono, ruido y parte alta del periodo; parte baja. 0xFF,
;   fin
;   0x6613..0x6648  (53 bytes)
DATA_efecto_02:
	defb 0f0h,064h	; 6613
	defb 0f0h,06eh	; 6615
	defb 0f0h,078h	; 6617
	defb 0f0h,082h	; 6619
	defb 0f0h,078h	; 661b
	defb 0f0h,06eh	; 661d
	defb 0f0h,064h	; 661f
	defb 0f0h,05ah	; 6621
	defb 0f0h,050h	; 6623
	defb 0f0h,046h	; 6625
	defb 0d0h,050h	; 6627
	defb 0d0h,05ah	; 6629
	defb 0d0h,064h	; 662b
	defb 0d0h,06eh	; 662d
	defb 0d0h,078h	; 662f
	defb 0b0h,06eh	; 6631
	defb 0b0h,064h	; 6633
	defb 0b0h,05ah	; 6635
	defb 0b0h,050h	; 6637
	defb 090h,05ah	; 6639
	defb 090h,064h	; 663b
	defb 090h,06eh	; 663d
	defb 090h,064h	; 663f
	defb 090h,05ah	; 6641
	defb 070h,064h	; 6643
	defb 000h,064h	; 6645
	defb 0ffh	; 6647

; ----------------------------------------------------------------------
; DATOS efecto_07: Efecto 7 (bala enemiga y cambio de letra): volumen, tono,
;   ruido y parte alta del periodo; parte baja. 0xFF, fin
;   0x6648..0x6659  (17 bytes)
DATA_efecto_07:
	defb 0a5h,090h	; 6648
	defb 0a5h,02ch	; 664a
	defb 0a4h,0c8h	; 664c
	defb 0a4h,064h	; 664e
	defb 0a4h,064h	; 6650
	defb 0a4h,064h	; 6652
	defb 0a4h,064h	; 6654
	defb 004h,064h	; 6656
	defb 0ffh	; 6658

; ----------------------------------------------------------------------
; DATOS efecto_01: Efecto 1 (el arranque, la entrada en la cabina y la energia
;   que se hace puntos): volumen, tono, ruido y parte alta del periodo; parte
;   baja. 0xFF, fin
;   0x6659..0x668a  (49 bytes)
DATA_efecto_01:
	defb 071h,090h	; 6659
	defb 081h,090h	; 665b
	defb 091h,090h	; 665d
	defb 0a1h,090h	; 665f
	defb 0b1h,090h	; 6661
	defb 0c1h,090h	; 6663
	defb 0d1h,090h	; 6665
	defb 0e1h,090h	; 6667
	defb 0f1h,090h	; 6669
	defb 0e1h,090h	; 666b
	defb 0d1h,090h	; 666d
	defb 0c1h,090h	; 666f
	defb 0b1h,090h	; 6671
	defb 0a1h,090h	; 6673
	defb 091h,090h	; 6675
	defb 081h,090h	; 6677
	defb 071h,090h	; 6679
	defb 061h,090h	; 667b
	defb 051h,090h	; 667d
	defb 041h,090h	; 667f
	defb 031h,090h	; 6681
	defb 021h,090h	; 6683
	defb 011h,090h	; 6685
	defb 001h,090h	; 6687
	defb 0ffh	; 6689

; ----------------------------------------------------------------------
; DATOS efecto_13: Efecto 13 (mover la marca de la cabina): volumen, tono,
;   ruido y parte alta del periodo; parte baja. 0xFF, fin
;   0x668a..0x6697  (13 bytes)
DATA_efecto_13:
	defb 0f4h,064h	; 668a
	defb 0e4h,078h	; 668c
	defb 0d4h,082h	; 668e
	defb 0c4h,078h	; 6690
	defb 0a4h,06eh	; 6692
	defb 004h,06eh	; 6694
	defb 0ffh	; 6696

; ----------------------------------------------------------------------
; DATOS efecto_12: Efecto 12 (cilindro puesto): volumen, tono, ruido y parte
;   alta del periodo; parte baja. 0xFF, fin
;   0x6697..0x66a6  (15 bytes)
DATA_efecto_12:
	defb 0f0h,028h	; 6697
	defb 0d0h,01eh	; 6699
	defb 0b0h,014h	; 669b
	defb 090h,00ah	; 669d
	defb 0b0h,014h	; 669f
	defb 0d0h,01eh	; 66a1
	defb 0f0h,028h	; 66a3
	defb 0ffh	; 66a5

; ----------------------------------------------------------------------
; DATOS relleno_efectos: Dos 0xFF
;   0x66a6..0x66a8  (2 bytes)
DATA_relleno_efectos:
	defb 0ffh,0ffh	; 66a6

; ----------------------------------------------------------------------
; DATOS marcas: Las nueve mejores marcas: seis cifras y tres iniciales cada
;   una. A la novena le falta un byte: su tercera inicial es el primero de la
;   partitura
;   0x66a8..0x66f8  (80 bytes)
DATA_marcas:
	defb 001h,000h,000h,007h,009h,000h,052h,049h,043h	; 66a8  ......RIC
	defb 000h,008h,009h,004h,003h,000h,052h,041h,055h	; 66b1  ......RAU
	defb 000h,007h,006h,005h,002h,000h,052h,04fh,04dh	; 66ba  ......ROM
	defb 000h,007h,002h,004h,001h,000h,04ah,055h,04ch	; 66c3  ......JUL
	defb 000h,005h,003h,001h,000h,000h,050h,04ah,052h	; 66cc  ......PJR
	defb 000h,003h,007h,003h,004h,000h,041h,053h,049h	; 66d5  ......ASI
	defb 000h,002h,004h,008h,006h,000h,050h,050h,020h	; 66de  ......PP 
	defb 000h,001h,002h,003h,002h,000h,041h,04eh,054h	; 66e7  ......ANT
	defb 000h,000h,000h,008h,001h,000h,05ah,000h	; 66f0  ......Z.

; ----------------------------------------------------------------------
; DATOS partitura: La musica, por filas: lo que toca cada canal y la forma del
;   volumen. Acaba en 0xFFFF
;   0x66f8..0x6738  (64 bytes)
DATA_partitura:
	defw 0676bh,0678fh,0682eh,068ebh	; 66f8  -> DATA_notas_676b DATA_notas_678f DATA_notas_682e DATA_volumen_2
	defw 0676bh,06798h,06837h,068ebh	; 6700  -> DATA_notas_676b DATA_notas_6798 DATA_notas_6837 DATA_volumen_2
	defw 0676bh,067a1h,06840h,068ebh	; 6708  -> DATA_notas_676b DATA_notas_67a1 DATA_notas_6840 DATA_volumen_2
	defw 06738h,0678fh,0682eh,068cdh	; 6710  -> DATA_notas_6738 DATA_notas_678f DATA_notas_682e DATA_volumen_1
	defw 06738h,06798h,06837h,068cdh	; 6718  -> DATA_notas_6738 DATA_notas_6798 DATA_notas_6837 DATA_volumen_1
	defw 06738h,067a1h,06840h,068cdh	; 6720  -> DATA_notas_6738 DATA_notas_67a1 DATA_notas_6840 DATA_volumen_1
	defw 06738h,067aah,06849h,068cdh	; 6728  -> DATA_notas_6738 DATA_notas_67aa DATA_notas_6849 DATA_volumen_1
	defw 0ffffh,0ffffh,0ffffh,0ffffh	; 6730

; ----------------------------------------------------------------------
; DATOS notas_6738: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: A4, A5, A6, A7
;   0x6738..0x676b  (51 bytes)
DATA_notas_6738:
	defb 006h,04bh,000h	; 6738
	defb 006h,096h,000h	; 673b
	defb 006h,096h,000h	; 673e
	defb 006h,047h,000h	; 6741
	defb 006h,096h,000h	; 6744
	defb 006h,096h,000h	; 6747
	defb 006h,054h,000h	; 674a
	defb 006h,096h,000h	; 674d
	defb 006h,096h,000h	; 6750
	defb 006h,04bh,000h	; 6753
	defb 006h,096h,000h	; 6756
	defb 006h,096h,000h	; 6759
	defb 00ch,047h,000h	; 675c
	defb 006h,054h,000h	; 675f
	defb 006h,04bh,000h	; 6762
	defb 006h,000h,000h	; 6765
	defb 0ffh,000h,000h	; 6768

; ----------------------------------------------------------------------
; DATOS notas_676b: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: A1, A2, A3
;   0x676b..0x678f  (36 bytes)
DATA_notas_676b:
	defb 00ch,02dh,001h	; 676b
	defb 006h,02dh,001h	; 676e
	defb 00ch,02dh,001h	; 6771
	defb 006h,02dh,001h	; 6774
	defb 00ch,02dh,001h	; 6777
	defb 006h,02dh,001h	; 677a
	defb 00ch,02dh,001h	; 677d
	defb 006h,02dh,001h	; 6780
	defb 00ch,02dh,001h	; 6783
	defb 006h,02dh,001h	; 6786
	defb 006h,000h,000h	; 6789
	defb 0ffh,000h,000h	; 678c

; ----------------------------------------------------------------------
; DATOS notas_678f: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: B1, B4
;   0x678f..0x6798  (9 bytes)
DATA_notas_678f:
	defb 060h,026h,000h	; 678f
	defb 006h,000h,000h	; 6792
	defb 0ffh,000h,000h	; 6795

; ----------------------------------------------------------------------
; DATOS notas_6798: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: B2, B5
;   0x6798..0x67a1  (9 bytes)
DATA_notas_6798:
	defb 060h,02ah,000h	; 6798
	defb 006h,000h,000h	; 679b
	defb 0ffh,000h,000h	; 679e

; ----------------------------------------------------------------------
; DATOS notas_67a1: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: B3, B6
;   0x67a1..0x67aa  (9 bytes)
DATA_notas_67a1:
	defb 060h,02fh,000h	; 67a1
	defb 006h,000h,000h	; 67a4
	defb 0ffh,000h,000h	; 67a7

; ----------------------------------------------------------------------
; DATOS notas_67aa: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: B7
;   0x67aa..0x67b3  (9 bytes)
DATA_notas_67aa:
	defb 060h,032h,000h	; 67aa
	defb 006h,000h,000h	; 67ad
	defb 0ffh,000h,000h	; 67b0

; ----------------------------------------------------------------------
; DATOS notas_67b3: Notas: interrupciones que dura y periodo; 0xFF, fin.
;   Ninguna fila la pide: no suena
;   0x67b3..0x67d4  (33 bytes)
DATA_notas_67b3:
	defb 006h,000h,000h	; 67b3
	defb 006h,04bh,000h	; 67b6
	defb 006h,038h,000h	; 67b9
	defb 006h,032h,000h	; 67bc
	defb 006h,026h,000h	; 67bf
	defb 006h,032h,000h	; 67c2
	defb 006h,038h,000h	; 67c5
	defb 006h,04bh,000h	; 67c8
	defb 030h,000h,000h	; 67cb
	defb 006h,000h,000h	; 67ce
	defb 0ffh,000h,000h	; 67d1

; ----------------------------------------------------------------------
; DATOS notas_67d4: Notas: interrupciones que dura y periodo; 0xFF, fin.
;   Ninguna fila la pide: no suena
;   0x67d4..0x680a  (54 bytes)
DATA_notas_67d4:
	defb 006h,04bh,000h	; 67d4
	defb 006h,032h,000h	; 67d7
	defb 006h,043h,000h	; 67da
	defb 006h,03fh,000h	; 67dd
	defb 006h,04bh,000h	; 67e0
	defb 006h,032h,000h	; 67e3
	defb 006h,043h,000h	; 67e6
	defb 006h,03fh,000h	; 67e9
	defb 006h,04bh,000h	; 67ec
	defb 006h,032h,000h	; 67ef
	defb 006h,043h,000h	; 67f2
	defb 006h,03fh,000h	; 67f5
	defb 006h,04bh,000h	; 67f8
	defb 006h,032h,000h	; 67fb
	defb 006h,043h,000h	; 67fe
	defb 006h,03fh,000h	; 6801
	defb 006h,000h,000h	; 6804
	defb 0ffh,000h,000h	; 6807

; ----------------------------------------------------------------------
; DATOS notas_680a: Notas: interrupciones que dura y periodo; 0xFF, fin.
;   Ninguna fila la pide: no suena
;   0x680a..0x682e  (36 bytes)
DATA_notas_680a:
	defb 00ch,02dh,001h	; 680a
	defb 006h,000h,000h	; 680d
	defb 00ch,02dh,001h	; 6810
	defb 006h,000h,000h	; 6813
	defb 00ch,02dh,001h	; 6816
	defb 006h,000h,000h	; 6819
	defb 00ch,02dh,001h	; 681c
	defb 006h,000h,000h	; 681f
	defb 00ch,02dh,001h	; 6822
	defb 00ch,000h,000h	; 6825
	defb 006h,000h,000h	; 6828
	defb 0ffh,000h,000h	; 682b

; ----------------------------------------------------------------------
; DATOS notas_682e: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: C1, C4
;   0x682e..0x6837  (9 bytes)
DATA_notas_682e:
	defb 060h,064h,000h	; 682e
	defb 006h,000h,000h	; 6831
	defb 0ffh,000h,000h	; 6834

; ----------------------------------------------------------------------
; DATOS notas_6837: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: C2, C5
;   0x6837..0x6840  (9 bytes)
DATA_notas_6837:
	defb 060h,071h,000h	; 6837
	defb 006h,000h,000h	; 683a
	defb 0ffh,000h,000h	; 683d

; ----------------------------------------------------------------------
; DATOS notas_6840: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: C3, C6
;   0x6840..0x6849  (9 bytes)
DATA_notas_6840:
	defb 060h,07fh,000h	; 6840
	defb 006h,000h,000h	; 6843
	defb 0ffh,000h,000h	; 6846

; ----------------------------------------------------------------------
; DATOS notas_6849: Notas: interrupciones que dura y periodo; 0xFF, fin. Canal
;   y fila: C7
;   0x6849..0x6852  (9 bytes)
DATA_notas_6849:
	defb 060h,086h,000h	; 6849
	defb 006h,000h,000h	; 684c
	defb 0ffh,000h,000h	; 684f

; ----------------------------------------------------------------------
; DATOS notas_6852: Notas: interrupciones que dura y periodo; 0xFF, fin.
;   Ninguna fila la pide: no suena
;   0x6852..0x6873  (33 bytes)
DATA_notas_6852:
	defb 006h,000h,000h	; 6852
	defb 006h,02dh,001h	; 6855
	defb 006h,00ch,001h	; 6858
	defb 006h,0fdh,000h	; 685b
	defb 006h,0c9h,000h	; 685e
	defb 006h,0fdh,000h	; 6861
	defb 006h,00ch,001h	; 6864
	defb 006h,02dh,001h	; 6867
	defb 030h,000h,000h	; 686a
	defb 006h,000h,000h	; 686d
	defb 0ffh,000h,000h	; 6870

; ----------------------------------------------------------------------
; DATOS notas_6873: Notas: interrupciones que dura y periodo; 0xFF, fin.
;   Ninguna fila la pide: no suena
;   0x6873..0x68a9  (54 bytes)
DATA_notas_6873:
	defb 006h,04bh,000h	; 6873
	defb 006h,032h,000h	; 6876
	defb 006h,043h,000h	; 6879
	defb 006h,03fh,000h	; 687c
	defb 006h,04bh,000h	; 687f
	defb 006h,032h,000h	; 6882
	defb 006h,043h,000h	; 6885
	defb 006h,03fh,000h	; 6888
	defb 006h,04bh,000h	; 688b
	defb 006h,032h,000h	; 688e
	defb 006h,043h,000h	; 6891
	defb 006h,03fh,000h	; 6894
	defb 006h,04bh,000h	; 6897
	defb 006h,032h,000h	; 689a
	defb 006h,043h,000h	; 689d
	defb 006h,03fh,000h	; 68a0
	defb 006h,000h,000h	; 68a3
	defb 0ffh,000h,000h	; 68a6

; ----------------------------------------------------------------------
; DATOS notas_68a9: Notas: interrupciones que dura y periodo; 0xFF, fin.
;   Ninguna fila la pide: no suena
;   0x68a9..0x68cd  (36 bytes)
DATA_notas_68a9:
	defb 00ch,0c9h,000h	; 68a9
	defb 006h,000h,000h	; 68ac
	defb 00ch,0c9h,000h	; 68af
	defb 006h,000h,000h	; 68b2
	defb 00ch,0c9h,000h	; 68b5
	defb 006h,000h,000h	; 68b8
	defb 00ch,0c9h,000h	; 68bb
	defb 006h,000h,000h	; 68be
	defb 00ch,0c9h,000h	; 68c1
	defb 00ch,000h,000h	; 68c4
	defb 006h,000h,000h	; 68c7
	defb 0ffh,000h,000h	; 68ca

; ----------------------------------------------------------------------
; DATOS volumen_1: La forma del volumen de las filas 4 a 7: diez pasos por
;   canal
;   0x68cd..0x68eb  (30 bytes)
DATA_volumen_1:
	defb 00eh,00ch,00eh,00ch,00eh,009h,00eh,007h,00eh,005h	; 68cd  ..........
	defb 00ch,00bh,00ch,00bh,00ch,00bh,00ch,00bh,00ch,00ch	; 68d7  ..........
	defb 00eh,00dh,00ch,00bh,00ch,00dh,00eh,00dh,00ch,00bh	; 68e1  ..........

; ----------------------------------------------------------------------
; DATOS volumen_2: La forma del volumen de las filas 1 a 3: diez pasos por
;   canal
;   0x68eb..0x6909  (30 bytes)
DATA_volumen_2:
	defb 00fh,00eh,00dh,00ch,00bh,00ah,008h,006h,004h,002h	; 68eb  ..........
	defb 00fh,00eh,00dh,00eh,00fh,00eh,00dh,00eh,00fh,00bh	; 68f5  ..........
	defb 00eh,00dh,00ch,00bh,00ch,00dh,00eh,00dh,00ch,00bh	; 68ff  ..........

; ----------------------------------------------------------------------
; DATOS relleno_repetido: Sobras: 48 bytes repetidos 47 veces. No los lee
;   nadie
;   0x6909..0x71e0  (2263 bytes)
DATA_relleno_repetido:
	defb 000h	; 6909
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 690a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 693a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 696a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 699a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 69ca  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 69fa  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6a2a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6a5a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6a8a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6aba  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6aea  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6b1a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6b4a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6b7a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6baa  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6bda  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6c0a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6c3a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6c6a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6c9a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6cca  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6cfa  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6d2a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6d5a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6d8a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6dba  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6dea  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6e1a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6e4a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6e7a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6eaa  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6eda  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6f0a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6f3a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6f6a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6f9a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6fca  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 6ffa  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 702a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 705a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 708a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 70ba  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 70ea  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 711a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 714a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 717a  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah,0d4h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,0d8h,0d3h,03fh,000h,0c0h,000h,08bh,0f3h,02dh,03fh,001h,0fah,000h,003h,0fah,0d4h,09bh,0fdh,04dh,00ch,08bh,0f3h,054h,000h,02dh	; 71aa  ?........?.......M...T...?.....-?........M...T.-
	defb 03fh,001h,0fah,000h,003h,0fah	; 71da

; ----------------------------------------------------------------------
; DATOS resto_de_otra_version: Sobras: un trozo del programa de otro montaje,
;   el que ocupaba 0xC000-0xC21F. No lo lee ni lo ejecuta nadie; en 0x7300,
;   0xC966 guarda la llanura mientras se esta en una cabina
;   0x71e0..0x7400  (544 bytes)

; ----------------------------------------------------------------------
; Lo que hay desde aqui es la memoria tal como estaba al grabar la cinta: el programa de una version anterior, en 0xC000-0xCE1F.
; ----------------------------------------------------------------------
DATA_resto_de_otra_version:
	defb 032h,059h,0c3h,0c9h,0cdh,024h,0c0h,03ah,027h,0d0h,0e6h,003h,0cah,012h,0c0h,0feh	; 71e0  2Y...$.:'.......
	defb 003h,0c0h,03ah,059h,0c3h,0a7h,0c8h,0f2h,01fh,0c0h,03ch,032h,059h,0c3h,0c9h,03dh	; 71f0  ..:Y......<2Y..=
	defb 032h,059h,0c3h,0c9h,03ah,027h,0d0h,0e6h,00ch,0cah,02fh,0c0h,0feh,00ch,0c0h,03ah	; 7200  2Y..:'..../....:
	defb 05ah,0c3h,0a7h,0c8h,0f2h,03ch,0c0h,03ch,032h,05ah,0c3h,0c9h,03dh,032h,05ah,0c3h	; 7210  Z....<.<2Z..=2Z.
	defb 0c9h,0fdh,0e5h,0fdh,021h,051h,0c3h,006h,00ch,0fdh,07eh,000h,0fdh,077h,004h,0fdh	; 7220  ....!Q....~..w..
	defb 07eh,001h,0fdh,077h,005h,0fdh,02bh,0fdh,02bh,0fdh,02bh,0fdh,02bh,010h,0eah,0fdh	; 7230  ~..w..+.+.+.+...
	defb 0e1h,0c9h,021h,000h,05bh,0f3h,07dh,0d3h,099h,07ch,0d3h,099h,0fdh,0e5h,00eh,004h	; 7240  ..!.[.}..|......
	defb 006h,004h,0fdh,07eh,000h,0d3h,098h,0fdh,023h,010h,0f7h,011h,00ch,000h,0fdh,019h	; 7250  ...~....#.......
	defb 00dh,0c2h,070h,0c0h,0fdh,0e1h,0fbh,0c9h,03ah,059h,0c3h,0cbh,02fh,0cbh,02fh,0feh	; 7260  ..p.....:Y.././.
	defb 0f8h,0c8h,03ah,059h,0c3h,0d6h,004h,032h,059h,0c3h,0c9h,03ah,059h,0c3h,0cbh,02fh	; 7270  ..:Y...2Y..:Y../
	defb 0cbh,02fh,0feh,008h,0c8h,03ah,059h,0c3h,0c6h,004h,032h,059h,0c3h,0c9h,03ah,05ah	; 7280  ./...:Y...2Y..:Z
	defb 0c3h,0cbh,02fh,0cbh,02fh,0feh,0f8h,0c8h,03ah,05ah,0c3h,0d6h,004h,032h,05ah,0c3h	; 7290  .././...:Z...2Z.
	defb 0c9h,03ah,05ah,0c3h,0cbh,02fh,0cbh,02fh,0feh,008h,0c8h,03ah,05ah,0c3h,0c6h,004h	; 72a0  .:Z.././...:Z...
	defb 032h,05ah,0c3h,0c9h,0fdh,021h,025h,0c3h,0fdh,07eh,000h,0c6h,008h,06fh,0fdh,07eh	; 72b0  2Z...!%..~...o.~
	defb 001h,0c6h,008h,067h,0cdh,040h,0ceh,0cdh,01ch,0ceh,0cdh,04ah,000h,0e6h,0f0h,0feh	; 72c0  ...g.@.....J....
	defb 070h,0cah,018h,0c1h,0feh,0c0h,0cah,018h,0c1h,0feh,040h,0cah,050h,0c1h,0feh,050h	; 72d0  p.........@.P..P
	defb 0cah,050h,0c1h,0feh,0e0h,0cah,088h,0c1h,0feh,0f0h,0cah,088h,0c1h,0feh,0a0h,0cah	; 72e0  .P..............
	defb 088h,0c1h,0feh,0b0h,0cah,088h,0c1h,0c9h,03ah,067h,0c3h,0a7h,0c0h,03eh,002h,032h	; 72f0  ........:g...>.2
	defb 06ah,0c3h,021h,0ceh,0abh,011h,0beh,0abh,001h,008h,000h,0edh,0b0h,021h,000h,040h	; 7300  j.!..........!.@
	defb 0cdh,0e1h,0b8h,021h,0c0h,040h,0cdh,0fch,0b8h,021h,0c0h,049h,0cdh,01dh,0b9h,03eh	; 7310  ...!.@...!.I...>
	defb 003h,0cdh,047h,0c2h,026h,00bh,02eh,004h,006h,005h,011h,053h,09bh,0c3h,0c2h,0c1h	; 7320  ..G.&......S....
	defb 03ah,068h,0c3h,0a7h,0c0h,03eh,001h,032h,06ah,0c3h,021h,0c6h,0abh,011h,0beh,0abh	; 7330  :h...>.2j.!.....
	defb 001h,008h,000h,0edh,0b0h,021h,040h,040h,0cdh,0e1h,0b8h,021h,0c0h,043h,0cdh,0fch	; 7340  .....!@@...!.C..
	defb 0b8h,021h,0c0h,04eh,0cdh,01dh,0b9h,03eh,002h,0cdh,047h,0c2h,026h,00bh,02eh,015h	; 7350  .!.N...>..G.&...
	defb 006h,006h,011h,0adh,09bh,0c3h,0c2h,0c1h,03ah,068h,0c3h,0a7h,0c8h,03ah,067h,0c3h	; 7360  ........:h...:g.
	defb 0a7h,0c8h,03eh,003h,032h,06ah,0eah,05fh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h	; 7370  ..>.2j._._._._+`
	defb 09ch,09fh,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0c0h,0fch,01ah,012h,0aeh,00ch	; 7380  ................
	defb 0e8h,00ch,0c1h,0f1h,014h,003h,0ach,0fch,0f3h,00ch,00ch,0ffh,010h,040h,02ch,06ah	; 7390  .............@,j
	defb 069h,002h,009h,040h,000h,000h,0eah,05fh,0d0h,05fh,035h,049h,0f5h,075h,000h,001h	; 73a0  i..@..._._5I.u..
	defb 00bh,040h,0ach,0efh,0c7h,075h,0a1h,074h,081h,002h,05bh,078h,0ach,0f1h,0f9h,001h	; 73b0  .@...u.t..[x....
	defb 092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0f3h,0f1h,0deh,0f1h,016h,047h,0ach,0f1h	; 73c0  .............G..
	defb 0f9h,001h,002h,001h,0d1h,044h,0bch,042h,09ch,08bh,0afh,0e1h,060h,05ch,0cch,05bh	; 73d0  .....D.B....`\.[
	defb 019h,07eh,03dh,047h,03eh,030h,008h,021h,002h,016h,0cdh,013h,0ceh,008h,00eh,081h	; 73e0  .~=G>0.!........
	defb 0f5h,0c5h,0cdh,078h,0cdh,0c1h,0f1h,03ch,010h,0f6h,03eh,050h,00eh,085h,0cdh,078h	; 73f0  ...x...<..>P...x

; ----------------------------------------------------------------------
; DATOS bufer: El bufer de la pantalla: 96 lineas de 32 bytes. En la cinta
;   trae mas programa del otro montaje (0xC220-0xCE1F), que se borra al pintar
;   0x7400..0x8000  (3072 bytes)
DATA_bufer:
	defb 0cdh,021h,07ah,0cch,022h,098h,097h,0f1h,0c9h,076h,03ah,06ah,0c3h,0c6h,030h,0f6h	; 7400  .!z."....v:j..0.
	defb 080h,032h,019h,0c3h,00eh,002h,021h,00dh,00ch,011h,014h,0c3h,0cdh,066h,0cdh,006h	; 7410  .2....!......f..
	defb 032h,0cdh,046h,0cfh,0c3h,07eh,0c2h,021h,00dh,0b3h,011h,00eh,0b3h,001h,004h,000h	; 7420  2.F..~.!........
	defb 036h,000h,0edh,0b0h,0cbh,027h,0cbh,027h,0cbh,027h,0cbh,027h,032h,00fh,0b3h,0c9h	; 7430  6....'.'.'.'2...
	defb 01eh,00bh,0cdh,059h,0d1h,006h,010h,021h,0aeh,058h,00eh,001h,076h,076h,0cdh,092h	; 7440  ...Y...!.X..vv..
	defb 0c2h,07dh,081h,06fh,0cdh,092h,0c2h,00ch,07dh,091h,06fh,00ch,010h,0eeh,021h,000h	; 7450  .}.o....}.o...!.
	defb 005h,001h,000h,00fh,0afh,0cdh,0d3h,0cch,021h,000h,025h,001h,000h,00fh,0afh,0c3h	; 7460  ........!.%.....
	defb 0d3h,0cch,0e5h,0c5h,006h,00fh,0f3h,07dh,0d3h,099h,07ch,0d3h,099h,0afh,0d3h,098h	; 7470  .......}..|.....
	defb 0fbh,07dh,0c6h,020h,06fh,0d2h,0a9h,0c2h,024h,010h,0ebh,0c1h,0e1h,0c9h,0cdh,013h	; 7480  .}. o...$.......
	defb 0ceh,0cdh,01ch,0ceh,0f3h,07dh,0d3h,099h,07ch,0d3h,099h,0cbh,020h,0cbh,020h,0cbh	; 7490  .....}..|... . .
	defb 020h,03eh,0f4h,0d3h,098h,000h,000h,000h,000h,010h,0f8h,0fbh,01eh,002h,0cdh,059h	; 74a0   >.............Y
	defb 0d1h,0cdh,035h,0d1h,0fdh,021h,025h,0c3h,006h,010h,076h,0fdh,06eh,000h,0fdh,066h	; 74b0  ..5..!%...v.n..f
	defb 001h,0c5h,0e5h,0cdh,041h,0c0h,0e1h,0fdh,075h,000h,0fdh,074h,001h,0cdh,062h,0c0h	; 74c0  ....A...u..t..b.
	defb 0c1h,010h,0e7h,021h,000h,01bh,001h,034h,000h,03eh,0e0h,0cdh,0d3h,0cch,006h,032h	; 74d0  ...!...4.>.....2
	defb 0c3h,046h,0cfh,05ah,04fh,052h,041h,0d8h,041h,04ch,046h,041h,052h,0c4h,047h,052h	; 74e0  .F.ZORA.ALFAR.GR
	defb 049h,053h,055h,0cdh,046h,041h,053h,045h,020h,0b1h,03dh,03dh,03dh,03dh,03dh,03dh	; 74f0  ISU.FASE .======
	defb 03dh,03dh,03dh,03dh,0bdh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7500  ====............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; 7530  ................
	defb 002h,003h,004h,005h,006h,007h,0ffh,000h,000h,000h,000h,0ddh,0e5h,021h,0c0h,0b0h	; 7540  .............!..
	defb 022h,098h,097h,0afh,032h,0ebh,0c7h,032h,0edh,0c7h,0cdh,036h,0b3h,01eh,001h,0cdh	; 7550  "...2..2...6....
	defb 059h,0d1h,0cdh,035h,0d1h,0cdh,054h,0c6h,0cdh,0bbh,0c3h,021h,07ah,0cch,022h,098h	; 7560  Y..5..T....!z.".
	defb 097h,0cdh,0dah,0c3h,021h,0c0h,0b0h,022h,098h,097h,0cdh,03fh,0cdh,0cdh,09bh,0c6h	; 7570  ....!.."...?....
	defb 0cdh,063h,0c7h,0cdh,054h,0c6h,0cdh,0bbh,0c3h,03eh,0e0h,032h,0edh,0c7h,0cdh,026h	; 7580  .c..T....>.2...&
	defb 09ah,021h,07ah,0cch,022h,098h,097h,0ddh,0e1h,076h,0c9h,076h,021h,000h,059h,001h	; 7590  .!z."....v.v!.Y.
	defb 080h,001h,0afh,0cdh,0d3h,0cch,021h,000h,048h,001h,000h,00ch,0afh,0cdh,0d3h,0cch	; 75a0  ......!.H.......
	defb 021h,000h,068h,001h,000h,00ch,0afh,0c3h,0d3h,0cch,0afh,021h,0c8h,075h,0cdh,0d7h	; 75b0  !.h........!.u..
	defb 0cdh,021h,000h,074h,001h,000h,00ch,0afh,0cdh,073h,0cfh,0cdh,013h,0c4h,0cdh,052h	; 75c0  .!.t.....s.....R
	defb 0c4h,0cdh,0a3h,0c4h,0cdh,0a3h,0bah,0cdh,02eh,0c4h,0cdh,07dh,0c4h,0cdh,0e5h,0c4h	; 75d0  ...........}....
	defb 0cdh,01fh,0c5h,0cdh,036h,0c5h,0cdh,053h,0c5h,0cdh,08ch,0c5h,0cdh,06ch,0c6h,076h	; 75e0  ....6..S.....l.v
	defb 0c3h,0b9h,0cch,021h,010h,068h,00eh,00ch,006h,01ah,03eh,007h,0cdh,0d7h,0cdh,010h	; 75f0  ...!.h....>.....
	defb 0f9h,07dh,0c6h,030h,06fh,0d2h,029h,0c4h,024h,00dh,0c2h,018h,0c4h,0c9h,02ah,071h	; 7600  .}.0o.).$.....*q
	defb 0cfh,0e5h,021h,0e8h,003h,022h,071h,0cfh,02eh,042h,0e5h,0cdh,04ah,0cfh,07dh,0e1h	; 7610  ..!.."q..B..J.}.
	defb 067h,0e5h,0cdh,05ch,0ceh,0e1h,02ch,07dh,0feh,064h,0c2h,03ah,0c4h,0e1h,022h,071h	; 7620  g..\..,}.d.:.."q
	defb 0cfh,0c9h,021h,0f9h,09ah,011h,000h,073h,001h,05ah,000h,0edh,0b0h,021h,069h,09ch	; 7630  ..!....s.Z...!i.
	defb 011h,0f9h,09ah,001h,048h,000h,0edh,0b0h,0cdh,0d3h,0b5h,011h,03ch,09bh,0cdh,0c1h	; 7640  ....H.......<...
	defb 0b9h,021h,000h,073h,011h,0f9h,09ah,001h,05ah,000h,0edh,0b0h,0c9h,021h,00bh,008h	; 7650  .!.s....Z....!..
	defb 011h,0f3h,061h,037h,0cdh,08fh,0ceh,021h,004h,010h,011h,0edh,063h,0e5h,0d5h,037h	; 7660  ..a7...!....c..7
	defb 0cdh,08fh,0ceh,0d1h,0e1h,02ch,02ch,02ch,07dh,0feh,019h,0c2h,08dh,0c4h,02ch,037h	; 7670  .....,,,}.....,7
	defb 0c3h,08fh,0ceh,0ddh,021h,0eeh,0c7h,0ddh,036h,002h,088h,0ddh,036h,008h,026h,0ddh	; 7680  ....!...6...6.&.
	defb 036h,005h,0ffh,0ddh,036h,006h,007h,021h,03eh,029h,0ddh,075h,009h,0ddh,074h,00ah	; 7690  6...6..!>).u..t.
	defb 03eh,006h,008h,0cdh,071h,0a6h,0ddh,07eh,008h,0c6h,018h,0ddh,077h,008h,008h,03dh	; 76a0  >...q..~....w..=
	defb 0c2h,0c2h,0c4h,0ddh,034h,008h,0ddh,034h,008h,021h,08eh,017h,0ddh,075h,009h,0ddh	; 76b0  ....4..4.!...u..
	defb 074h,00ah,0c3h,071h,0a6h,021h,005h,011h,0cdh,013h,0ceh,0cdh,01ch,0ceh,0ddh,021h	; 76c0  t..q.!.........!
	defb 09dh,0b0h,03eh,006h,0f5h,0ddh,07eh,000h,0feh,001h,0c2h,0feh,0c4h,0afh,0e5h,0cdh	; 76d0  ..>...~.........
	defb 0d7h,0cdh,0cdh,0d7h,0cdh,04fh,07dh,0c6h,0f0h,06fh,024h,079h,0cdh,0d7h,0cdh,0cdh	; 76e0  .....O}..o$y....
	defb 0d7h,0cdh,0e1h,07dh,0c6h,018h,06fh,0ddh,023h,0f1h,03dh,0c2h,0f4h,0c4h,0c9h,0cdh	; 76f0  ...}..o.#.=.....
	defb 0ech,0a4h,021h,00fh,008h,0cdh,013h,0ceh,02ch,0ebh,0ddh,07eh,00bh,032h,0ech,0c7h	; 7700  ..!.....,..~.2..
	defb 0cdh,07eh,0b3h,0c3h,015h,0b3h,021h,005h,013h,0cdh,013h,0ceh,006h,007h,00eh,080h	; 7710  .~....!.........
	defb 03eh,028h,0c5h,0cdh,078h,0cdh,03eh,029h,0cdh,078h,0cdh,07dh,0c6h,008h,06fh,0c1h	; 7720  >(..x.>).x.}..o.
	defb 010h,0eeh,0c9h,021h,005h,013h,0cdh,013h,0ceh,0cdh,01ch,0ceh,006h,007h,0afh,0cdh	; 7730  ...!............
	defb 0d7h,0cdh,0cdh,0d7h,0cdh,07dh,0c6h,008h,06fh,010h,0f3h,021h,005h,013h,0cdh,013h	; 7740  .....}..o..!....
	defb 0ceh,0cdh,01ch,0ceh,03ah,0ebh,0c7h,0a7h,0cah,082h,0c5h,047h,07dh,0c6h,018h,06fh	; 7750  ....:......G}..o
	defb 010h,0fah,03eh,047h,0cdh,0d7h,0cdh,03eh,043h,0c3h,0d7h,0cdh,0cdh,001h,0c6h,021h	; 7760  ..>G...>C......!
	defb 00ch,00eh,0cdh,013h,0ceh,0cdh,01ch,0ceh,0e5h,001h,030h,000h,0afh,0cdh,0d3h,0cch	; 7770  ..........0.....
	defb 03ah,0ech,0c7h,0ddh,021h,0feh,0c7h,0a7h,0cah,0b5h,0c5h,0ddh,023h,0ddh,023h,0ddh	; 7780  :...!.......#.#.
	defb 023h,03dh,0c2h,0abh,0c5h,0e1h,006h,003h,0ddh,0cbh,000h,07eh,0cah,082h,0c5h,07dh	; 7790  #=.........~...}
	defb 0c6h,010h,06fh,0ddh,023h,010h,0f1h,03eh,0ffh,032h,0edh,0c7h,032h,012h,0b3h,021h	; 77a0  ..o.#..>.2..2..!
	defb 010h,076h,03ah,0ech,0c7h,0cbh,027h,0cbh,027h,0cbh,027h,085h,06fh,03eh,007h,0cdh	; 77b0  .v:...'.'.'.o>..
	defb 0d7h,0cdh,021h,010h,076h,0cdh,04ah,000h,0e6h,0f0h,0feh,040h,0c8h,0feh,050h,0cah	; 77c0  ..!.v.J....@..P.
	defb 0f9h,0c5h,07dh,0c6h,008h,06fh,0c3h,0e5h,0c5h,022h,0e7h,0c7h,0afh,032h,0eah,0c7h	; 77d0  ..}..o..."...2..
	defb 0c9h,0fdh,021h,0feh,0c7h,03ah,0ech,0c7h,0a7h,0cah,016h,0c6h,0fdh,023h,0fdh,023h	; 77e0  ..!..:.......#.#
	defb 0fdh,023h,03dh,0c2h,00ch,0c6h,0ddh,021h,0eeh,0c7h,0ddh,036h,008h,060h,0ddh,036h	; 77f0  .#=....!...6.`.6
	defb 002h,058h,011h,000h,05bh,006h,003h,0c5h,0fdh,0cbh,000h,07eh,0c4h,041h,0c6h,0ddh	; 7800  .X..[......~.A..
	defb 07eh,008h,0c6h,010h,0ddh,077h,008h,0fdh,023h,07bh,0c6h,004h,05fh,0c1h,010h,0e7h	; 7810  ~....w..#{.._...
	defb 0c9h,0f3h,07bh,0d3h,099h,07ah,0d3h,099h,0ddh,07eh,002h,0d3h,098h,0ddh,07eh,008h	; 7820  ..{..z...~....~.
	defb 0d3h,098h,0fbh,0c9h,021h,060h,0c6h,011h,000h,05bh,001h,00ch,000h,0c3h,0eah,0cch	; 7830  ....!`...[......
	defb 0e0h,000h,004h,006h,0e0h,000h,004h,00ch,0e0h,000h,004h,00eh,026h,060h,02eh,058h	; 7840  ............&`.X
	defb 0cdh,040h,0ceh,006h,006h,07dh,0c6h,004h,06fh,0f3h,07dh,0d3h,099h,07ch,0d3h,099h	; 7850  .@...}..o.}..|..
	defb 00eh,004h,0afh,0d3h,098h,02ch,00dh,0c2h,082h,0c6h,0fbh,010h,0e8h,026h,060h,02eh	; 7860  .....,.......&`.
	defb 060h,0cdh,040h,0ceh,001h,030h,000h,0afh,0c3h,0d3h,0cch,03eh,0ffh,032h,027h,0d0h	; 7870  `.@..0.....>.2'.
	defb 076h,021h,00dh,0b3h,07eh,023h,0b6h,023h,0b6h,0cah,005h,0b3h,0cdh,042h,09ah,021h	; 7880  v!..~#.#.....B.!
	defb 0c0h,0b0h,022h,098h,097h,03ah,084h,0bdh,0cdh,07bh,0cfh,0c2h,0cbh,0c6h,0cdh,095h	; 7890  .."..:...{......
	defb 0b9h,0cdh,054h,0c6h,0edh,07bh,0f7h,09ah,0c3h,02ch,099h,0cdh,0b9h,0cfh,0e6h,003h	; 78a0  ..T..{...,......
	defb 0cah,0a0h,0c6h,01fh,0d4h,03bh,0c7h,03ah,027h,0d0h,0cbh,04fh,0cch,057h,0c7h,03ah	; 78b0  .....;.:'..O.W.:
	defb 027h,0d0h,0cbh,067h,0c2h,0a0h,0c6h,03ah,0ebh,0c7h,0feh,006h,0c8h,03ah,0edh,0c7h	; 78c0  '..g...:.....:..
	defb 03ch,0cah,0a0h,0c6h,0fdh,021h,09dh,0b0h,03ah,0ebh,0c7h,05fh,016h,000h,0fdh,019h	; 78d0  <....!..:.._....
	defb 0fdh,07eh,000h,0ddh,0beh,000h,0c2h,0a0h,0c6h,0ddh,0cbh,000h,0feh,0fdh,036h,000h	; 78e0  .~............6.
	defb 001h,0ddh,0e5h,0cdh,0e5h,0c4h,021h,082h,000h,0cdh,0f7h,0b4h,0cdh,036h,0b3h,01eh	; 78f0  ......!......6..
	defb 00ch,0cdh,059h,0d1h,0cdh,035h,0d1h,0ddh,0e1h,0cdh,08ch,0c5h,0cdh,0b2h,0b4h,03ah	; 7900  ..Y..5.........:
	defb 083h,0bdh,0cdh,07bh,0cfh,0cah,02fh,0c7h,0c3h,0a0h,0c6h,03ah,0ebh,0c7h,03ch,0feh	; 7910  ...{../....:..<.
	defb 007h,0c2h,045h,0c7h,0afh,032h,0ebh,0c7h,01eh,00dh,0ddh,0e5h,0cdh,059h,0d1h,0cdh	; 7920  ..E..2.......Y..
	defb 035h,0d1h,0ddh,0e1h,0c3h,053h,0c5h,03ah,0ebh,0c7h,03dh,0f2h,045h,0c7h,03eh,006h	; 7930  5....S.:..=.E.>.
	defb 0c3h,045h,0c7h,03eh,006h,0f5h,0cdh,071h,0c7h,0f1h,03dh,0c2h,065h,0c7h,0c3h,0b2h	; 7940  .E.>...q..=.e...
	defb 0b4h,0ddh,021h,09dh,0b0h,006h,006h,0ddh,07eh,000h,0feh,001h,0cah,09fh,0c7h,0ddh	; 7950  ..!.....~.......
	defb 023h,010h,0f4h,0ddh,021h,09dh,0b0h,006h,006h,00eh,0ffh,079h,032h,09ch,0b0h,0ddh	; 7960  #...!......y2...
	defb 07eh,000h,0feh,001h,0c8h,0ddh,023h,00ch,010h,0f1h,079h,032h,09ch,0b0h,0c9h,048h	; 7970  ~.....#...y2...H
	defb 00dh,0cah,083h,0c7h,006h,000h,0ddh,0e5h,0d1h,062h,06bh,023h,0edh,0b0h,03eh,001h	; 7980  .........bk#..>.
	defb 012h,0c3h,083h,0c7h,03ah,0e9h,0c7h,0eeh,001h,032h,0e9h,0c7h,0c0h,021h,00ch,00ah	; 7990  ....:....2...!..
	defb 0cdh,013h,0ceh,0cdh,01ch,0ceh,006h,003h,0c5h,0e5h,0cdh,04ah,0cfh,07dh,0e6h,003h	; 79a0  ...........J.}..
	defb 05fh,016h,000h,021h,0d5h,0aeh,019h,07eh,0f6h,040h,0e1h,0cdh,0d7h,0cdh,0e6h,007h	; 79b0  _..!...~.@......
	defb 0cdh,0d7h,0cdh,0c1h,010h,0e2h,0c9h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cdh,087h,0c8h,0fdh	; 79f0  ................
	defb 0e5h,0cdh,031h,0c8h,0fdh,0e1h,0cdh,021h,0c9h,0cdh,03fh,0cdh,0c3h,04eh,0cdh,0e1h	; 7a00  ..1....!..?..N..
	defb 0c9h,021h,009h,00ah,0fdh,021h,0a8h,066h,006h,009h,00eh,031h,0e5h,0cdh,013h,0ceh	; 7a10  .!...!.f...1....
	defb 0c5h,079h,00eh,000h,0cdh,078h,0cdh,03eh,020h,0cdh,078h,0cdh,006h,006h,00eh,001h	; 7a20  .y...x.> .x.....
	defb 0c5h,0fdh,07eh,000h,0c6h,030h,0fdh,023h,0cdh,078h,0cdh,0c1h,010h,0f2h,03eh,020h	; 7a30  ..~..0.#.x....> 
	defb 0cdh,078h,0cdh,006h,003h,00eh,004h,0c5h,0fdh,07eh,000h,0fdh,023h,0cdh,078h,0cdh	; 7a40  .x.......~..#.x.
	defb 0c1h,010h,0f4h,0c1h,0e1h,024h,00ch,010h,0c3h,021h,009h,006h,011h,013h,064h,037h	; 7a50  .....$...!....d7
	defb 0cdh,08fh,0ceh,076h,0c3h,0b9h,0cch,0fdh,021h,07ah,0b5h,0cdh,0dbh,0c8h,0ebh,0fdh	; 7a60  ...v....!z......
	defb 021h,0a8h,066h,006h,009h,0d5h,0cdh,0dbh,0c8h,0d1h,0edh,052h,0dah,0adh,0c8h,0c5h	; 7a70  !.f........R....
	defb 001h,009h,000h,0fdh,009h,0c1h,010h,0edh,0afh,032h,0e8h,0c9h,0c9h,078h,032h,0e8h	; 7a80  .........2...x2.
	defb 0c9h,005h,0cah,0c4h,0c8h,0afh,00eh,009h,081h,010h,0fdh,04fh,021h,0efh,066h,011h	; 7a90  ...........O!.f.
	defb 0f8h,066h,0edh,0b8h,021h,07ah,0b5h,0fdh,0e5h,0d1h,001h,006h,000h,0edh,0b0h,03eh	; 7aa0  .f..!z.........>
	defb 020h,0fdh,077h,006h,0fdh,077h,007h,0fdh,077h,008h,0c9h,0fdh,07eh,000h,03ch,021h	; 7ab0   .w..w..w...~.<!
	defb 000h,000h,011h,010h,027h,019h,03dh,0c2h,0e5h,0c8h,0edh,052h,0fdh,07eh,001h,03ch	; 7ac0  ....'.=....R.~.<
	defb 011h,0e8h,003h,019h,03dh,0c2h,0f3h,0c8h,0edh,052h,0fdh,07eh,002h,03ch,011h,064h	; 7ad0  ....=....R.~.<.d
	defb 000h,019h,03dh,0c2h,001h,0c9h,0edh,052h,0fdh,07eh,003h,03ch,011h,00ah,000h,019h	; 7ae0  ..=....R.~.<....
	defb 03dh,0c2h,00fh,0c9h,0edh,052h,0fdh,07eh,004h,03ch,023h,03dh,0c2h,01ah,0c9h,02bh	; 7af0  =....R.~.<#=...+
	defb 0c9h,03ah,0e8h,0c9h,0a7h,0c8h,047h,03eh,013h,090h,067h,02eh,012h,03eh,041h,032h	; 7b00  .:....G>..g..>A2
	defb 0e7h,0c9h,0cdh,013h,0ceh,022h,0e9h,0c9h,006h,003h,021h,0dch,005h,0c5h,0e5h,0cdh	; 7b10  ....."....!.....
	defb 0b9h,0cfh,04fh,0e6h,003h,0cah,06fh,0c9h,079h,01fh,0f5h,0d4h,0bbh,0c9h,0f1h,01fh	; 7b20  ..O...o.y.......
	defb 0f5h,0d4h,0cch,0c9h,0f1h,0cbh,057h,0cch,091h,0c9h,0e1h,0c1h,0c5h,0e5h,078h,0a7h	; 7b30  ......W.......x.
	defb 0cah,06fh,0c9h,03ah,0e7h,0c9h,00eh,003h,02ah,0e9h,0c9h,076h,0cdh,078h,0cdh,0e1h	; 7b40  .o.:....*..v.x..
	defb 03ah,027h,0d0h,0e6h,013h,0feh,013h,0cah,07dh,0c9h,021h,0dch,005h,02bh,07ch,0b5h	; 7b50  :'......}.!..+|.
	defb 0c1h,0cah,02fh,0c8h,078h,0a7h,0c2h,03dh,0c9h,01eh,007h,0cdh,059h,0d1h,0c3h,035h	; 7b60  ../.x..=....Y..5
	defb 0d1h,03ah,028h,0d0h,0cbh,067h,0c8h,03ah,0e7h,0c9h,0fdh,077h,006h,0fdh,023h,03ah	; 7b70  .:(..g.:...w..#:
	defb 0e9h,0c9h,0c6h,008h,032h,0e9h,0c9h,0e1h,0d1h,0c1h,005h,0c5h,0d5h,0e5h,0fdh,0e5h	; 7b80  ....2...........
	defb 01eh,004h,0cdh,059h,0d1h,0cdh,035h,0d1h,0fdh,0e1h,0c9h,03ah,0e7h,0c9h,03ch,0feh	; 7b90  ...Y..5....:..<.
	defb 05ch,0c2h,0c6h,0c9h,03eh,041h,032h,0e7h,0c9h,0c3h,0dah,0c9h,03ah,0e7h,0c9h,03dh	; 7ba0  \...>A2.....:..=
	defb 0feh,040h,0c2h,0d7h,0c9h,03eh,05bh,032h,0e7h,0c9h,0fdh,0e5h,01eh,007h,0cdh,059h	; 7bb0  .@...>[2.......Y
	defb 0d1h,0cdh,035h,0d1h,0fdh,0e1h,0c9h,041h,000h,000h,000h,021h,0c0h,0b0h,022h,098h	; 7bc0  ..5....A...!..".
	defb 097h,0afh,032h,025h,0b2h,032h,012h,0b3h,021h,0c8h,075h,0cdh,0d7h,0cdh,06fh,065h	; 7bd0  ..2%.2..!.u...oe
	defb 022h,013h,0b3h,0cdh,036h,0b3h,01eh,001h,0cdh,059h,0d1h,0cdh,035h,0d1h,0cdh,060h	; 7be0  "...6....Y..5..`
	defb 0c2h,0cdh,06fh,0cah,076h,0cdh,0b9h,0cch,0cdh,0c1h,0cah,03ah,06dh,0cah,032h,078h	; 7bf0  ..o.v......:m.2x
	defb 0ceh,0cdh,019h,0cbh,0cdh,060h,0c2h,03ah,06eh,0cah,032h,078h,0ceh,076h,0cdh,00ah	; 7c00  .....`.:n.2x.v..
	defb 0b1h,03ah,06ah,0c3h,0feh,003h,0cah,040h,0cah,0edh,07bh,0f7h,09ah,0c3h,042h,099h	; 7c10  .:j....@..{...B.
	defb 00eh,004h,021h,009h,00ch,011h,05fh,0cah,0cdh,066h,0cdh,076h,0cdh,0b9h,0cch,0cdh	; 7c20  ..!..._..f.v....
	defb 03fh,0cdh,0cdh,04eh,0cdh,0cdh,060h,0c2h,0edh,07bh,0f7h,09ah,0c3h,025h,0b4h,043h	; 7c30  ?..N..`..{...%.C
	defb 04fh,04eh,054h,049h,04eh,055h,041h,052h,041h,020h,02eh,02eh,0aeh,0b3h,0abh,03ah	; 7c40  ONTINUARA .....:
	defb 06ah,0c3h,03dh,0cbh,027h,05fh,016h,000h,021h,081h,0cah,019h,07eh,023h,066h,06fh	; 7c50  j.=.'_..!...~#fo
	defb 0e9h,087h,0cah,097h,0cah,0a7h,0cah,021h,00dh,00bh,011h,03dh,05fh,037h,0cdh,08fh	; 7c60  .......!...=_7..
	defb 0ceh,03eh,0ffh,032h,068h,0c3h,0c9h,021h,00ch,00ah,011h,05ah,05eh,037h,0cdh,08fh	; 7c70  .>.2h..!...Z^7..
	defb 0ceh,03eh,0ffh,032h,067h,0c3h,0c9h,021h,00fh,008h,011h,0cfh,05fh,037h,0cdh,08fh	; 7c80  .>.2g..!...._7..
	defb 0ceh,021h,00ch,00ah,011h,007h,060h,037h,0cdh,08fh,0ceh,03eh,0ffh,032h,069h,0c3h	; 7c90  .!....`7...>.2i.
	defb 0c9h,076h,03eh,001h,032h,0ceh,0b3h,0cdh,09eh,0b3h,021h,00ah,000h,0cdh,0f7h,0b4h	; 7ca0  .v>.2.....!.....
	defb 0cdh,036h,0b3h,01eh,001h,0cdh,059h,0d1h,076h,03ah,0f2h,0b3h,0a7h,0f2h,0c2h,0cah	; 7cb0  .6....Y.v:......
	defb 0cdh,035h,0d1h,076h,021h,00dh,0b3h,07eh,023h,0b6h,023h,0b6h,0cah,035h,0d1h,0cdh	; 7cc0  .5.v!..~#.#..5..
	defb 007h,0cbh,0cdh,0b1h,0b2h,021h,00ah,000h,0cdh,0f7h,0b4h,0cdh,036h,0b3h,01eh,002h	; 7cd0  .....!......6...
	defb 0cdh,059h,0d1h,076h,0c3h,0e4h,0cah,021h,00dh,0b3h,006h,003h,07eh,0d6h,010h,077h	; 7ce0  .Y.v...!....~..w
	defb 0feh,0f0h,0c0h,036h,090h,023h,010h,0f4h,0c9h,021h,002h,005h,0cdh,013h,0ceh,0cdh	; 7cf0  ...6.#...!......
	defb 01ch,0ceh,00eh,00fh,006h,01ah,03eh,007h,0cdh,0d7h,0cdh,010h,0f9h,07dh,0c6h,030h	; 7d00  ......>......}.0
	defb 06fh,024h,00dh,0c2h,024h,0cbh,0cdh,07dh,0cbh,006h,0c8h,0c5h,0ddh,021h,000h,074h	; 7d10  o$..$..}.....!.t
	defb 001h,000h,002h,0c5h,0ddh,07eh,00ah,0a7h,0cah,051h,0cbh,0ddh,035h,00ah,0c3h,06dh	; 7d20  .....~...Q..5..m
	defb 0cbh,0ddh,07eh,003h,0a7h,0cah,06dh,0cbh,0feh,0ffh,0cah,06dh,0cbh,0ddh,07eh,002h	; 7d30  ..~...m....m..~.
	defb 0feh,028h,0cah,06dh,0cbh,0feh,09fh,0cah,06dh,0cbh,0cdh,0cch,0cbh,011h,00bh,000h	; 7d40  .(.m....m.......
	defb 0ddh,019h,0c1h,00bh,078h,0b1h,0c2h,043h,0cbh,0c1h,010h,0bfh,0c9h,0ddh,021h,000h	; 7d50  ....x..C......!.
	defb 074h,001h,000h,002h,0c5h,0cdh,04ah,0cfh,0e5h,0c1h,026h,078h,02eh,064h,0cdh,0f4h	; 7d60  t.....J...&x.d..
	defb 0cbh,0cdh,04ah,0cfh,07dh,0e6h,03fh,0ddh,077h,00ah,011h,00bh,000h,0ddh,019h,0c1h	; 7d70  ..J.}.?.w.......
	defb 00bh,078h,0b1h,0c2h,084h,0cbh,0c9h,0ddh,071h,000h,0ddh,070h,001h,0ddh,073h,002h	; 7d80  .x......q..p..s.
	defb 0ddh,072h,003h,0ddh,075h,004h,0ddh,074h,005h,02ah,052h,0cch,0ddh,075h,006h,0ddh	; 7d90  .r..u..t.*R..u..
	defb 074h,007h,02ah,050h,0cch,0ddh,075h,008h,0ddh,074h,009h,0c9h,0ddh,06eh,006h,0ddh	; 7da0  t.*P..u..t...n..
	defb 066h,007h,022h,052h,0cch,0ddh,06eh,008h,0ddh,066h,009h,022h,050h,0cch,0ddh,05eh	; 7db0  f."R..n..f."P..^
	defb 002h,0ddh,056h,003h,0d5h,0ddh,04eh,000h,0ddh,046h,001h,0ddh,06eh,004h,0ddh,066h	; 7dc0  ..V...N..F..n..f
	defb 005h,0c3h,026h,0cch,011h,001h,001h,078h,094h,0d2h,000h,0cch,015h,015h,0edh,044h	; 7dd0  ..&....x.......D
	defb 047h,079h,095h,0d2h,00ah,0cch,01dh,01dh,0edh,044h,04fh,0b0h,0c8h,079h,0b8h,0e5h	; 7de0  Gy.......DO..y..
	defb 062h,06bh,022h,050h,0cch,02eh,000h,0dah,01eh,0cch,065h,06bh,048h,047h,022h,052h	; 7df0  bk"P......ekHG"R
	defb 0cch,060h,078h,0cbh,03fh,06fh,07dh,081h,0dah,02fh,0cch,0b8h,0dah,038h,0cch,090h	; 7e00  .`x.?o}../...8..
	defb 06fh,0edh,05bh,050h,0cch,0c3h,03dh,0cch,06fh,0edh,05bh,052h,0cch,0e3h,07ch,082h	; 7e10  o.[P..=.o.[R..|.
	defb 067h,07dh,083h,06fh,0c5h,0e5h,0cdh,05ch,0ceh,0e1h,0c1h,0e3h,0d1h,0c3h,0a7h,0cbh	; 7e20  g}.o...\........
	defb 000h,000h,000h,000h,021h,097h,097h,036h,0c3h,02ch,073h,02ch,072h,021h,000h,098h	; 7e30  ....!..6.,s,r!..
	defb 07ch,0edh,047h,001h,001h,001h,03eh,097h,0cdh,073h,0cfh,0edh,05eh,0fbh,0c9h,02ch	; 7e40  |.G...>..s..^..,
	defb 07dh,0e6h,007h,0c0h,024h,07dh,0d6h,008h,06fh,0c9h,0f5h,0dbh,099h,0a7h,0f2h,09dh	; 7e50  }...$}..o.......
	defb 0cch,03ah,0a0h,0cch,0eeh,001h,032h,0a0h,0cch,0cah,09dh,0cch,0c5h,0d5h,0e5h,0fdh	; 7e60  .:....2.........
	defb 0e5h,03ah,0a1h,0cch,0a7h,0cch,0bdh,0d1h,0fdh,0e1h,0e1h,0d1h,0c1h,0f1h,0fbh,0c9h	; 7e70  .:..............
	defb 001h,000h,0cdh,01ch,0cdh,021h,000h,000h,001h,000h,018h,0afh,0cdh,0d3h,0cch,021h	; 7e80  .....!.........!
	defb 000h,020h,001h,000h,018h,0afh,0cdh,0d3h,0cch,021h,000h,058h,006h,003h,04dh,059h	; 7e90  . .......!.X..MY
	defb 0f3h,07dh,0d3h,099h,07ch,0d3h,099h,07bh,0d3h,098h,01ch,00bh,078h,0b1h,0c2h,0c7h	; 7ea0  .}..|..{....x...
	defb 0cch,0fbh,0c9h,008h,0f3h,07dh,0d3h,099h,07ch,0f6h,040h,0d3h,099h,008h,06fh,07dh	; 7eb0  .....}..|.@...o}
	defb 0d3h,098h,00bh,078h,0b1h,0c2h,0dfh,0cch,0fbh,0c9h,0f3h,07bh,0d3h,099h,07ah,0f6h	; 7ec0  ...x.......{..z.
	defb 040h,0d3h,099h,000h,000h,000h,000h,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,0f7h	; 7ed0  @......~..#.x...
	defb 0cch,0fbh,0c9h,0f3h,07dh,0d3h,099h,07ch,0e6h,03fh,0d3h,099h,000h,000h,000h,000h	; 7ee0  ....}..|.?......
	defb 0dbh,098h,012h,013h,00bh,078h,0b1h,0c2h,010h,0cdh,0fbh,0c9h,076h,0f3h,00eh,099h	; 7ef0  .....x......v...
	defb 03eh,0a2h,0edh,079h,03eh,081h,0edh,079h,0afh,0edh,079h,03eh,087h,0edh,079h,0fbh	; 7f00  >..y>..y..y>..y.
	defb 0c9h,076h,0f3h,00eh,099h,03eh,0e2h,0edh,079h,03eh,081h,0edh,079h,0fbh,0c9h,00eh	; 7f10  .v...>..y>..y...
	defb 009h,079h,0cdh,041h,001h,03ch,0c2h,03fh,0cdh,00dh,0f2h,041h,0cdh,0c9h,021h,0dch	; 7f20  .y.A.<.?...A..!.
	defb 005h,076h,00eh,009h,079h,0cdh,041h,001h,03ch,0c0h,00dh,0f2h,054h,0cdh,02bh,07ch	; 7f30  .v..y.A.<...T.+|
	defb 0b5h,0c2h,051h,0cdh,0afh,0c9h,0cdh,013h,0ceh,01ah,0e6h,07fh,0d5h,0cdh,078h,0cdh	; 7f40  ..Q...........x.
	defb 0d1h,01ah,013h,0a7h,0f2h,069h,0cdh,0c9h,0e5h,06fh,026h,000h,029h,029h,029h,011h	; 7f50  .....i...o&.))).
	defb 0c0h,057h,019h,0ebh,0e1h,0f3h,07dh,0d3h,099h,07ch,0d3h,099h,006h,008h,01ah,013h	; 7f60  .W....}..|......
	defb 0d3h,098h,010h,0fah,0fbh,079h,0feh,0ffh,0cah,0c7h,0cdh,0cdh,01ch,0ceh,0cbh,079h	; 7f70  .....y.........y
	defb 0c2h,0cch,0cdh,0e5h,059h,0cbh,023h,0cbh,023h,0cbh,023h,016h,000h,021h,0ebh,0cdh	; 7f80  ....Y.#.#.#..!..
	defb 019h,0ebh,0e1h,0f3h,07dh,0d3h,099h,07ch,0d3h,099h,006h,008h,01ah,013h,0d3h,098h	; 7f90  ....}..|........
	defb 010h,0fah,0fbh,07ch,0d6h,020h,067h,07dh,0c6h,008h,06fh,0c9h,079h,0e6h,07fh,0cdh	; 7fa0  ...|. g}..o.y...
	defb 0d7h,0cdh,07ch,0d6h,020h,067h,0c9h,0f5h,0c5h,0e5h,0cdh,0f6h,0ceh,001h,008h,000h	; 7fb0  ..|. g..........
	defb 0cdh,0d3h,0cch,0e1h,0c1h,07dh,0c6h,008h,06fh,0f1h,0c9h,060h,080h,090h,0f0h,090h	; 7fc0  .....}..o..`....
	defb 080h,060h,000h,0c0h,020h,030h,0f0h,030h,020h,0c0h,000h,040h,050h,070h,0f0h,070h	; 7fd0  .`.. 0.0 ..@Pp.p
	defb 050h,040h,000h,0f0h,0f0h,0f0h,0f0h,0d0h,0d0h,0d0h,000h,060h,080h,0d0h,090h,0d0h	; 7fe0  P@.........`....
	defb 080h,060h,000h,0cbh,0f4h,0cbh,025h,0cbh,025h,0cbh,025h,0c9h,07ch,0c6h,020h,067h	; 7ff0  .`....%.%.%.|. g
