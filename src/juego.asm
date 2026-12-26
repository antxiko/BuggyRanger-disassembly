; ==========================================================================
; BUGGY RANGER - MSX (Dinamic) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x05eec


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lc9d1h:	equ 0x0c9d1
lc9e7h:	equ 0x0c9e7
lca05h:	equ 0x0ca05
lca2ah:	equ 0x0ca2a
lca40h:	equ 0x0ca40
lca5eh:	equ 0x0ca5e
lca83h:	equ 0x0ca83

; ----------------------------------------------------------------------
; DATOS dibujos_fondo: Los 72 dibujos del fondo; las medidas, en 0xD0ED
;   0x5eec..0x6d6c  (3712 bytes)

; ----------------------------------------------------------------------
; ===== LOS DIBUJOS =====
; Los del fondo son solo tinta; las figuras llevan la mascara al lado: dos bytes por cada ocho puntos, primero la tinta y luego lo que se deja
; del fondo. Todos van por columnas, de izquierda a derecha, y cada columna de abajo arriba, que es como esta el lienzo.
; ----------------------------------------------------------------------
DATA_dibujos_fondo:
	defb 000h,001h,003h,002h,03eh,056h,082h,006h,057h,05fh,0e6h,06fh,0e6h,066h,04bh,0c6h	; 5eec  ....>V..W_.o.fK.
	defb 0c2h,047h,042h,06bh,076h,053h,052h,012h,052h,01fh,057h,011h,090h,011h,01ah,00fh	; 5efc  .GBkvSR.R.W.....
	defb 000h,000h,000h,001h,002h,00ch,010h,020h,0c0h,080h,00fh,01fh,0efh,027h,0dfh,005h	; 5f0c  ....... .....'..
	defb 02fh,06fh,0f7h,0f3h,0f7h,0f3h,066h,0f3h,0e2h,011h,0b1h,01bh,011h,013h,091h,015h	; 5f1c  /o....f.........
	defb 052h,0d1h,090h,050h,0c0h,051h,0d8h,096h,010h,034h,012h,094h,0c4h,070h,030h,018h	; 5f2c  R..P.Q...4...p0.
	defb 000h,000h,000h,002h,01dh,0e0h,001h,002h,008h,000h,03dh,0c2h,02dh,002h,012h,009h	; 5f3c  ..........=.-...
	defb 006h,004h,002h,05bh,03dh,05bh,01dh,01fh,05bh,03dh,01bh,039h,03bh,07bh,07bh,07bh	; 5f4c  ...[=[..[=.9;{{{
	defb 03fh,087h,0d3h,038h,00ah,043h,031h,090h,09ch,032h,018h,088h,008h,008h,018h,078h	; 5f5c  ?..8.C1..2.....x
	defb 07ch,0e6h,000h,000h,000h,097h,0dfh,030h,08ch,050h,003h,0bfh,02bh,0b5h,04bh,085h	; 5f6c  |......0.P..+.K.
	defb 0b5h,0cah,005h,002h,004h,0bdh,0deh,09dh,09eh,09eh,0bdh,09ch,0bch,09eh,09eh,0bch	; 5f7c  ................
	defb 09eh,0bdh,01eh,01eh,03ch,03eh,03ch,0a0h,0c2h,076h,018h,09ch,033h,041h,015h,00bh	; 5f8c  ....<><..v..3A..
	defb 001h,005h,040h,0a5h,0e0h,0e0h,021h,020h,021h,031h,031h,020h,021h,030h,020h,021h	; 5f9c  ..@...! !11 !0 !
	defb 035h,02ch,010h,031h,019h,010h,011h,009h,008h,005h,007h,003h,000h,0edh,0ffh,000h	; 5fac  5,.1............
	defb 080h,000h,0efh,000h,003h,000h,000h,000h,000h,0efh,0bdh,003h,084h,003h,007h,007h	; 5fbc  ................
	defb 013h,003h,003h,007h,003h,007h,003h,017h,007h,007h,003h,002h,007h,002h,006h,007h	; 5fcc  ................
	defb 003h,003h,000h,001h,0ffh,0ffh,0ffh,000h,004h,011h,086h,007h,000h,0c6h,005h,006h	; 5fdc  ................
	defb 006h,004h,006h,00fh,054h,00dh,02ch,00ch,014h,02dh,015h,006h,017h,007h,002h,000h	; 5fec  ....T.,..-......
	defb 020h,019h,00fh,0ffh,000h,07fh,0ffh,024h,000h,000h,0efh,09ch,010h,000h,000h,000h	; 5ffc   ......$........
	defb 000h,0b6h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 600c  ................
	defb 0ffh,0ffh,0ffh,07fh,0e0h,01fh,07fh,06fh,0fdh,0ffh,000h,00ah,0eah,0ffh,06ah,000h	; 601c  .......o......j.
	defb 000h,010h,0f2h,0ffh,000h,0e3h,0bfh,09dh,0ceh,095h,011h,000h,031h,038h,072h,05fh	; 602c  ............18r_
	defb 03fh,0b9h,0f1h,060h,0c0h,0e0h,020h,0a0h,020h,0e0h,0c0h,000h,002h,0dfh,0ffh,000h	; 603c  ?..`.. . .......
	defb 000h,07fh,0c0h,07fh,00fh,00fh,008h,007h,017h,06fh,0ffh,0f7h,017h,087h,087h,0c6h	; 604c  .........o......
	defb 0a7h,087h,0c6h,087h,0deh,08fh,0b7h,0c6h,0c7h,0c7h,0e7h,0c7h,047h,0c7h,0c6h,0c7h	; 605c  ............G...
	defb 0cfh,0cfh,004h,00fh,05bh,0fdh,05eh,001h,001h,000h,003h,0c3h,002h,0c1h,0c3h,0c1h	; 606c  ....[.^.........
	defb 041h,0e5h,0c5h,043h,0e5h,043h,04bh,0e5h,0d1h,0c1h,0c3h,066h,03ch,000h,000h,000h	; 607c  A..C.CK....f<...
	defb 000h,000h,000h,000h,020h,09fh,0ffh,000h,000h,0ffh,000h,0ffh,0ebh,0ffh,000h,0ffh	; 608c  .... ...........
	defb 097h,0ffh,0ffh,0efh,0dfh,09dh,0ffh,09dh,0ebh,07bh,094h,0ffh,0f6h,07bh,06ah,0a4h	; 609c  .........{...{j.
	defb 022h,030h,060h,060h,0b0h,0ffh,090h,0ffh,0ffh,0dfh,001h,0feh,0c0h,0e3h,0ffh,03eh	; 60ac  "0``...........>
	defb 01eh,0a4h,04bh,0ffh,000h,0ffh,0bfh,0ffh,09dh,04bh,003h,01fh,03fh,01fh,0ceh,0c0h	; 60bc  ..K......K..?...
	defb 0e4h,0f8h,0fch,07fh,07fh,060h,06ah,030h,034h,01ah,00fh,000h,03ch,0a5h,0ffh,000h	; 60cc  .....`j04...<...
	defb 000h,0ffh,000h,0feh,0ffh,0fdh,009h,0f0h,0f0h,0feh,0fdh,0f0h,0f1h,0f0h,0d3h,0fch	; 60dc  ................
	defb 0d0h,052h,0b0h,0f2h,0f6h,070h,050h,030h,050h,070h,050h,050h,0b0h,0f0h,0b0h,0f1h	; 60ec  .R...pP0PpPP....
	defb 0fbh,0fdh,05ah,0f7h,0efh,0dfh,0bfh,0c0h,048h,080h,000h,0e5h,002h,0cbh,0e5h,0cbh	; 60fc  ..Z.....H.......
	defb 0e1h,0dbh,0d1h,0e1h,0c1h,0c3h,0c1h,061h,0c3h,041h,0e3h,0c1h,0c1h,00dh,000h,000h	; 610c  .......a.A......
	defb 000h,0a1h,0dfh,000h,002h,07fh,0ffh,000h,000h,0a4h,0ffh,0f5h,0deh,0fch,0c0h,000h	; 611c  ................
	defb 000h,0deh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; 612c  ................
	defb 0ffh,07fh,0ffh,0d7h,06bh,0ffh,00fh,0e3h,0ffh,0ffh,097h,02ch,0ffh,0ffh,0ffh,000h	; 613c  ....k......,....
	defb 006h,028h,0dch,07fh,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0edh,0f7h,0e3h,08dh,083h	; 614c  .(..............
	defb 087h,087h,083h,083h,0ffh,0ffh,0d7h,000h,032h,001h,060h,0f9h,000h,0ffh,0fdh,010h	; 615c  ........2.`.....
	defb 001h,08eh,0ffh,0b1h,031h,008h,021h,001h,001h,0fdh,0ebh,0f1h,010h,0e0h,0e9h,0e6h	; 616c  ....1.!.........
	defb 0e3h,0e1h,0e0h,0e1h,0e0h,0e1h,0e1h,0e0h,0e1h,0e0h,0e1h,0e1h,0e0h,0f9h,0e9h,0fdh	; 617c  ................
	defb 0f9h,0e8h,071h,0a9h,0efh,0ffh,0ffh,001h,001h,000h,035h,088h,065h,0e1h,0c1h,0f1h	; 618c  ..q.......5.e...
	defb 0e1h,0f5h,0e0h,0c1h,0f1h,0c0h,0c9h,0d1h,0cbh,0e1h,0c9h,0c8h,0c5h,080h,081h,001h	; 619c  ................
	defb 000h,00dh,0d9h,0b0h,083h,0ffh,0ffh,000h,000h,000h,0c2h,0f9h,0ffh,0d7h,0ebh,0d3h	; 61ac  ................
	defb 0d7h,0c0h,05eh,0adh,07eh,057h,0abh,056h,0bdh,0beh,07eh,0bch,07eh,07dh,07dh,07fh	; 61bc  ..^.~W.V..~.~}}.
	defb 0bdh,07eh,0fch,0beh,07eh,03fh,0feh,0deh,0e9h,05fh,0efh,0ffh,0fah,0e1h,0ceh,0b5h	; 61cc  .~..~?..._......
	defb 0adh,05eh,0bdh,07eh,0fdh,0bfh,0ffh,0ffh,07fh,0bfh,0fdh,07fh,0bfh,07eh,07eh,0fch	; 61dc  .^.~.........~~.
	defb 07eh,0fdh,074h,05fh,0f9h,075h,0abh,0beh,078h,0b0h,030h,0e0h,000h,0c4h,0f8h,01eh	; 61ec  ~.t_.u..x.0.....
	defb 00fh,007h,081h,048h,0eah,0f8h,0ffh,0fdh,0f5h,0aeh,013h,04dh,07ch,0fdh,04ah,0b5h	; 61fc  ...H.......M|.J.
	defb 067h,0ffh,0f7h,0e7h,0f7h,0ffh,0fbh,0f7h,0f7h,0f7h,0f7h,0ffh,0f5h,0e1h,0b7h,0bfh	; 620c  g...............
	defb 07ah,0f7h,0dah,034h,0b5h,043h,097h,06bh,063h,0f7h,07fh,0fbh,07bh,0fbh,0f7h,06dh	; 621c  z..4.C.kc...{..m
	defb 088h,038h,010h,0b0h,060h,030h,0b0h,030h,0e0h,060h,060h,0c0h,000h,000h,000h,020h	; 622c  .8..`0.0.``.... 
	defb 013h,000h,0c1h,0e3h,038h,01ch,00eh,087h,07fh,060h,060h,07eh,07eh,0feh,07eh,07eh	; 623c  ....8....``~~.~~
	defb 07fh,07eh,0feh,07eh,0feh,07fh,07fh,0d6h,073h,0f6h,067h,076h,076h,0d1h,0e7h,0e6h	; 624c  .~.~....s.gvv...
	defb 065h,065h,067h,0e5h,0e5h,063h,061h,062h,0a2h,045h,043h,086h,012h,043h,065h,0c5h	; 625c  eeg..cab.EC..Ce.
	defb 0a5h,072h,01ah,00fh,080h,000h,000h,000h,000h,000h,000h,000h,040h,000h,006h,008h	; 626c  .r..........@...
	defb 0c4h,030h,038h,01ch,0c7h,0ffh,0ffh,0ffh,097h,0ffh,0efh,0dbh,0f7h,0ffh,0ffh,0ffh	; 627c  .08.............
	defb 0fdh,0ffh,0fdh,09ch,0ebh,090h,0f9h,0fbh,09dh,0d9h,0ddh,0b9h,0d9h,097h,07ah,09eh	; 628c  ..............z.
	defb 0d4h,078h,0c0h,080h,03ch,0a5h,0ffh,000h,000h,0ffh,000h,07fh,0ffh,0bfh,090h,00fh	; 629c  .x..<...........
	defb 00fh,07fh,0bfh,00fh,08fh,00fh,0cbh,03fh,00bh,04ah,00dh,04fh,06fh,00eh,00ah,00ch	; 62ac  .......?.J.Oo...
	defb 00ah,00eh,00ah,00ah,00dh,00fh,00dh,08fh,0dfh,0bfh,05ah,0efh,0f7h,0fbh,0fdh,003h	; 62bc  ..........Z.....
	defb 012h,001h,000h,0a7h,040h,0d3h,0a7h,0d3h,087h,0dbh,08bh,087h,083h,0c3h,083h,086h	; 62cc  ....@...........
	defb 0c3h,082h,0c7h,083h,083h,0b0h,000h,000h,000h,085h,0fbh,000h,004h,0f9h,0ffh,000h	; 62dc  ................
	defb 000h,0ffh,000h,0ffh,0d7h,0ffh,000h,0ffh,0e9h,0ffh,0ffh,0f7h,0fbh,0b9h,0ffh,0b9h	; 62ec  ................
	defb 0d7h,0deh,029h,0ffh,06fh,0deh,056h,025h,044h,00ch,006h,006h,00dh,0ffh,009h,0ffh	; 62fc  ..).o.V%D.......
	defb 0ffh,0fbh,080h,07fh,003h,0c7h,0ffh,07ch,078h,025h,0d2h,0ffh,000h,0ffh,0fdh,0ffh	; 630c  .......|x%......
	defb 0b9h,0d2h,0c0h,0f8h,0fch,0f8h,073h,003h,027h,01fh,03fh,0feh,0feh,006h,056h,00ch	; 631c  ......s.'.?...V.
	defb 02ch,058h,0f0h,000h,040h,0fbh,0ffh,000h,000h,0feh,003h,0feh,0f0h,0f0h,010h,0e0h	; 632c  ,X..@...........
	defb 0e8h,0f6h,0ffh,0efh,0e8h,0e1h,0e1h,063h,0e5h,0e1h,063h,0e1h,07bh,0f1h,0edh,063h	; 633c  .......c..c.{..c
	defb 0e3h,0e3h,0e7h,0e3h,0e2h,0e3h,063h,0e3h,0f3h,0f3h,020h,0f0h,0dah,0bfh,07ah,080h	; 634c  ......c... ...z.
	defb 080h,000h,0c0h,0c3h,040h,083h,0c3h,083h,082h,0a7h,0a3h,0c2h,0a7h,0c2h,0d2h,0a7h	; 635c  ....@...........
	defb 08bh,083h,0c3h,066h,03ch,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,080h	; 636c  ...f<....... ...
	defb 0e0h,020h,09ch,088h,087h,024h,035h,0b4h,034h,094h,086h,0e6h,0a7h,01dh,0ach,0b6h	; 637c  . ...$5.4.......
	defb 036h,0a4h,084h,098h,0e8h,02eh,0ffh,0aah,0eeh,0aah,0abh,0aah,033h,043h,00fh,01eh	; 638c  6...........3C..
	defb 03dh,05eh,078h,03ah,074h,03ah,01fh,015h,00eh,003h,087h,0cah,0c8h,07ch,018h,088h	; 639c  =^x:t:.......|..
	defb 004h,00ch,018h,045h,0a0h,0b0h,0c0h,000h,012h,0b8h,044h,044h,028h,030h,040h,040h	; 63ac  ...E......DD(0@@
	defb 080h,000h,000h,000h,000h,000h,000h,073h,0feh,057h,041h,011h,07dh,041h,079h,079h	; 63bc  .......s.WA.}Ayy
	defb 079h,005h,040h,075h,07fh,040h,064h,00ah,06eh,04eh,05eh,048h,038h,07fh,047h,040h	; 63cc  y.@u.@d.nN^H8.G@
	defb 040h,080h,000h,0f2h,03fh,0e5h,010h,0e0h,0e7h,0e0h,063h,023h,0e3h,0f0h,0a0h,06eh	; 63dc  @...?.....c#...n
	defb 0ffh,000h,060h,003h,063h,073h,07dh,016h,0b8h,020h,0e0h,0c0h,000h,000h,082h,073h	; 63ec  ..`.cs}.. .....s
	defb 0ffh,051h,001h,050h,0bch,058h,058h,098h,058h,044h,040h,035h,07fh,040h,064h,04ah	; 63fc  .Q.P.XX.XD@5.@dJ
	defb 0aeh,0ceh,0deh,040h,016h,04eh,04eh,02eh,04eh,0d1h,067h,03eh,018h,008h,0f1h,02eh	; 640c  ...@.NN.N.g>....
	defb 044h,082h,090h,0c6h,0c6h,0c6h,0c6h,0c6h,000h,0b0h,06fh,0ffh,004h,060h,002h,062h	; 641c  D.........o..`.b
	defb 072h,07ch,010h,080h,070h,0f3h,07fh,07ah,0c1h,000h,000h,000h,0edh,0bbh,0dbh,023h	; 642c  r|..p..z.......#
	defb 09ch,0cdh,072h,0cfh,06ch,0ceh,07eh,0c3h,033h,0ffh,008h,0ffh,0f7h,04bh,05ch,010h	; 643c  ..r.l.~.3....K\.
	defb 0efh,0e7h,0a0h,046h,0eeh,0f1h,06dh,01eh,0e3h,0ffh,042h,0ffh,000h,02ah,035h,000h	; 644c  ...F..m...B..*5.
	defb 000h,001h,047h,083h,00bh,007h,007h,0fbh,0f3h,003h,007h,087h,08bh,007h,007h,00bh	; 645c  ..G.............
	defb 007h,087h,00fh,01bh,033h,067h,0c7h,08fh,01bh,033h,067h,0c7h,083h,027h,003h,0ffh	; 646c  ....3g...3g..'..
	defb 083h,003h,007h,083h,083h,07fh,03fh,003h,083h,083h,007h,083h,083h,003h,087h,083h	; 647c  ......?.........
	defb 0c7h,063h,033h,09bh,08fh,0c7h,063h,033h,09bh,08fh,007h,013h,003h,0ffh,083h,003h	; 648c  .c3...c3........
	defb 007h,083h,083h,043h,003h,003h,003h,003h,007h,003h,083h,003h,003h,0ffh,003h,003h	; 649c  ...C............
	defb 003h,003h,0ffh,003h,003h,003h,083h,087h,003h,093h,003h,0ffh,0efh,0d2h,03ah,008h	; 64ac  ..............:.
	defb 0f7h,0e7h,005h,062h,077h,08fh,0bfh,074h,0e0h,0e0h,070h,0e0h,0b7h,0ddh,0dbh,0c6h	; 64bc  ...bw..t..p.....
	defb 03ch,0bch,058h,0f0h,080h,021h,0ffh,002h,000h,000h,000h,000h,000h,0ffh,028h,010h	; 64cc  <.X..!........(.
	defb 010h,020h,0c0h,000h,000h,000h,008h,010h,0f9h,000h,0aah,055h,000h,0ffh,06bh,013h	; 64dc  . .........U..k.
	defb 011h,00bh,002h,001h,023h,043h,041h,023h,0fdh,000h,0aah,055h,034h,068h,0d0h,0a0h	; 64ec  ....#CA#...U4h..
	defb 040h,080h,000h,004h,000h,000h,004h,005h,003h,016h,00dh,05ah,0b4h,068h,0d0h,0a4h	; 64fc  @..........Z.h..
	defb 044h,080h,004h,000h,000h,005h,006h,001h,00bh,016h,02dh,05ah,0b4h,068h,0d4h,0a0h	; 650c  D.........-Z.h..
	defb 0ffh,001h,011h,003h,015h,013h,017h,00dh,05bh,0b5h,069h,0d1h,0a1h,041h,081h,011h	; 651c  ........[.i..A..
	defb 001h,011h,011h,003h,005h,013h,017h,02dh,01bh,0b5h,069h,0d1h,0a1h,041h,081h,001h	; 652c  .......-..i..A..
	defb 011h,011h,001h,001h,001h,0ffh,00bh,009h,00fh,000h,000h,000h,000h,000h,0aah,080h	; 653c  ................
	defb 0ach,090h,0fah,040h,035h,000h,0dch,01dh,0dch,01dh,0dfh,09ch,0d8h,000h,06bh,043h	; 654c  ...@5.........kC
	defb 043h,06bh,0c3h,06bh,043h,03eh,080h,0ffh,0ffh,0b4h,084h,084h,080h,000h,0cch,0cch	; 655c  Ck.kC>..........
	defb 08eh,00ch,006h,003h,003h,001h,00ch,00ch,0ach,00ch,03ch,0a0h,0e0h,080h,063h,03eh	; 656c  ..........<...c>
	defb 00ch,000h,000h,000h,000h,000h,065h,065h,060h,065h,075h,071h,03fh,000h,058h,058h	; 657c  ......ee`euq?.XX
	defb 018h,038h,060h,0c0h,000h,000h,0cbh,0ebh,0c1h,0ebh,0cbh,0c1h,0ebh,0c9h,0a8h,0a0h	; 658c  .8`.............
	defb 088h,0a0h,081h,0abh,086h,0afh,09ch,07ch,0ffh,0dfh,0afh,00fh,02ch,05ch,050h,000h	; 659c  .......|....,\P.
	defb 0ffh,0ffh,080h,0ffh,050h,094h,0e6h,0eeh,0ffh,0ffh,000h,0ffh,0e0h,0eah,0afh,0aeh	; 65ac  ....P...........
	defb 0fch,0feh,00ch,0feh,0cch,0eeh,04ch,09ch,00fh,0afh,00ch,0afh,00ch,0ach,07ah,074h	; 65bc  ......L.......zt
	defb 0f0h,0e5h,0f0h,0e5h,070h,063h,065h,0e0h,065h,065h,060h,07bh,060h,065h,058h,018h	; 65cc  ....pce.ee`{`eX.
	defb 058h,058h,018h,0f8h,018h,058h,0ebh,0c1h,0ebh,0cbh,0e1h,0cbh,0ebh,0c1h,0a8h,080h	; 65dc  XX...X..........
	defb 0a8h,088h,0a0h,088h,0a2h,088h,08ch,02ch,00ch,0dch,01ch,09ch,0bch,01ch,054h,000h	; 65ec  .......,......T.
	defb 054h,000h,052h,000h,054h,004h,0e6h,0efh,0e6h,0eeh,0f6h,0feh,0f6h,0feh,0aeh,00ch	; 65fc  T.R.T...........
	defb 0afh,0aeh,00dh,0aeh,0afh,00ch,00ch,04ch,02ch,00ch,02ch,00ch,02ch,00ch,070h,062h	; 660c  .......L,.,.,.pb
	defb 079h,070h,069h,070h,079h,060h,060h,065h,065h,060h,065h,065h,060h,065h,018h,0b8h	; 661c  ypipy``ee`ee`e..
	defb 0b8h,018h,058h,078h,018h,078h,035h,020h,035h,035h,020h,021h,01fh,000h,054h,015h	; 662c  ..Xx.x5 55 !..T.
	defb 0d0h,053h,01bh,0f6h,0fch,000h,080h,080h,080h,080h,000h,000h,000h,000h,01dh,01ch	; 663c  .S..............
	defb 01fh,003h,003h,003h,001h,001h,058h,008h,0f8h,0b8h,0a0h,0e0h,0c0h,0c0h,02ah,07fh	; 664c  ......X.......*.
	defb 0ffh,080h,07fh,03eh,020h,035h,0dbh,0ffh,0ffh,000h,0ffh,04dh,018h,053h,0b8h,07eh	; 665c  ...> 5.....M.S.~
	defb 0ffh,066h,0c7h,087h,0feh,0ffh,0f0h,0fbh,0ffh,004h,0ffh,0fch,0f5h,0f5h,001h,0ffh	; 666c  .f..............
	defb 0ffh,001h,0ffh,001h,055h,057h,000h,0c0h,0e0h,020h,0c0h,000h,000h,000h,030h,02ah	; 667c  ....UW... ....0*
	defb 02ah,020h,02ah,02ah,020h,02ah,00ch,0a8h,0aah,008h,0a8h,0ach,008h,06ch,098h,098h	; 668c  * ** *.......l..
	defb 098h,098h,098h,098h,098h,098h,0f6h,0f6h,0f0h,0f9h,0f1h,0f0h,0f5h,0f5h,001h,003h	; 669c  ................
	defb 001h,055h,057h,001h,057h,055h,0e4h,0ffh,0eah,0bfh,0e4h,0ffh,0ech,0ffh,0b0h,0f0h	; 66ac  .UW.WU..........
	defb 0b0h,0f0h,0b0h,0b0h,0b0h,0f0h,000h,012h,0ffh,020h,000h,000h,000h,000h,020h,020h	; 66bc  ......... ....  
	defb 000h,020h,028h,008h,021h,036h,008h,041h,0ffh,030h,010h,010h,010h,010h,082h,010h	; 66cc  . (.!6.A.0......
	defb 011h,000h,090h,090h,080h,070h,021h,004h,0ffh,024h,025h,020h,024h,00ch,020h,000h	; 66dc  .....p!..$% $. .
	defb 0c0h,000h,000h,000h,000h,000h,010h,0c2h,0ffh,080h,080h,000h,000h,000h,000h,000h	; 66ec  ................
	defb 000h,000h,000h,000h,000h,000h,080h,079h,0ffh,020h,020h,020h,02ah,020h,002h,008h	; 66fc  .......y.   * ..
	defb 000h,00fh,000h,001h,001h,001h,000h,062h,0ffh,081h,091h,080h,081h,080h,0a9h,080h	; 670c  .......b........
	defb 0a8h,000h,001h,06dh,000h,0d7h,000h,010h,0ffh,001h,081h,008h,080h,009h,088h,090h	; 671c  ...m............
	defb 051h,020h,029h,001h,005h,002h,000h,042h,0b6h,000h,002h,002h,000h,000h,000h,002h	; 672c  Q )....B........
	defb 002h,000h,003h,000h,000h,000h,000h,042h,0efh,009h,000h,048h,001h,048h,008h,040h	; 673c  .......B...H.H.@
	defb 009h,029h,052h,0cch,080h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,093h	; 674c  .)R.............
	defb 080h,090h,010h,001h,001h,001h,091h,080h,0f8h,0fch,00eh,0e7h,013h,009h,004h,002h	; 675c  ................
	defb 001h,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 676c  ................
	defb 0fch,090h,014h,0fch,00ch,00ch,09ch,08ch,05ch,0bch,09ch,00ch,094h,0c0h,0e0h,070h	; 677c  ........\......p
	defb 038h,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,012h	; 678c  8...............
	defb 000h,000h,002h,010h,000h,010h,010h,010h,000h,000h,010h,000h,000h,000h,000h,000h	; 679c  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0fbh,0fbh,0fbh,0fbh,0fbh,0fah,0fbh,0fbh,0fah,09bh	; 67ac  ................
	defb 01bh,09bh,08bh,00ah,00bh,00bh,09ah,01ah,08bh,092h,01ah,00fh,08bh,00fh,00fh,000h	; 67bc  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 67cc  ................
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0aah,0aah,0ffh,0aah,0aah,0ffh,0ffh,0ffh,0ffh,000h	; 67dc  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh	; 67ec  ................
	defb 0fdh,0fdh,0fdh,00dh,0fdh,0fdh,0adh,0adh,0fdh,0adh,0adh,0fdh,0fdh,0ffh,0ffh,000h	; 67fc  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; 680c  ................
	defb 03fh,009h,028h,03fh,030h,030h,039h,031h,03ah,03dh,039h,030h,029h,003h,007h,00eh	; 681c  ?.(?0091:=90)...
	defb 01ch,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c9h	; 682c  ................
	defb 001h,009h,008h,080h,080h,080h,089h,001h,01fh,03fh,070h,0e7h,0c8h,090h,020h,040h	; 683c  .........?p... @
	defb 080h,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,092h	; 684c  ................
	defb 010h,090h,082h,000h,000h,000h,090h,010h,0ffh,0ffh,002h,0ffh,080h,000h,000h,000h	; 685c  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ddh,028h,034h,02fh,03fh,035h,000h,000h,0eeh,011h	; 686c  .......(4/?5....
	defb 0ebh,000h,008h,08ch,04ah,039h,06fh,030h,070h,0f0h,0f1h,0f5h,000h,000h,065h,010h	; 687c  ....J9o0p.....e.
	defb 0aeh,000h,042h,063h,052h,0ceh,067h,00ah,001h,000h,0ceh,0deh,000h,000h,033h,088h	; 688c  ..BcR.g.......3.
	defb 077h,000h,010h,018h,094h,073h,01bh,019h,018h,07fh,05ah,018h,01dh,00fh,070h,0e0h	; 689c  w....s....Z...p.
	defb 0c0h,0f0h,0d0h,0c0h,0c0h,080h,085h,08dh,085h,0ffh,07eh,08dh,085h,0ffh,015h,07fh	; 68ac  ..........~.....
	defb 014h,014h,015h,07fh,014h,016h,058h,0feh,018h,0b8h,05ch,0feh,018h,0b8h,085h,08dh	; 68bc  ......X...\.....
	defb 085h,08dh,085h,08dh,085h,08dh,080h,0ach,080h,0aah,080h,0b5h,080h,07fh,019h,0d9h	; 68cc  ................
	defb 019h,0d9h,016h,05ch,018h,0f8h,098h,09bh,098h,09bh,068h,03ah,018h,01fh,001h,035h	; 68dc  ...\......h:...5
	defb 001h,055h,001h,0adh,001h,0feh,0dah,0dah,060h,03fh,000h,000h,000h,000h,0adh,0a6h	; 68ec  .U......`?......
	defb 07ch,0f0h,082h,0a9h,080h,0aah,049h,009h,0b9h,019h,099h,049h,009h,0d9h,0cch,0f0h	; 68fc  |.....I....I....
	defb 000h,000h,000h,000h,000h,000h,033h,00fh,000h,000h,000h,000h,000h,000h,092h,090h	; 690c  ......3.........
	defb 09dh,098h,099h,092h,090h,09bh,0b5h,065h,03eh,00fh,041h,095h,001h,055h,05bh,05bh	; 691c  .......e>.A..U[[
	defb 006h,0fch,000h,000h,000h,000h,0c0h,0eah,0cah,0e0h,0cah,0eah,0c0h,0cah,004h,0a6h	; 692c  ................
	defb 0a6h,004h,0a4h,0a6h,004h,0a4h,028h,009h,0d9h,009h,099h,0b9h,019h,099h,09bh,089h	; 693c  ......(.........
	defb 08bh,059h,08bh,059h,08bh,05ah,0d9h,091h,0d1h,09ah,0d1h,09ah,0d1h,05ah,014h,090h	; 694c  .Y.Y.Z.......Z..
	defb 09bh,090h,099h,09dh,098h,099h,020h,065h,065h,020h,025h,065h,020h,025h,003h,057h	; 695c  ...... ee %e %.W
	defb 053h,007h,053h,057h,003h,053h,05dh,03fh,03fh,03fh,000h,0ffh,0ffh,000h,0b7h,000h	; 696c  S.SW.S]???......
	defb 0b5h,000h,0bdh,046h,027h,01eh,002h,006h,002h,003h,000h,000h,000h,02fh,0b4h,0b4h	; 697c  ...F'......../..
	defb 0f4h,005h,0fdh,0fch,004h,037h,005h,0d7h,004h,0efh,031h,039h,0f7h,094h,0d4h,094h	; 698c  .....7....19....
	defb 094h,014h,01ch,000h,07fh,058h,078h,000h,04ah,0ceh,000h,000h,0dfh,0ceh,0fbh,000h	; 699c  .....Xx.J.......
	defb 0eeh,08ch,04ah,039h,030h,030h,030h,000h,000h,000h,000h,0e8h,0b8h,0a6h,0e9h,0afh	; 69ac  ..J9000.........
	defb 0afh,0afh,0efh,021h,028h,028h,020h,020h,021h,020h,020h,020h,0c0h,020h,020h,0c0h	; 69bc  ...!((  !   .  .
	defb 028h,021h,040h,0d0h,083h,0ffh,0ffh,0f0h,047h,0ffh,006h,000h,000h,080h,061h,0d8h	; 69cc  (!@.....G.....a.
	defb 0deh,0ddh,0dfh,05fh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,07dh,07dh,071h,001h	; 69dc  ..._]]]]]]]]}}q.
	defb 012h,004h,05eh,0ffh,0f9h,087h,07ch,0e0h,000h,060h,000h,000h,001h,086h,01ah,07ah	; 69ec  ..^...|..`.....z
	defb 0b2h,0b2h,0b2h,0b2h,0b2h,0b2h,0b2h,0b2h,0b2h,0b2h,0b2h,0bah,0beh,08eh,080h,048h	; 69fc  ...............H
	defb 020h,07ah,0ffh,09fh,0e1h,03eh,007h,000h,017h,01dh,065h,097h,085h,015h,095h,017h	; 6a0c   z...>....e.....
	defb 004h,014h,014h,004h,004h,084h,004h,004h,004h,000h,084h,094h,000h,014h,084h,002h	; 6a1c  ................
	defb 00bh,0c1h,0ffh,0ffh,00fh,0e2h,0ffh,0ffh,0fdh,07fh,03fh,01fh,00fh,007h,003h,001h	; 6a2c  ..........?.....
	defb 000h,000h,000h,000h,000h,000h,0ffh,036h,0ffh,048h,0fch,0a8h,0f9h,0d4h,0fch,0fah	; 6a3c  .......6.H......
	defb 076h,03dh,01fh,001h,000h,0ffh,000h,00fh,000h,0ffh,000h,0cfh,000h,0e6h,004h,096h	; 6a4c  v=..............
	defb 000h,0ffh,0f6h,040h,0ffh,004h,0ffh,000h,05eh,040h,039h,002h,0e4h,008h,0d0h,020h	; 6a5c  ...@....^@9.... 
	defb 0c0h,000h,000h,0ffh,00fh,09fh,03fh,07fh,0ffh,000h,000h,000h,000h,000h,000h,000h	; 6a6c  ......?.........
	defb 000h,000h,0aah,0aah,055h,0ffh,000h,000h,000h,0ffh,09ah,08bh,09ah,08bh,09ah,08bh	; 6a7c  ....U...........
	defb 09ah,08bh,09ah,08bh,09eh,08fh,09ah,053h,088h,0fbh,010h,07fh,04ah,050h,05ah,07fh	; 6a8c  .......S....JPZ.
	defb 010h,000h,020h,0f8h,09ch,0bch,09ch,0f8h,020h,000h,0feh,03ch,0dch,01bh,0d8h,018h	; 6a9c  .. ..... ..<....
	defb 0d8h,019h,0deh,019h,0dbh,0feh,09ch,01fh,03fh,02dh,068h,068h,024h,026h,0ffh,07fh	; 6aac  ........?-hh$&..
	defb 000h,000h,0efh,076h,066h,067h,0e6h,07eh,06fh,0c3h,07ch,0abh,015h,002h,00fh,0ffh	; 6abc  ...vfg.~o.|.....
	defb 0ffh,055h,003h,003h,002h,006h,005h,08bh,07ch,028h,07fh,07fh,077h,0b7h,037h,035h	; 6acc  .U......|(..w.75
	defb 035h,0f5h,0f5h,035h,0b5h,0f5h,0f5h,0f5h,0fdh,06dh,025h,025h,045h,0f5h,0dbh,0f7h	; 6adc  5..5.....m%%E...
	defb 00eh,000h,003h,0fch,0fch,0f8h,0f8h,040h,040h,020h,020h,010h,00ch,003h,000h,000h	; 6aec  .......@@  .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,002h,001h,001h,009h	; 6afc  ................
	defb 039h,07ah,072h,006h,01fh,0ebh,005h,002h,001h,000h,000h,000h,000h,000h,000h,000h	; 6b0c  9zr.............
	defb 000h,000h,000h,007h,006h,006h,006h,007h,006h,006h,007h,006h,006h,086h,0c6h,0efh	; 6b1c  ................
	defb 070h,0a0h,040h,000h,040h,040h,040h,021h,020h,010h,007h,080h,080h,080h,080h,080h	; 6b2c  p.@.@@@! .......
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0c0h,020h,020h,010h,010h,050h,0d0h,0a0h	; 6b3c  .........  ..P..
	defb 020h,040h,080h,000h,0c0h,0bfh,0a0h,0a0h,0ffh,0e0h,0bfh,0ffh,0c0h,0dfh,0dfh,0dfh	; 6b4c   @..............
	defb 0dfh,0cfh,0d7h,0dbh,0c1h,0ffh,0ffh,080h,0ffh,0dfh,0cfh,0c0h,0efh,0c0h,0ffh,0ffh	; 6b5c  ................
	defb 080h,080h,040h,0ffh,0ffh,07eh,07eh,07eh,0ffh,07eh,0ffh,0ffh,000h,0e7h,0e7h,0e7h	; 6b6c  ..@..~~~.~......
	defb 000h,081h,0c3h,0e7h,0e7h,0ffh,0ffh,0ffh,0ffh,0e7h,0c3h,000h,0aeh,000h,0ffh,0ffh	; 6b7c  ................
	defb 000h,000h,000h,0ffh,001h,0fdh,00dh,00dh,0fdh,00fh,0fdh,0ffh,003h,0fbh,0fbh,0fbh	; 6b8c  ................
	defb 0fbh,0f3h,0ebh,0dbh,083h,0ffh,0ffh,001h,0ffh,0fbh,0f3h,003h,0f7h,003h,0ffh,0ffh	; 6b9c  ................
	defb 001h,001h,002h,0ffh,08fh,08eh,08bh,0a7h,0c7h,043h,063h,071h,038h,038h,018h,00fh	; 6bac  .........Ccq88..
	defb 007h,003h,000h,000h,0dfh,0ffh,0ffh,0feh,0ffh,0ffh,0fdh,0ffh,0ffh,07bh,01fh,007h	; 6bbc  .............{..
	defb 080h,0c8h,0f0h,01fh,0fbh,0ffh,0ffh,07fh,0ffh,0ffh,0bfh,0ffh,0ffh,0deh,0f8h,0e0h	; 6bcc  ................
	defb 001h,013h,00fh,0f8h,0f1h,071h,0d1h,0e5h,0e3h,0c2h,0c6h,08eh,01ch,01ch,018h,0f0h	; 6bdc  .....q..........
	defb 0e0h,0c0h,000h,000h,080h,07fh,069h,07eh,062h,0a2h,0a3h,0b1h,0a1h,0b1h,0a9h,0b1h	; 6bec  ......i~b.......
	defb 0a1h,0b1h,0b1h,0b9h,059h,059h,059h,059h,050h,0b1h,0b1h,0a1h,0a9h,0a1h,0a9h,0b5h	; 6bfc  ....YYYYP.......
	defb 0b9h,051h,0a5h,0abh,076h,07ah,046h,039h,047h,038h,000h,0ffh,0c9h,0d3h,043h,047h	; 6c0c  .Q..vzF9G8....CG
	defb 05fh,05bh,05bh,059h,053h,05bh,059h,05ah,072h,05ah,052h,052h,050h,050h,0d2h,05ah	; 6c1c  _[[YS[YZrZRRPP.Z
	defb 05ah,052h,052h,052h,052h,052h,052h,052h,052h,05eh,046h,042h,0d3h,048h,0ffh,000h	; 6c2c  ZRRRRRRRR^FB.H..
	defb 000h,0ffh,0c8h,0ffh,062h,0b6h,02bh,0ffh,0dch,0eeh,077h,03bh,0ffh,064h,02ch,014h	; 6c3c  ....b.+...w;.d,.
	defb 04ch,054h,044h,044h,046h,006h,044h,064h,066h,066h,044h,064h,064h,066h,046h,066h	; 6c4c  LTDDF.DdffDddfFf
	defb 0c6h,0e6h,0ffh,064h,0ffh,000h,000h,0ffh,009h,0ffh,04ch,04ch,044h,0ffh,000h,0fbh	; 6c5c  ...d......LLD...
	defb 05dh,080h,0ffh,06ah,054h,064h,050h,024h,04ah,005h,042h,024h,044h,040h,040h,064h	; 6c6c  ]..jTdP$J.B$D@@d
	defb 04ch,044h,044h,064h,064h,074h,06ch,07eh,0dfh,007h,0ffh,000h,000h,0ffh,0c8h,0ffh	; 6c7c  LDDddtl~........
	defb 0b3h,0d5h,0a5h,0feh,007h,054h,0e6h,004h,0feh,0fch,0d2h,090h,082h,014h,00eh,016h	; 6c8c  .....T..........
	defb 00eh,044h,050h,054h,010h,090h,090h,090h,090h,0d0h,0d8h,0d0h,0d8h,0f9h,0ffh,083h	; 6c9c  .DPT............
	defb 07dh,0c6h,000h,0ffh,010h,0ffh,0ffh,0ffh,07eh,09dh,05eh,035h,016h,00dh,022h,004h	; 6cac  }.......~.^5..".
	defb 045h,064h,064h,044h,044h,044h,004h,004h,084h,0c0h,0c0h,080h,088h,08ch,08ch,0c8h	; 6cbc  EddDDD..........
	defb 088h,088h,0c8h,0cch,0ffh,038h,0ffh,000h,000h,0ffh,013h,0ffh,0ffh,0ffh,07dh,09ch	; 6ccc  .....8........}.
	defb 05fh,035h,016h,00dh,020h,006h,044h,064h,066h,045h,046h,046h,004h,004h,084h,0c2h	; 6cdc  _5.. .DdfEFF....
	defb 0c2h,082h,088h,08ch,08eh,0cah,08bh,08bh,0cbh,0ceh,0ffh,038h,0ffh,000h,000h,0ffh	; 6cec  ...........8....
	defb 004h,0ffh,0bdh,0ffh,0ebh,0bah,07dh,0dah,0d5h,04eh,053h,045h,082h,041h,08ah,071h	; 6cfc  ......}..NSE.A.q
	defb 0aah,031h,062h,011h,062h,041h,042h,0c2h,0c2h,0c0h,040h,040h,052h,053h,0dah,0fbh	; 6d0c  .1b.bAB...@@RS..
	defb 0ffh,000h,0ffh,000h,000h,0ffh,05eh,0ffh,0ffh,0fbh,0afh,0cdh,0ebh,0a5h,06bh,0d7h	; 6d1c  ......^.......k.
	defb 06dh,0f3h,0e9h,05ah,0bbh,0d8h,0aah,04bh,0abh,04bh,0e9h,059h,069h,059h,069h,059h	; 6d2c  m..Z...K.K.YiYiY
	defb 069h,06fh,04ch,04dh,0edh,07fh,0ffh,002h,0ffh,000h,001h,0feh,066h,0eah,0e6h,0bah	; 6d3c  ioLM........f...
	defb 0fah,0fah,0beh,0bah,0fah,05ah,0dah,07ah,07ah,05ah,03eh,05dh,05dh,05dh,04dh,04dh	; 6d4c  .....Z.zzZ>]]]MM
	defb 04dh,04eh,04ah,05ah,04ah,05ah,05ah,07ah,07ah,07ah,072h,062h,0eeh,019h,0fdh,002h	; 6d5c  MNJZJZZzzzrb....

; ----------------------------------------------------------------------
; DATOS figuras: Las 99 figuras con su mascara; las medidas, en 0xCF61
;   0x6d6c..0x9f66  (12794 bytes)
DATA_figuras:
	defb 000h,0ffh	; 6d6c
	defb 000h,0ffh	; 6d6e
	defb 000h,0ffh	; 6d70
	defb 000h,0ffh	; 6d72
	defb 000h,0ffh	; 6d74
	defb 000h,0ffh	; 6d76
	defb 000h,0ffh	; 6d78
	defb 001h,0feh	; 6d7a
	defb 001h,0feh	; 6d7c
	defb 001h,0feh	; 6d7e
	defb 001h,0feh	; 6d80
	defb 001h,0feh	; 6d82
	defb 001h,0feh	; 6d84
	defb 001h,0feh	; 6d86
	defb 000h,0ffh	; 6d88
	defb 000h,0ffh	; 6d8a
	defb 000h,0ffh	; 6d8c
	defb 000h,0ffh	; 6d8e
	defb 000h,0ffh	; 6d90
	defb 000h,0ffh	; 6d92
	defb 000h,0ffh	; 6d94
	defb 00fh,0f0h	; 6d96
	defb 038h,0c0h	; 6d98
	defb 060h,080h	; 6d9a
	defb 0c0h,000h	; 6d9c
	defb 080h,000h	; 6d9e
	defb 080h,000h	; 6da0
	defb 02ah,000h	; 6da2
	defb 055h,000h	; 6da4
	defb 0ffh,000h	; 6da6
	defb 020h,000h	; 6da8
	defb 020h,000h	; 6daa
	defb 090h,000h	; 6dac
	defb 088h,000h	; 6dae
	defb 0c7h,000h	; 6db0
	defb 063h,080h	; 6db2
	defb 039h,0c0h	; 6db4
	defb 00fh,0f0h	; 6db6
	defb 000h,0ffh	; 6db8
	defb 000h,0ffh	; 6dba
	defb 0e0h,01fh	; 6dbc
	defb 038h,007h	; 6dbe
	defb 00ch,003h	; 6dc0
	defb 006h,001h	; 6dc2
	defb 002h,001h	; 6dc4
	defb 003h,000h	; 6dc6
	defb 0a9h,000h	; 6dc8
	defb 055h,000h	; 6dca
	defb 0ffh,000h	; 6dcc
	defb 009h,000h	; 6dce
	defb 009h,000h	; 6dd0
	defb 012h,000h	; 6dd2
	defb 022h,000h	; 6dd4
	defb 0c5h,000h	; 6dd6
	defb 08fh,000h	; 6dd8
	defb 0b8h,007h	; 6dda
	defb 0e0h,01fh	; 6ddc
	defb 000h,0ffh	; 6dde
	defb 000h,0ffh	; 6de0
	defb 000h,0ffh	; 6de2
	defb 000h,0ffh	; 6de4
	defb 000h,0ffh	; 6de6
	defb 000h,0ffh	; 6de8
	defb 000h,0ffh	; 6dea
	defb 000h,0ffh	; 6dec
	defb 000h,0ffh	; 6dee
	defb 000h,0ffh	; 6df0
	defb 0f0h,00fh	; 6df2
	defb 01eh,001h	; 6df4
	defb 002h,001h	; 6df6
	defb 00ah,001h	; 6df8
	defb 03eh,001h	; 6dfa
	defb 0e0h,01fh	; 6dfc
	defb 000h,0ffh	; 6dfe
	defb 000h,0ffh	; 6e00
	defb 000h,0ffh	; 6e02
	defb 000h,0ffh	; 6e04
	defb 000h,0ffh	; 6e06
	defb 000h,0ffh	; 6e08
	defb 000h,0ffh	; 6e0a
	defb 000h,0ffh	; 6e0c
	defb 000h,0ffh	; 6e0e
	defb 000h,0ffh	; 6e10
	defb 001h,0feh	; 6e12
	defb 001h,0feh	; 6e14
	defb 001h,0feh	; 6e16
	defb 001h,0feh	; 6e18
	defb 001h,0feh	; 6e1a
	defb 001h,0feh	; 6e1c
	defb 001h,0feh	; 6e1e
	defb 000h,0ffh	; 6e20
	defb 000h,0ffh	; 6e22
	defb 000h,0ffh	; 6e24
	defb 000h,0ffh	; 6e26
	defb 000h,0ffh	; 6e28
	defb 000h,0ffh	; 6e2a
	defb 000h,0ffh	; 6e2c
	defb 000h,0ffh	; 6e2e
	defb 000h,0ffh	; 6e30
	defb 000h,0ffh	; 6e32
	defb 000h,0ffh	; 6e34
	defb 000h,0ffh	; 6e36
	defb 00fh,0f0h	; 6e38
	defb 038h,0c0h	; 6e3a
	defb 065h,080h	; 6e3c
	defb 0cfh,000h	; 6e3e
	defb 090h,000h	; 6e40
	defb 090h,000h	; 6e42
	defb 008h,000h	; 6e44
	defb 044h,000h	; 6e46
	defb 042h,000h	; 6e48
	defb 021h,000h	; 6e4a
	defb 021h,000h	; 6e4c
	defb 093h,000h	; 6e4e
	defb 08fh,000h	; 6e50
	defb 0c6h,000h	; 6e52
	defb 061h,080h	; 6e54
	defb 038h,0c0h	; 6e56
	defb 00fh,0f0h	; 6e58
	defb 000h,0ffh	; 6e5a
	defb 000h,0ffh	; 6e5c
	defb 000h,0ffh	; 6e5e
	defb 000h,0ffh	; 6e60
	defb 000h,0ffh	; 6e62
	defb 000h,0ffh	; 6e64
	defb 000h,0ffh	; 6e66
	defb 0e0h,01fh	; 6e68
	defb 038h,007h	; 6e6a
	defb 04ch,003h	; 6e6c
	defb 0e6h,001h	; 6e6e
	defb 072h,001h	; 6e70
	defb 01bh,000h	; 6e72
	defb 009h,000h	; 6e74
	defb 005h,000h	; 6e76
	defb 005h,000h	; 6e78
	defb 081h,000h	; 6e7a
	defb 0e1h,000h	; 6e7c
	defb 09fh,000h	; 6e7e
	defb 003h,000h	; 6e80
	defb 005h,000h	; 6e82
	defb 0c9h,000h	; 6e84
	defb 030h,000h	; 6e86
	defb 0fch,000h	; 6e88
	defb 006h,0f8h	; 6e8a
	defb 003h,0fch	; 6e8c
	defb 001h,0feh	; 6e8e
	defb 000h,0ffh	; 6e90
	defb 000h,0ffh	; 6e92
	defb 000h,0ffh	; 6e94
	defb 000h,0ffh	; 6e96
	defb 000h,0ffh	; 6e98
	defb 000h,0ffh	; 6e9a
	defb 000h,0ffh	; 6e9c
	defb 000h,0ffh	; 6e9e
	defb 000h,0ffh	; 6ea0
	defb 000h,0ffh	; 6ea2
	defb 000h,0ffh	; 6ea4
	defb 000h,0ffh	; 6ea6
	defb 000h,0ffh	; 6ea8
	defb 000h,0ffh	; 6eaa
	defb 000h,0ffh	; 6eac
	defb 000h,0ffh	; 6eae
	defb 000h,0ffh	; 6eb0
	defb 000h,0ffh	; 6eb2
	defb 080h,07fh	; 6eb4
	defb 0c0h,03fh	; 6eb6
	defb 060h,01fh	; 6eb8
	defb 030h,00fh	; 6eba
	defb 010h,00fh	; 6ebc
	defb 098h,007h	; 6ebe
	defb 0e8h,007h	; 6ec0
	defb 038h,0c7h	; 6ec2
	defb 000h,0ffh	; 6ec4
	defb 000h,0ffh	; 6ec6
	defb 000h,0ffh	; 6ec8
	defb 000h,0ffh	; 6eca
	defb 000h,0ffh	; 6ecc
	defb 000h,0ffh	; 6ece
	defb 000h,0ffh	; 6ed0
	defb 001h,0feh	; 6ed2
	defb 001h,0feh	; 6ed4
	defb 001h,0feh	; 6ed6
	defb 001h,0feh	; 6ed8
	defb 001h,0feh	; 6eda
	defb 001h,0feh	; 6edc
	defb 001h,0feh	; 6ede
	defb 000h,0ffh	; 6ee0
	defb 000h,0ffh	; 6ee2
	defb 000h,0ffh	; 6ee4
	defb 000h,0ffh	; 6ee6
	defb 000h,0ffh	; 6ee8
	defb 000h,0ffh	; 6eea
	defb 000h,0ffh	; 6eec
	defb 000h,0ffh	; 6eee
	defb 000h,0ffh	; 6ef0
	defb 000h,0ffh	; 6ef2
	defb 000h,0ffh	; 6ef4
	defb 000h,0ffh	; 6ef6
	defb 000h,0ffh	; 6ef8
	defb 000h,0ffh	; 6efa
	defb 00fh,0f0h	; 6efc
	defb 038h,0c0h	; 6efe
	defb 064h,080h	; 6f00
	defb 0c8h,000h	; 6f02
	defb 098h,000h	; 6f04
	defb 090h,000h	; 6f06
	defb 010h,000h	; 6f08
	defb 011h,000h	; 6f0a
	defb 011h,000h	; 6f0c
	defb 01fh,000h	; 6f0e
	defb 01fh,000h	; 6f10
	defb 098h,000h	; 6f12
	defb 088h,000h	; 6f14
	defb 0cch,000h	; 6f16
	defb 064h,080h	; 6f18
	defb 038h,0c0h	; 6f1a
	defb 00fh,0f0h	; 6f1c
	defb 00bh,0f0h	; 6f1e
	defb 00ch,0f0h	; 6f20
	defb 004h,0f8h	; 6f22
	defb 004h,0f8h	; 6f24
	defb 004h,0f8h	; 6f26
	defb 006h,0f8h	; 6f28
	defb 003h,0fch	; 6f2a
	defb 000h,0ffh	; 6f2c
	defb 000h,0ffh	; 6f2e
	defb 0e0h,01fh	; 6f30
	defb 038h,007h	; 6f32
	defb 04ch,003h	; 6f34
	defb 026h,001h	; 6f36
	defb 032h,001h	; 6f38
	defb 013h,000h	; 6f3a
	defb 011h,000h	; 6f3c
	defb 011h,000h	; 6f3e
	defb 011h,000h	; 6f40
	defb 0f1h,000h	; 6f42
	defb 0f1h,000h	; 6f44
	defb 033h,000h	; 6f46
	defb 022h,001h	; 6f48
	defb 066h,001h	; 6f4a
	defb 04ch,003h	; 6f4c
	defb 038h,007h	; 6f4e
	defb 0e0h,01fh	; 6f50
	defb 020h,01fh	; 6f52
	defb 060h,01fh	; 6f54
	defb 040h,03fh	; 6f56
	defb 040h,03fh	; 6f58
	defb 040h,03fh	; 6f5a
	defb 0c0h,03fh	; 6f5c
	defb 080h,07fh	; 6f5e
	defb 000h,0ffh	; 6f60
	defb 000h,0ffh	; 6f62
	defb 000h,0ffh	; 6f64
	defb 000h,0ffh	; 6f66
	defb 000h,0ffh	; 6f68
	defb 000h,0ffh	; 6f6a
	defb 000h,0ffh	; 6f6c
	defb 001h,0feh	; 6f6e
	defb 001h,0feh	; 6f70
	defb 001h,0feh	; 6f72
	defb 001h,0feh	; 6f74
	defb 001h,0feh	; 6f76
	defb 001h,0feh	; 6f78
	defb 000h,0ffh	; 6f7a
	defb 000h,0ffh	; 6f7c
	defb 001h,0feh	; 6f7e
	defb 002h,0fch	; 6f80
	defb 004h,0f8h	; 6f82
	defb 008h,0f0h	; 6f84
	defb 011h,0e0h	; 6f86
	defb 012h,0e1h	; 6f88
	defb 00ch,0f3h	; 6f8a
	defb 000h,0ffh	; 6f8c
	defb 000h,0ffh	; 6f8e
	defb 00fh,0f0h	; 6f90
	defb 038h,0c0h	; 6f92
	defb 060h,080h	; 6f94
	defb 0c5h,000h	; 6f96
	defb 09ah,000h	; 6f98
	defb 0afh,000h	; 6f9a
	defb 038h,000h	; 6f9c
	defb 040h,000h	; 6f9e
	defb 000h,000h	; 6fa0
	defb 000h,000h	; 6fa2
	defb 000h,000h	; 6fa4
	defb 080h,000h	; 6fa6
	defb 0b3h,000h	; 6fa8
	defb 0cfh,000h	; 6faa
	defb 061h,000h	; 6fac
	defb 038h,000h	; 6fae
	defb 04fh,030h	; 6fb0
	defb 080h,07fh	; 6fb2
	defb 000h,0ffh	; 6fb4
	defb 000h,0ffh	; 6fb6
	defb 000h,0ffh	; 6fb8
	defb 000h,0ffh	; 6fba
	defb 0e0h,01fh	; 6fbc
	defb 038h,007h	; 6fbe
	defb 00ch,003h	; 6fc0
	defb 046h,001h	; 6fc2
	defb 0b2h,001h	; 6fc4
	defb 0ebh,000h	; 6fc6
	defb 03dh,000h	; 6fc8
	defb 025h,000h	; 6fca
	defb 021h,000h	; 6fcc
	defb 041h,000h	; 6fce
	defb 041h,000h	; 6fd0
	defb 083h,000h	; 6fd2
	defb 002h,001h	; 6fd4
	defb 086h,001h	; 6fd6
	defb 0cch,003h	; 6fd8
	defb 0b8h,007h	; 6fda
	defb 0e0h,01fh	; 6fdc
	defb 000h,0ffh	; 6fde
	defb 000h,0ffh	; 6fe0
	defb 000h,0ffh	; 6fe2
	defb 000h,0ffh	; 6fe4
	defb 000h,0ffh	; 6fe6
	defb 000h,0ffh	; 6fe8
	defb 000h,0ffh	; 6fea
	defb 000h,0ffh	; 6fec
	defb 000h,0ffh	; 6fee
	defb 000h,0ffh	; 6ff0
	defb 001h,0feh	; 6ff2
	defb 001h,0feh	; 6ff4
	defb 001h,0feh	; 6ff6
	defb 01fh,0e0h	; 6ff8
	defb 0f1h,000h	; 6ffa
	defb 081h,000h	; 6ffc
	defb 0a0h,000h	; 6ffe
	defb 0f8h,000h	; 7000
	defb 00fh,0f0h	; 7002
	defb 001h,0feh	; 7004
	defb 000h,0ffh	; 7006
	defb 000h,0ffh	; 7008
	defb 000h,0ffh	; 700a
	defb 000h,0ffh	; 700c
	defb 00fh,0f0h	; 700e
	defb 038h,0c0h	; 7010
	defb 060h,080h	; 7012
	defb 0c0h,000h	; 7014
	defb 080h,000h	; 7016
	defb 080h,000h	; 7018
	defb 02ah,000h	; 701a
	defb 055h,000h	; 701c
	defb 0ffh,000h	; 701e
	defb 020h,000h	; 7020
	defb 020h,000h	; 7022
	defb 090h,000h	; 7024
	defb 088h,000h	; 7026
	defb 047h,000h	; 7028
	defb 0e3h,000h	; 702a
	defb 03bh,0c0h	; 702c
	defb 00fh,0f0h	; 702e
	defb 000h,0ffh	; 7030
	defb 000h,0ffh	; 7032
	defb 0e0h,01fh	; 7034
	defb 038h,007h	; 7036
	defb 00ch,003h	; 7038
	defb 006h,001h	; 703a
	defb 002h,001h	; 703c
	defb 003h,000h	; 703e
	defb 0a9h,000h	; 7040
	defb 055h,000h	; 7042
	defb 0ffh,000h	; 7044
	defb 009h,000h	; 7046
	defb 009h,000h	; 7048
	defb 013h,000h	; 704a
	defb 023h,000h	; 704c
	defb 0c6h,001h	; 704e
	defb 08ch,003h	; 7050
	defb 038h,007h	; 7052
	defb 0e0h,01fh	; 7054
	defb 000h,0ffh	; 7056
	defb 000h,0ffh	; 7058
	defb 000h,0ffh	; 705a
	defb 01eh,0e1h	; 705c
	defb 013h,0e0h	; 705e
	defb 019h,0e0h	; 7060
	defb 00ch,0f0h	; 7062
	defb 006h,0f8h	; 7064
	defb 003h,0fch	; 7066
	defb 001h,0feh	; 7068
	defb 001h,0feh	; 706a
	defb 001h,0feh	; 706c
	defb 001h,0feh	; 706e
	defb 001h,0feh	; 7070
	defb 000h,0ffh	; 7072
	defb 000h,0ffh	; 7074
	defb 000h,0ffh	; 7076
	defb 000h,0ffh	; 7078
	defb 000h,0ffh	; 707a
	defb 000h,0ffh	; 707c
	defb 000h,0ffh	; 707e
	defb 00fh,0f0h	; 7080
	defb 038h,0c0h	; 7082
	defb 065h,080h	; 7084
	defb 0cfh,000h	; 7086
	defb 050h,000h	; 7088
	defb 030h,000h	; 708a
	defb 018h,000h	; 708c
	defb 08ch,000h	; 708e
	defb 0ceh,000h	; 7090
	defb 079h,000h	; 7092
	defb 020h,000h	; 7094
	defb 090h,000h	; 7096
	defb 08bh,000h	; 7098
	defb 0c7h,000h	; 709a
	defb 061h,080h	; 709c
	defb 038h,0c0h	; 709e
	defb 00fh,0f0h	; 70a0
	defb 000h,0ffh	; 70a2
	defb 000h,0ffh	; 70a4
	defb 0e0h,01fh	; 70a6
	defb 038h,007h	; 70a8
	defb 04ch,003h	; 70aa
	defb 0e6h,001h	; 70ac
	defb 072h,001h	; 70ae
	defb 01bh,000h	; 70b0
	defb 009h,000h	; 70b2
	defb 005h,000h	; 70b4
	defb 005h,000h	; 70b6
	defb 081h,000h	; 70b8
	defb 061h,000h	; 70ba
	defb 0ffh,000h	; 70bc
	defb 0c2h,001h	; 70be
	defb 086h,001h	; 70c0
	defb 0cch,003h	; 70c2
	defb 038h,007h	; 70c4
	defb 0e0h,01fh	; 70c6
	defb 000h,0ffh	; 70c8
	defb 000h,0ffh	; 70ca
	defb 000h,0ffh	; 70cc
	defb 000h,0ffh	; 70ce
	defb 000h,0ffh	; 70d0
	defb 000h,0ffh	; 70d2
	defb 001h,0feh	; 70d4
	defb 001h,0feh	; 70d6
	defb 001h,0feh	; 70d8
	defb 001h,0feh	; 70da
	defb 001h,0feh	; 70dc
	defb 001h,0feh	; 70de
	defb 001h,0feh	; 70e0
	defb 001h,0feh	; 70e2
	defb 000h,0ffh	; 70e4
	defb 000h,0ffh	; 70e6
	defb 000h,0ffh	; 70e8
	defb 000h,0ffh	; 70ea
	defb 000h,0ffh	; 70ec
	defb 003h,0fch	; 70ee
	defb 006h,0f8h	; 70f0
	defb 004h,0f8h	; 70f2
	defb 03ch,0c0h	; 70f4
	defb 064h,080h	; 70f6
	defb 0c4h,000h	; 70f8
	defb 08ch,000h	; 70fa
	defb 0b4h,000h	; 70fc
	defb 077h,000h	; 70fe
	defb 093h,000h	; 7100
	defb 018h,000h	; 7102
	defb 01fh,000h	; 7104
	defb 017h,000h	; 7106
	defb 090h,000h	; 7108
	defb 088h,000h	; 710a
	defb 0c8h,000h	; 710c
	defb 064h,080h	; 710e
	defb 038h,0c0h	; 7110
	defb 00fh,0f0h	; 7112
	defb 080h,07fh	; 7114
	defb 0c0h,03fh	; 7116
	defb 040h,03fh	; 7118
	defb 078h,007h	; 711a
	defb 04ch,003h	; 711c
	defb 046h,001h	; 711e
	defb 062h,001h	; 7120
	defb 05bh,000h	; 7122
	defb 0ddh,000h	; 7124
	defb 093h,000h	; 7126
	defb 031h,000h	; 7128
	defb 0f1h,000h	; 712a
	defb 0d1h,000h	; 712c
	defb 013h,000h	; 712e
	defb 022h,001h	; 7130
	defb 026h,001h	; 7132
	defb 04ch,003h	; 7134
	defb 038h,007h	; 7136
	defb 0e0h,01fh	; 7138
	defb 000h,0ffh	; 713a
	defb 000h,0ffh	; 713c
	defb 000h,0ffh	; 713e
	defb 000h,0ffh	; 7140
	defb 000h,0ffh	; 7142
	defb 000h,0ffh	; 7144
	defb 000h,0ffh	; 7146
	defb 001h,0feh	; 7148
	defb 001h,0feh	; 714a
	defb 001h,0feh	; 714c
	defb 001h,0feh	; 714e
	defb 001h,0feh	; 7150
	defb 001h,0feh	; 7152
	defb 001h,0feh	; 7154
	defb 000h,0ffh	; 7156
	defb 000h,0ffh	; 7158
	defb 000h,0ffh	; 715a
	defb 000h,0ffh	; 715c
	defb 000h,0ffh	; 715e
	defb 000h,0ffh	; 7160
	defb 000h,0ffh	; 7162
	defb 00fh,0f0h	; 7164
	defb 038h,0c0h	; 7166
	defb 067h,080h	; 7168
	defb 0d8h,000h	; 716a
	defb 0a1h,000h	; 716c
	defb 083h,000h	; 716e
	defb 043h,000h	; 7170
	defb 002h,000h	; 7172
	defb 004h,000h	; 7174
	defb 007h,000h	; 7176
	defb 007h,000h	; 7178
	defb 089h,000h	; 717a
	defb 090h,000h	; 717c
	defb 0d0h,000h	; 717e
	defb 063h,080h	; 7180
	defb 038h,0c0h	; 7182
	defb 00fh,0f0h	; 7184
	defb 000h,0ffh	; 7186
	defb 000h,0ffh	; 7188
	defb 0eeh,011h	; 718a
	defb 039h,000h	; 718c
	defb 0f1h,000h	; 718e
	defb 0e2h,001h	; 7190
	defb 0c6h,001h	; 7192
	defb 08bh,000h	; 7194
	defb 019h,000h	; 7196
	defb 095h,000h	; 7198
	defb 071h,000h	; 719a
	defb 015h,000h	; 719c
	defb 0e1h,000h	; 719e
	defb 0e3h,000h	; 71a0
	defb 042h,001h	; 71a2
	defb 086h,001h	; 71a4
	defb 00ch,003h	; 71a6
	defb 038h,007h	; 71a8
	defb 0e0h,01fh	; 71aa
	defb 007h,0f8h	; 71ac
	defb 005h,0f8h	; 71ae
	defb 002h,0fch	; 71b0
	defb 002h,0fch	; 71b2
	defb 001h,0feh	; 71b4
	defb 001h,0feh	; 71b6
	defb 000h,0ffh	; 71b8
	defb 040h,0bfh	; 71ba
	defb 020h,09fh	; 71bc
	defb 058h,087h	; 71be
	defb 047h,080h	; 71c0
	defb 060h,080h	; 71c2
	defb 078h,080h	; 71c4
	defb 01fh,080h	; 71c6
	defb 00fh,080h	; 71c8
	defb 066h,080h	; 71ca
	defb 037h,0c0h	; 71cc
	defb 00bh,0f0h	; 71ce
	defb 009h,0f0h	; 71d0
	defb 004h,0f8h	; 71d2
	defb 005h,0f8h	; 71d4
	defb 002h,0fdh	; 71d6
	defb 000h,0ffh	; 71d8
	defb 000h,0ffh	; 71da
	defb 000h,0ffh	; 71dc
	defb 000h,0ffh	; 71de
	defb 000h,0ffh	; 71e0
	defb 000h,0ffh	; 71e2
	defb 000h,0ffh	; 71e4
	defb 080h,07fh	; 71e6
	defb 040h,03fh	; 71e8
	defb 040h,03fh	; 71ea
	defb 040h,03fh	; 71ec
	defb 020h,01fh	; 71ee
	defb 020h,01fh	; 71f0
	defb 091h,00eh	; 71f2
	defb 092h,00ch	; 71f4
	defb 04ch,080h	; 71f6
	defb 039h,0c0h	; 71f8
	defb 0e3h,000h	; 71fa
	defb 006h,000h	; 71fc
	defb 03eh,000h	; 71fe
	defb 0f0h,000h	; 7200
	defb 019h,000h	; 7202
	defb 0edh,000h	; 7204
	defb 0e6h,000h	; 7206
	defb 007h,000h	; 7208
	defb 0abh,000h	; 720a
	defb 0ffh,000h	; 720c
	defb 0a4h,000h	; 720e
	defb 0c3h,000h	; 7210
	defb 05ch,083h	; 7212
	defb 020h,0dfh	; 7214
	defb 000h,0ffh	; 7216
	defb 000h,0ffh	; 7218
	defb 000h,0ffh	; 721a
	defb 000h,0ffh	; 721c
	defb 000h,0ffh	; 721e
	defb 000h,0ffh	; 7220
	defb 000h,0ffh	; 7222
	defb 000h,0ffh	; 7224
	defb 000h,0ffh	; 7226
	defb 000h,0ffh	; 7228
	defb 0c0h,03fh	; 722a
	defb 04fh,030h	; 722c
	defb 0f0h,000h	; 722e
	defb 080h,000h	; 7230
	defb 0a7h,000h	; 7232
	defb 0cch,000h	; 7234
	defb 09ah,000h	; 7236
	defb 0b4h,000h	; 7238
	defb 0a0h,000h	; 723a
	defb 017h,000h	; 723c
	defb 07fh,000h	; 723e
	defb 0ffh,000h	; 7240
	defb 07fh,000h	; 7242
	defb 07fh,000h	; 7244
	defb 03fh,000h	; 7246
	defb 007h,000h	; 7248
	defb 0c1h,000h	; 724a
	defb 038h,0c0h	; 724c
	defb 004h,0f8h	; 724e
	defb 003h,0fch	; 7250
	defb 001h,0feh	; 7252
	defb 000h,0ffh	; 7254
	defb 000h,0ffh	; 7256
	defb 000h,0ffh	; 7258
	defb 000h,0ffh	; 725a
	defb 000h,0ffh	; 725c
	defb 000h,0ffh	; 725e
	defb 000h,0ffh	; 7260
	defb 000h,0ffh	; 7262
	defb 000h,0ffh	; 7264
	defb 0f0h,00fh	; 7266
	defb 00ch,003h	; 7268
	defb 030h,003h	; 726a
	defb 0fch,003h	; 726c
	defb 0b8h,007h	; 726e
	defb 00ch,003h	; 7270
	defb 00ah,001h	; 7272
	defb 003h,000h	; 7274
	defb 003h,000h	; 7276
	defb 0c3h,000h	; 7278
	defb 0f7h,000h	; 727a
	defb 0fdh,000h	; 727c
	defb 0fch,000h	; 727e
	defb 0feh,000h	; 7280
	defb 0ffh,000h	; 7282
	defb 0ffh,000h	; 7284
	defb 0ffh,000h	; 7286
	defb 07fh,000h	; 7288
	defb 03eh,000h	; 728a
	defb 019h,000h	; 728c
	defb 0ceh,001h	; 728e
	defb 050h,08fh	; 7290
	defb 020h,0dfh	; 7292
	defb 000h,0ffh	; 7294
	defb 000h,0ffh	; 7296
	defb 000h,0ffh	; 7298
	defb 000h,0ffh	; 729a
	defb 000h,0ffh	; 729c
	defb 000h,0ffh	; 729e
	defb 000h,0ffh	; 72a0
	defb 000h,0ffh	; 72a2
	defb 000h,0ffh	; 72a4
	defb 000h,0ffh	; 72a6
	defb 000h,0ffh	; 72a8
	defb 000h,0ffh	; 72aa
	defb 080h,07fh	; 72ac
	defb 041h,03eh	; 72ae
	defb 046h,038h	; 72b0
	defb 079h,000h	; 72b2
	defb 0beh,000h	; 72b4
	defb 0beh,000h	; 72b6
	defb 0ceh,000h	; 72b8
	defb 067h,000h	; 72ba
	defb 030h,000h	; 72bc
	defb 08fh,000h	; 72be
	defb 0c0h,000h	; 72c0
	defb 087h,000h	; 72c2
	defb 038h,007h	; 72c4
	defb 0c0h,03fh	; 72c6
	defb 000h,0ffh	; 72c8
	defb 000h,0ffh	; 72ca
	defb 000h,0ffh	; 72cc
	defb 000h,0ffh	; 72ce
	defb 000h,0ffh	; 72d0
	defb 000h,0ffh	; 72d2
	defb 000h,0ffh	; 72d4
	defb 000h,0ffh	; 72d6
	defb 000h,0ffh	; 72d8
	defb 000h,0ffh	; 72da
	defb 000h,0ffh	; 72dc
	defb 000h,0ffh	; 72de
	defb 000h,0ffh	; 72e0
	defb 006h,0f9h	; 72e2
	defb 00ah,0f1h	; 72e4
	defb 031h,0c0h	; 72e6
	defb 0c6h,001h	; 72e8
	defb 008h,007h	; 72ea
	defb 030h,00fh	; 72ec
	defb 040h,03fh	; 72ee
	defb 080h,07fh	; 72f0
	defb 080h,07fh	; 72f2
	defb 0c0h,03fh	; 72f4
	defb 0a0h,01fh	; 72f6
	defb 0f0h,00fh	; 72f8
	defb 008h,007h	; 72fa
	defb 0a4h,003h	; 72fc
	defb 058h,0a7h	; 72fe
	defb 000h,0ffh	; 7300
	defb 000h,0ffh	; 7302
	defb 000h,0ffh	; 7304
	defb 000h,0ffh	; 7306
	defb 000h,0ffh	; 7308
	defb 000h,0ffh	; 730a
	defb 001h,0feh	; 730c
	defb 002h,0fch	; 730e
	defb 001h,0feh	; 7310
	defb 000h,0ffh	; 7312
	defb 000h,0ffh	; 7314
	defb 000h,0ffh	; 7316
	defb 000h,0ffh	; 7318
	defb 000h,0ffh	; 731a
	defb 000h,0ffh	; 731c
	defb 00ch,0f3h	; 731e
	defb 00bh,0f0h	; 7320
	defb 008h,0f0h	; 7322
	defb 00eh,0f0h	; 7324
	defb 003h,0fch	; 7326
	defb 000h,0ffh	; 7328
	defb 003h,0fch	; 732a
	defb 002h,0fch	; 732c
	defb 001h,0feh	; 732e
	defb 000h,0ffh	; 7330
	defb 000h,0ffh	; 7332
	defb 000h,0ffh	; 7334
	defb 000h,0ffh	; 7336
	defb 000h,0ffh	; 7338
	defb 080h,07fh	; 733a
	defb 040h,03fh	; 733c
	defb 0a0h,01fh	; 733e
	defb 050h,00fh	; 7340
	defb 088h,007h	; 7342
	defb 044h,083h	; 7344
	defb 022h,0c1h	; 7346
	defb 011h,0e0h	; 7348
	defb 00ah,0f0h	; 734a
	defb 005h,0f8h	; 734c
	defb 003h,0fch	; 734e
	defb 086h,078h	; 7350
	defb 038h,000h	; 7352
	defb 001h,000h	; 7354
	defb 063h,080h	; 7356
	defb 09eh,060h	; 7358
	defb 071h,000h	; 735a
	defb 08fh,000h	; 735c
	defb 0c7h,000h	; 735e
	defb 031h,0c0h	; 7360
	defb 00ch,0f0h	; 7362
	defb 002h,0fch	; 7364
	defb 001h,0feh	; 7366
	defb 000h,0ffh	; 7368
	defb 000h,0ffh	; 736a
	defb 000h,0ffh	; 736c
	defb 000h,0ffh	; 736e
	defb 000h,0ffh	; 7370
	defb 011h,0eeh	; 7372
	defb 00eh,0e0h	; 7374
	defb 029h,0c0h	; 7376
	defb 04eh,080h	; 7378
	defb 0c8h,000h	; 737a
	defb 09ch,000h	; 737c
	defb 015h,000h	; 737e
	defb 035h,000h	; 7380
	defb 062h,000h	; 7382
	defb 0c5h,000h	; 7384
	defb 065h,000h	; 7386
	defb 03dh,000h	; 7388
	defb 0ceh,000h	; 738a
	defb 083h,000h	; 738c
	defb 00fh,000h	; 738e
	defb 0bch,000h	; 7390
	defb 0f1h,000h	; 7392
	defb 0c6h,001h	; 7394
	defb 068h,007h	; 7396
	defb 000h,0ffh	; 7398
	defb 000h,0ffh	; 739a
	defb 000h,0ffh	; 739c
	defb 01fh,0e0h	; 739e
	defb 070h,080h	; 73a0
	defb 0c7h,000h	; 73a2
	defb 00eh,001h	; 73a4
	defb 0b5h,000h	; 73a6
	defb 068h,000h	; 73a8
	defb 0d0h,000h	; 73aa
	defb 0a0h,000h	; 73ac
	defb 0c0h,000h	; 73ae
	defb 09fh,000h	; 73b0
	defb 07fh,000h	; 73b2
	defb 0ffh,000h	; 73b4
	defb 0ffh,000h	; 73b6
	defb 0ffh,000h	; 73b8
	defb 0ffh,000h	; 73ba
	defb 03fh,000h	; 73bc
	defb 000h,000h	; 73be
	defb 03eh,000h	; 73c0
	defb 0c1h,03eh	; 73c2
	defb 000h,0ffh	; 73c4
	defb 000h,0ffh	; 73c6
	defb 000h,0ffh	; 73c8
	defb 000h,0ffh	; 73ca
	defb 000h,0ffh	; 73cc
	defb 0c0h,03fh	; 73ce
	defb 040h,03fh	; 73d0
	defb 080h,07fh	; 73d2
	defb 000h,0ffh	; 73d4
	defb 0feh,001h	; 73d6
	defb 08bh,000h	; 73d8
	defb 00dh,000h	; 73da
	defb 005h,000h	; 73dc
	defb 00eh,000h	; 73de
	defb 0dbh,000h	; 73e0
	defb 0f1h,000h	; 73e2
	defb 0feh,000h	; 73e4
	defb 0ffh,000h	; 73e6
	defb 0ffh,000h	; 73e8
	defb 0ffh,000h	; 73ea
	defb 0ffh,000h	; 73ec
	defb 07fh,000h	; 73ee
	defb 00eh,000h	; 73f0
	defb 0c3h,000h	; 73f2
	defb 031h,0c0h	; 73f4
	defb 00ah,0f1h	; 73f6
	defb 000h,0ffh	; 73f8
	defb 000h,0ffh	; 73fa
	defb 000h,0ffh	; 73fc
	defb 001h,0feh	; 73fe
	defb 002h,0fch	; 7400
	defb 004h,0f8h	; 7402
	defb 008h,0f0h	; 7404
	defb 011h,0e0h	; 7406
	defb 0e2h,001h	; 7408
	defb 046h,001h	; 740a
	defb 0eah,001h	; 740c
	defb 0fbh,000h	; 740e
	defb 01fh,000h	; 7410
	defb 0e0h,000h	; 7412
	defb 03fh,000h	; 7414
	defb 080h,000h	; 7416
	defb 0d1h,000h	; 7418
	defb 0ceh,001h	; 741a
	defb 0b0h,00fh	; 741c
	defb 040h,03fh	; 741e
	defb 080h,07fh	; 7420
	defb 000h,0ffh	; 7422
	defb 000h,0ffh	; 7424
	defb 000h,0ffh	; 7426
	defb 030h,0cfh	; 7428
	defb 048h,087h	; 742a
	defb 088h,007h	; 742c
	defb 010h,00fh	; 742e
	defb 020h,01fh	; 7430
	defb 040h,03fh	; 7432
	defb 080h,07fh	; 7434
	defb 000h,0ffh	; 7436
	defb 000h,0ffh	; 7438
	defb 000h,0ffh	; 743a
	defb 000h,0ffh	; 743c
	defb 0e0h,01fh	; 743e
	defb 030h,00fh	; 7440
	defb 0e8h,007h	; 7442
	defb 004h,003h	; 7444
	defb 078h,007h	; 7446
	defb 080h,07fh	; 7448
	defb 000h,0ffh	; 744a
	defb 000h,0ffh	; 744c
	defb 000h,0ffh	; 744e
	defb 000h,0ffh	; 7450
	defb 000h,0ffh	; 7452
	defb 000h,0ffh	; 7454
	defb 000h,0ffh	; 7456
	defb 000h,0ffh	; 7458
	defb 000h,0ffh	; 745a
	defb 000h,0ffh	; 745c
	defb 000h,0ffh	; 745e
	defb 000h,0ffh	; 7460
	defb 000h,0ffh	; 7462
	defb 000h,0ffh	; 7464
	defb 000h,0ffh	; 7466
	defb 030h,0cfh	; 7468
	defb 048h,087h	; 746a
	defb 094h,003h	; 746c
	defb 062h,081h	; 746e
	defb 010h,0e0h	; 7470
	defb 008h,0f0h	; 7472
	defb 006h,0f8h	; 7474
	defb 001h,0feh	; 7476
	defb 000h,0ffh	; 7478
	defb 000h,0ffh	; 747a
	defb 000h,0ffh	; 747c
	defb 01fh,0e0h	; 747e
	defb 020h,0c0h	; 7480
	defb 030h,0c0h	; 7482
	defb 00fh,0f0h	; 7484
	defb 007h,0f8h	; 7486
	defb 009h,0f0h	; 7488
	defb 00ah,0f0h	; 748a
	defb 007h,0f8h	; 748c
	defb 000h,0ffh	; 748e
	defb 000h,0ffh	; 7490
	defb 000h,0ffh	; 7492
	defb 000h,0ffh	; 7494
	defb 000h,0ffh	; 7496
	defb 000h,0ffh	; 7498
	defb 000h,0ffh	; 749a
	defb 000h,0ffh	; 749c
	defb 000h,0ffh	; 749e
	defb 000h,0ffh	; 74a0
	defb 000h,0ffh	; 74a2
	defb 000h,0ffh	; 74a4
	defb 000h,0ffh	; 74a6
	defb 003h,0fch	; 74a8
	defb 005h,0f8h	; 74aa
	defb 085h,078h	; 74ac
	defb 045h,038h	; 74ae
	defb 059h,000h	; 74b0
	defb 039h,000h	; 74b2
	defb 0d9h,000h	; 74b4
	defb 011h,0e0h	; 74b6
	defb 033h,0c0h	; 74b8
	defb 0c4h,000h	; 74ba
	defb 00fh,000h	; 74bc
	defb 01bh,000h	; 74be
	defb 0f0h,000h	; 74c0
	defb 0e6h,000h	; 74c2
	defb 0bch,000h	; 74c4
	defb 01ch,000h	; 74c6
	defb 0c6h,000h	; 74c8
	defb 033h,0c0h	; 74ca
	defb 00fh,0f0h	; 74cc
	defb 000h,0ffh	; 74ce
	defb 000h,0ffh	; 74d0
	defb 000h,0ffh	; 74d2
	defb 000h,0ffh	; 74d4
	defb 000h,0ffh	; 74d6
	defb 000h,0ffh	; 74d8
	defb 000h,0ffh	; 74da
	defb 000h,0ffh	; 74dc
	defb 001h,0feh	; 74de
	defb 006h,0f8h	; 74e0
	defb 008h,0f0h	; 74e2
	defb 073h,080h	; 74e4
	defb 0c6h,000h	; 74e6
	defb 02dh,000h	; 74e8
	defb 0cdh,000h	; 74ea
	defb 00eh,000h	; 74ec
	defb 0cah,000h	; 74ee
	defb 0dch,000h	; 74f0
	defb 05bh,000h	; 74f2
	defb 06fh,000h	; 74f4
	defb 02fh,000h	; 74f6
	defb 02fh,000h	; 74f8
	defb 0e7h,000h	; 74fa
	defb 073h,000h	; 74fc
	defb 01ch,000h	; 74fe
	defb 03ch,000h	; 7500
	defb 0f1h,000h	; 7502
	defb 0c6h,001h	; 7504
	defb 098h,007h	; 7506
	defb 010h,00fh	; 7508
	defb 0e0h,01fh	; 750a
	defb 000h,0ffh	; 750c
	defb 000h,0ffh	; 750e
	defb 000h,0ffh	; 7510
	defb 000h,0ffh	; 7512
	defb 000h,0ffh	; 7514
	defb 000h,0ffh	; 7516
	defb 000h,0ffh	; 7518
	defb 0c0h,03fh	; 751a
	defb 020h,01fh	; 751c
	defb 0c0h,03fh	; 751e
	defb 0fch,003h	; 7520
	defb 0b3h,000h	; 7522
	defb 093h,000h	; 7524
	defb 001h,000h	; 7526
	defb 000h,000h	; 7528
	defb 001h,000h	; 752a
	defb 0ffh,000h	; 752c
	defb 0ffh,000h	; 752e
	defb 0ffh,000h	; 7530
	defb 0ffh,000h	; 7532
	defb 0ffh,000h	; 7534
	defb 0ffh,000h	; 7536
	defb 081h,000h	; 7538
	defb 000h,000h	; 753a
	defb 0ffh,000h	; 753c
	defb 000h,0ffh	; 753e
	defb 000h,0ffh	; 7540
	defb 000h,0ffh	; 7542
	defb 000h,0ffh	; 7544
	defb 000h,0ffh	; 7546
	defb 000h,0ffh	; 7548
	defb 000h,0ffh	; 754a
	defb 000h,0ffh	; 754c
	defb 000h,0ffh	; 754e
	defb 000h,0ffh	; 7550
	defb 000h,0ffh	; 7552
	defb 000h,0ffh	; 7554
	defb 001h,0feh	; 7556
	defb 002h,0fch	; 7558
	defb 006h,0f8h	; 755a
	defb 0fdh,000h	; 755c
	defb 068h,000h	; 755e
	defb 0bfh,000h	; 7560
	defb 0cfh,000h	; 7562
	defb 0f0h,000h	; 7564
	defb 09fh,000h	; 7566
	defb 040h,000h	; 7568
	defb 0f8h,000h	; 756a
	defb 0feh,000h	; 756c
	defb 0feh,000h	; 756e
	defb 0fdh,000h	; 7570
	defb 0fdh,000h	; 7572
	defb 0fah,001h	; 7574
	defb 03ch,003h	; 7576
	defb 00ch,003h	; 7578
	defb 0c4h,003h	; 757a
	defb 028h,0c7h	; 757c
	defb 010h,0efh	; 757e
	defb 000h,0ffh	; 7580
	defb 000h,0ffh	; 7582
	defb 018h,0e7h	; 7584
	defb 024h,0c3h	; 7586
	defb 024h,0c3h	; 7588
	defb 05ch,083h	; 758a
	defb 048h,087h	; 758c
	defb 098h,007h	; 758e
	defb 010h,00fh	; 7590
	defb 020h,01fh	; 7592
	defb 040h,03fh	; 7594
	defb 040h,03fh	; 7596
	defb 080h,07fh	; 7598
	defb 0c0h,03fh	; 759a
	defb 05eh,021h	; 759c
	defb 0f3h,000h	; 759e
	defb 05ch,000h	; 75a0
	defb 0e3h,000h	; 75a2
	defb 004h,003h	; 75a4
	defb 098h,007h	; 75a6
	defb 060h,01fh	; 75a8
	defb 080h,07fh	; 75aa
	defb 000h,0ffh	; 75ac
	defb 000h,0ffh	; 75ae
	defb 000h,0ffh	; 75b0
	defb 000h,0ffh	; 75b2
	defb 000h,0ffh	; 75b4
	defb 000h,0ffh	; 75b6
	defb 000h,0ffh	; 75b8
	defb 000h,0ffh	; 75ba
	defb 000h,0ffh	; 75bc
	defb 000h,0ffh	; 75be
	defb 007h,0f8h	; 75c0
	defb 01dh,0e0h	; 75c2
	defb 030h,0c0h	; 75c4
	defb 069h,080h	; 75c6
	defb 057h,080h	; 75c8
	defb 0cfh,000h	; 75ca
	defb 08fh,000h	; 75cc
	defb 0dah,000h	; 75ce
	defb 0dah,000h	; 75d0
	defb 08fh,000h	; 75d2
	defb 0cfh,000h	; 75d4
	defb 057h,080h	; 75d6
	defb 069h,080h	; 75d8
	defb 030h,0c0h	; 75da
	defb 01dh,0e0h	; 75dc
	defb 007h,0f8h	; 75de
	defb 0e0h,01fh	; 75e0
	defb 0b8h,007h	; 75e2
	defb 00ch,003h	; 75e4
	defb 096h,001h	; 75e6
	defb 0eah,001h	; 75e8
	defb 073h,000h	; 75ea
	defb 0b1h,000h	; 75ec
	defb 07bh,000h	; 75ee
	defb 07bh,000h	; 75f0
	defb 0b1h,000h	; 75f2
	defb 073h,000h	; 75f4
	defb 0eah,001h	; 75f6
	defb 096h,001h	; 75f8
	defb 00ch,003h	; 75fa
	defb 0b8h,007h	; 75fc
	defb 0e0h,01fh	; 75fe
	defb 007h,0f8h	; 7600
	defb 01dh,0e0h	; 7602
	defb 030h,0c0h	; 7604
	defb 061h,080h	; 7606
	defb 047h,080h	; 7608
	defb 0eeh,000h	; 760a
	defb 0afh,000h	; 760c
	defb 0deh,000h	; 760e
	defb 0dah,000h	; 7610
	defb 08dh,000h	; 7612
	defb 0cfh,000h	; 7614
	defb 047h,080h	; 7616
	defb 061h,080h	; 7618
	defb 036h,0c0h	; 761a
	defb 01dh,0e0h	; 761c
	defb 007h,0f8h	; 761e
	defb 0e0h,01fh	; 7620
	defb 0b8h,007h	; 7622
	defb 06ch,003h	; 7624
	defb 086h,001h	; 7626
	defb 0e2h,001h	; 7628
	defb 073h,000h	; 762a
	defb 0f1h,000h	; 762c
	defb 07bh,000h	; 762e
	defb 05bh,000h	; 7630
	defb 0b5h,000h	; 7632
	defb 0f7h,000h	; 7634
	defb 0e2h,001h	; 7636
	defb 086h,001h	; 7638
	defb 00ch,003h	; 763a
	defb 0b8h,007h	; 763c
	defb 0e0h,01fh	; 763e
	defb 007h,0f8h	; 7640
	defb 01dh,0e0h	; 7642
	defb 037h,0c0h	; 7644
	defb 061h,080h	; 7646
	defb 047h,080h	; 7648
	defb 0ceh,000h	; 764a
	defb 08dh,000h	; 764c
	defb 0deh,000h	; 764e
	defb 0feh,000h	; 7650
	defb 0adh,000h	; 7652
	defb 0eeh,000h	; 7654
	defb 047h,080h	; 7656
	defb 061h,080h	; 7658
	defb 030h,0c0h	; 765a
	defb 01dh,0e0h	; 765c
	defb 007h,0f8h	; 765e
	defb 0e0h,01fh	; 7660
	defb 0b8h,007h	; 7662
	defb 00ch,003h	; 7664
	defb 086h,001h	; 7666
	defb 0e2h,001h	; 7668
	defb 0f7h,000h	; 766a
	defb 0f5h,000h	; 766c
	defb 05fh,000h	; 766e
	defb 05bh,000h	; 7670
	defb 0f1h,000h	; 7672
	defb 0f3h,000h	; 7674
	defb 0e2h,001h	; 7676
	defb 086h,001h	; 7678
	defb 0ech,003h	; 767a
	defb 0b8h,007h	; 767c
	defb 0e0h,01fh	; 767e
	defb 000h,0ffh	; 7680
	defb 07fh,080h	; 7682
	defb 081h,000h	; 7684
	defb 081h,000h	; 7686
	defb 07eh,081h	; 7688
	defb 000h,0ffh	; 768a
	defb 060h,09fh	; 768c
	defb 0d0h,00fh	; 768e
	defb 088h,007h	; 7690
	defb 044h,083h	; 7692
	defb 022h,0c1h	; 7694
	defb 011h,0e0h	; 7696
	defb 00ah,0f1h	; 7698
	defb 004h,0fbh	; 769a
	defb 00ch,0f3h	; 769c
	defb 012h,0e1h	; 769e
	defb 012h,0e1h	; 76a0
	defb 012h,0e1h	; 76a2
	defb 012h,0e1h	; 76a4
	defb 012h,0e1h	; 76a6
	defb 012h,0e1h	; 76a8
	defb 00ch,0f3h	; 76aa
	defb 006h,0f9h	; 76ac
	defb 00bh,0f0h	; 76ae
	defb 011h,0e0h	; 76b0
	defb 022h,0c1h	; 76b2
	defb 044h,083h	; 76b4
	defb 088h,007h	; 76b6
	defb 050h,08fh	; 76b8
	defb 020h,0dfh	; 76ba
	defb 000h,0ffh	; 76bc
	defb 07fh,080h	; 76be
	defb 081h,000h	; 76c0
	defb 081h,000h	; 76c2
	defb 07eh,081h	; 76c4
	defb 000h,0ffh	; 76c6
	defb 060h,09fh	; 76c8
	defb 0d0h,00fh	; 76ca
	defb 088h,007h	; 76cc
	defb 044h,083h	; 76ce
	defb 022h,0c1h	; 76d0
	defb 011h,0e0h	; 76d2
	defb 00ah,0f1h	; 76d4
	defb 004h,0fbh	; 76d6
	defb 00ch,0f3h	; 76d8
	defb 012h,0e1h	; 76da
	defb 012h,0e1h	; 76dc
	defb 012h,0e1h	; 76de
	defb 012h,0e1h	; 76e0
	defb 012h,0e1h	; 76e2
	defb 012h,0e1h	; 76e4
	defb 00ch,0f3h	; 76e6
	defb 006h,0f9h	; 76e8
	defb 00bh,0f0h	; 76ea
	defb 011h,0e0h	; 76ec
	defb 022h,0c1h	; 76ee
	defb 044h,083h	; 76f0
	defb 088h,007h	; 76f2
	defb 050h,08fh	; 76f4
	defb 020h,0dfh	; 76f6
	defb 000h,0ffh	; 76f8
	defb 000h,0ffh	; 76fa
	defb 000h,0ffh	; 76fc
	defb 00ch,0f3h	; 76fe
	defb 007h,0f8h	; 7700
	defb 002h,0fch	; 7702
	defb 005h,0f8h	; 7704
	defb 00eh,0f0h	; 7706
	defb 007h,0f8h	; 7708
	defb 005h,0fah	; 770a
	defb 000h,0ffh	; 770c
	defb 001h,0feh	; 770e
	defb 000h,0ffh	; 7710
	defb 000h,0ffh	; 7712
	defb 000h,0ffh	; 7714
	defb 000h,0ffh	; 7716
	defb 000h,0ffh	; 7718
	defb 000h,0ffh	; 771a
	defb 020h,0dfh	; 771c
	defb 0f1h,00eh	; 771e
	defb 09eh,001h	; 7720
	defb 0d7h,000h	; 7722
	defb 083h,000h	; 7724
	defb 049h,000h	; 7726
	defb 096h,000h	; 7728
	defb 0dfh,000h	; 772a
	defb 0feh,001h	; 772c
	defb 0b7h,008h	; 772e
	defb 041h,0beh	; 7730
	defb 000h,0ffh	; 7732
	defb 000h,0ffh	; 7734
	defb 000h,0ffh	; 7736
	defb 000h,0ffh	; 7738
	defb 000h,0ffh	; 773a
	defb 000h,0ffh	; 773c
	defb 080h,07fh	; 773e
	defb 000h,0ffh	; 7740
	defb 000h,0ffh	; 7742
	defb 000h,0ffh	; 7744
	defb 000h,0ffh	; 7746
	defb 080h,07fh	; 7748
	defb 000h,0ffh	; 774a
	defb 000h,0ffh	; 774c
	defb 000h,0ffh	; 774e
	defb 000h,0ffh	; 7750
	defb 000h,0ffh	; 7752
	defb 000h,0ffh	; 7754
	defb 000h,0ffh	; 7756
	defb 080h,0ffh	; 7758
	defb 061h,09eh	; 775a
	defb 03bh,0c4h	; 775c
	defb 05eh,0a0h	; 775e
	defb 00fh,0f0h	; 7760
	defb 026h,0d8h	; 7762
	defb 01ch,0e0h	; 7764
	defb 00ch,0f0h	; 7766
	defb 01ch,0e0h	; 7768
	defb 03eh,0c0h	; 776a
	defb 013h,0e0h	; 776c
	defb 00fh,0f0h	; 776e
	defb 006h,0f9h	; 7770
	defb 001h,0feh	; 7772
	defb 000h,0ffh	; 7774
	defb 000h,0ffh	; 7776
	defb 000h,0ffh	; 7778
	defb 0a2h,05dh	; 777a
	defb 065h,018h	; 777c
	defb 0f3h,00ch	; 777e
	defb 08fh,000h	; 7780
	defb 0cfh,000h	; 7782
	defb 059h,000h	; 7784
	defb 000h,000h	; 7786
	defb 010h,000h	; 7788
	defb 099h,000h	; 778a
	defb 08dh,000h	; 778c
	defb 0dfh,000h	; 778e
	defb 07ah,081h	; 7790
	defb 03fh,0c0h	; 7792
	defb 010h,0efh	; 7794
	defb 000h,0ffh	; 7796
	defb 000h,0ffh	; 7798
	defb 008h,0f7h	; 779a
	defb 070h,08fh	; 779c
	defb 0e0h,01fh	; 779e
	defb 0c0h,03fh	; 77a0
	defb 0e0h,01fh	; 77a2
	defb 040h,03fh	; 77a4
	defb 0e0h,01fh	; 77a6
	defb 090h,06fh	; 77a8
	defb 0c0h,03fh	; 77aa
	defb 0e0h,01fh	; 77ac
	defb 0f0h,00fh	; 77ae
	defb 078h,087h	; 77b0
	defb 018h,0e7h	; 77b2
	defb 08ch,073h	; 77b4
	defb 000h,0ffh	; 77b6
	defb 000h,0ffh	; 77b8
	defb 004h,0fbh	; 77ba
	defb 01bh,0e0h	; 77bc
	defb 01fh,0e0h	; 77be
	defb 00eh,0f0h	; 77c0
	defb 00ch,0f0h	; 77c2
	defb 00ch,0f0h	; 77c4
	defb 00ch,0f0h	; 77c6
	defb 016h,0e0h	; 77c8
	defb 00eh,0f0h	; 77ca
	defb 00bh,0f0h	; 77cc
	defb 00dh,0f0h	; 77ce
	defb 007h,0f8h	; 77d0
	defb 001h,0feh	; 77d2
	defb 000h,0ffh	; 77d4
	defb 000h,0ffh	; 77d6
	defb 000h,0ffh	; 77d8
	defb 078h,087h	; 77da
	defb 0e6h,001h	; 77dc
	defb 0afh,000h	; 77de
	defb 01ch,000h	; 77e0
	defb 030h,000h	; 77e2
	defb 020h,000h	; 77e4
	defb 00ch,000h	; 77e6
	defb 01ah,000h	; 77e8
	defb 0d0h,000h	; 77ea
	defb 089h,000h	; 77ec
	defb 002h,000h	; 77ee
	defb 083h,000h	; 77f0
	defb 0e6h,001h	; 77f2
	defb 038h,0c7h	; 77f4
	defb 000h,0ffh	; 77f6
	defb 000h,0ffh	; 77f8
	defb 000h,0ffh	; 77fa
	defb 000h,0ffh	; 77fc
	defb 010h,0efh	; 77fe
	defb 0a0h,05fh	; 7800
	defb 040h,03fh	; 7802
	defb 040h,03fh	; 7804
	defb 040h,03fh	; 7806
	defb 0e0h,01fh	; 7808
	defb 0a0h,01fh	; 780a
	defb 040h,03fh	; 780c
	defb 0d0h,02fh	; 780e
	defb 0f0h,00fh	; 7810
	defb 038h,0c7h	; 7812
	defb 00ch,0f3h	; 7814
	defb 000h,0ffh	; 7816
	defb 000h,0ffh	; 7818
	defb 001h,0feh	; 781a
	defb 007h,0f8h	; 781c
	defb 00eh,0f0h	; 781e
	defb 01ch,0e0h	; 7820
	defb 01ch,0e0h	; 7822
	defb 03ah,0c0h	; 7824
	defb 038h,0c0h	; 7826
	defb 038h,0c0h	; 7828
	defb 01ch,0e0h	; 782a
	defb 018h,0e0h	; 782c
	defb 01ch,0e0h	; 782e
	defb 00fh,0f0h	; 7830
	defb 007h,0f8h	; 7832
	defb 001h,0feh	; 7834
	defb 000h,0ffh	; 7836
	defb 000h,0ffh	; 7838
	defb 07fh,080h	; 783a
	defb 0e4h,000h	; 783c
	defb 091h,000h	; 783e
	defb 009h,000h	; 7840
	defb 000h,000h	; 7842
	defb 001h,000h	; 7844
	defb 000h,000h	; 7846
	defb 000h,000h	; 7848
	defb 001h,000h	; 784a
	defb 000h,000h	; 784c
	defb 040h,000h	; 784e
	defb 080h,000h	; 7850
	defb 0c9h,000h	; 7852
	defb 0feh,001h	; 7854
	defb 020h,0dfh	; 7856
	defb 000h,0ffh	; 7858
	defb 000h,0ffh	; 785a
	defb 0c0h,03fh	; 785c
	defb 0e0h,01fh	; 785e
	defb 030h,00fh	; 7860
	defb 008h,007h	; 7862
	defb 008h,007h	; 7864
	defb 088h,007h	; 7866
	defb 094h,003h	; 7868
	defb 018h,007h	; 786a
	defb 018h,007h	; 786c
	defb 070h,00fh	; 786e
	defb 0f8h,007h	; 7870
	defb 088h,077h	; 7872
	defb 000h,0ffh	; 7874
	defb 000h,0ffh	; 7876
	defb 000h,0ffh	; 7878
	defb 000h,0ffh	; 787a
	defb 000h,0ffh	; 787c
	defb 001h,0feh	; 787e
	defb 003h,0fch	; 7880
	defb 007h,0f8h	; 7882
	defb 007h,0f8h	; 7884
	defb 006h,0f8h	; 7886
	defb 006h,0f8h	; 7888
	defb 006h,0f8h	; 788a
	defb 003h,0fch	; 788c
	defb 003h,0fch	; 788e
	defb 001h,0feh	; 7890
	defb 000h,0ffh	; 7892
	defb 000h,0ffh	; 7894
	defb 000h,0ffh	; 7896
	defb 000h,0ffh	; 7898
	defb 000h,0ffh	; 789a
	defb 073h,08ch	; 789c
	defb 0ffh,000h	; 789e
	defb 09ch,000h	; 78a0
	defb 030h,000h	; 78a2
	defb 020h,000h	; 78a4
	defb 080h,000h	; 78a6
	defb 000h,000h	; 78a8
	defb 000h,000h	; 78aa
	defb 000h,000h	; 78ac
	defb 094h,000h	; 78ae
	defb 0e3h,000h	; 78b0
	defb 05fh,080h	; 78b2
	defb 034h,0cbh	; 78b4
	defb 000h,0ffh	; 78b6
	defb 000h,0ffh	; 78b8
	defb 000h,0ffh	; 78ba
	defb 000h,0ffh	; 78bc
	defb 080h,07fh	; 78be
	defb 0c0h,03fh	; 78c0
	defb 060h,01fh	; 78c2
	defb 060h,01fh	; 78c4
	defb 0e0h,01fh	; 78c6
	defb 070h,00fh	; 78c8
	defb 020h,01fh	; 78ca
	defb 020h,01fh	; 78cc
	defb 0e0h,01fh	; 78ce
	defb 080h,07fh	; 78d0
	defb 000h,0ffh	; 78d2
	defb 000h,0ffh	; 78d4
	defb 000h,0ffh	; 78d6
	defb 000h,0ffh	; 78d8
	defb 000h,0ffh	; 78da
	defb 000h,0ffh	; 78dc
	defb 000h,0ffh	; 78de
	defb 001h,0feh	; 78e0
	defb 003h,0fch	; 78e2
	defb 007h,0f8h	; 78e4
	defb 003h,0fch	; 78e6
	defb 003h,0fch	; 78e8
	defb 003h,0fch	; 78ea
	defb 001h,0feh	; 78ec
	defb 000h,0ffh	; 78ee
	defb 000h,0ffh	; 78f0
	defb 000h,0ffh	; 78f2
	defb 000h,0ffh	; 78f4
	defb 000h,0ffh	; 78f6
	defb 000h,0ffh	; 78f8
	defb 000h,0ffh	; 78fa
	defb 000h,0ffh	; 78fc
	defb 038h,0c7h	; 78fe
	defb 0feh,001h	; 7900
	defb 0c7h,000h	; 7902
	defb 001h,000h	; 7904
	defb 081h,000h	; 7906
	defb 001h,000h	; 7908
	defb 0c5h,000h	; 790a
	defb 0e6h,001h	; 790c
	defb 0b8h,047h	; 790e
	defb 000h,0ffh	; 7910
	defb 000h,0ffh	; 7912
	defb 000h,0ffh	; 7914
	defb 000h,0ffh	; 7916
	defb 000h,0ffh	; 7918
	defb 000h,0ffh	; 791a
	defb 000h,0ffh	; 791c
	defb 000h,0ffh	; 791e
	defb 000h,0ffh	; 7920
	defb 000h,0ffh	; 7922
	defb 080h,07fh	; 7924
	defb 000h,0ffh	; 7926
	defb 000h,0ffh	; 7928
	defb 080h,07fh	; 792a
	defb 000h,0ffh	; 792c
	defb 000h,0ffh	; 792e
	defb 000h,0ffh	; 7930
	defb 000h,0ffh	; 7932
	defb 000h,0ffh	; 7934
	defb 000h,0ffh	; 7936
	defb 000h,0ffh	; 7938
	defb 080h,000h	; 793a
	defb 060h,000h	; 793c
	defb 098h,000h	; 793e
	defb 074h,000h	; 7940
	defb 00ah,000h	; 7942
	defb 00ah,000h	; 7944
	defb 014h,000h	; 7946
	defb 0e8h,000h	; 7948
	defb 03fh,0c0h	; 794a
	defb 006h,0f8h	; 794c
	defb 003h,0fch	; 794e
	defb 000h,0ffh	; 7950
	defb 007h,0f8h	; 7952
	defb 03dh,0c0h	; 7954
	defb 0edh,000h	; 7956
	defb 084h,000h	; 7958
	defb 0e5h,000h	; 795a
	defb 03dh,0c0h	; 795c
	defb 007h,0f8h	; 795e
	defb 000h,0ffh	; 7960
	defb 000h,0ffh	; 7962
	defb 000h,0ffh	; 7964
	defb 000h,0ffh	; 7966
	defb 000h,0ffh	; 7968
	defb 0ffh,000h	; 796a
	defb 080h,000h	; 796c
	defb 0ffh,000h	; 796e
	defb 001h,000h	; 7970
	defb 000h,000h	; 7972
	defb 0fch,000h	; 7974
	defb 079h,000h	; 7976
	defb 003h,000h	; 7978
	defb 0ffh,000h	; 797a
	defb 02ah,000h	; 797c
	defb 0d5h,000h	; 797e
	defb 01ah,0e0h	; 7980
	defb 0fdh,000h	; 7982
	defb 0f2h,000h	; 7984
	defb 005h,000h	; 7986
	defb 0f9h,000h	; 7988
	defb 002h,000h	; 798a
	defb 067h,000h	; 798c
	defb 0fch,003h	; 798e
	defb 000h,0ffh	; 7990
	defb 070h,08fh	; 7992
	defb 05fh,080h	; 7994
	defb 060h,080h	; 7996
	defb 030h,0c0h	; 7998
	defb 0ffh,000h	; 799a
	defb 000h,000h	; 799c
	defb 0ffh,000h	; 799e
	defb 0aah,000h	; 79a0
	defb 080h,000h	; 79a2
	defb 0ffh,000h	; 79a4
	defb 080h,000h	; 79a6
	defb 03fh,000h	; 79a8
	defb 0ffh,000h	; 79aa
	defb 03fh,000h	; 79ac
	defb 064h,000h	; 79ae
	defb 011h,000h	; 79b0
	defb 020h,000h	; 79b2
	defb 08eh,000h	; 79b4
	defb 050h,000h	; 79b6
	defb 0bfh,000h	; 79b8
	defb 058h,007h	; 79ba
	defb 0ech,003h	; 79bc
	defb 036h,0c1h	; 79be
	defb 01bh,0e0h	; 79c0
	defb 078h,080h	; 79c2
	defb 0c1h,000h	; 79c4
	defb 00fh,000h	; 79c6
	defb 078h,007h	; 79c8
	defb 0ffh,000h	; 79ca
	defb 000h,000h	; 79cc
	defb 0ffh,000h	; 79ce
	defb 0a0h,000h	; 79d0
	defb 01fh,000h	; 79d2
	defb 0e0h,000h	; 79d4
	defb 01fh,000h	; 79d6
	defb 0feh,000h	; 79d8
	defb 0fbh,000h	; 79da
	defb 0f1h,00eh	; 79dc
	defb 051h,00eh	; 79de
	defb 011h,00eh	; 79e0
	defb 073h,00ch	; 79e2
	defb 046h,038h	; 79e4
	defb 04ch,030h	; 79e6
	defb 089h,070h	; 79e8
	defb 01bh,0e0h	; 79ea
	defb 036h,0c1h	; 79ec
	defb 0ech,003h	; 79ee
	defb 088h,007h	; 79f0
	defb 038h,007h	; 79f2
	defb 0e0h,01fh	; 79f4
	defb 000h,0ffh	; 79f6
	defb 000h,0ffh	; 79f8
	defb 008h,000h	; 79fa
	defb 00ch,000h	; 79fc
	defb 0ffh,000h	; 79fe
	defb 000h,000h	; 7a00
	defb 0c3h,000h	; 7a02
	defb 02eh,001h	; 7a04
	defb 0d8h,007h	; 7a06
	defb 030h,00fh	; 7a08
	defb 010h,00fh	; 7a0a
	defb 030h,00fh	; 7a0c
	defb 020h,01fh	; 7a0e
	defb 020h,01fh	; 7a10
	defb 060h,01fh	; 7a12
	defb 040h,03fh	; 7a14
	defb 0c0h,03fh	; 7a16
	defb 080h,07fh	; 7a18
	defb 000h,0ffh	; 7a1a
	defb 000h,0ffh	; 7a1c
	defb 000h,0ffh	; 7a1e
	defb 000h,0ffh	; 7a20
	defb 000h,0ffh	; 7a22
	defb 000h,0ffh	; 7a24
	defb 000h,0ffh	; 7a26
	defb 000h,0ffh	; 7a28
	defb 080h,000h	; 7a2a
	defb 060h,000h	; 7a2c
	defb 098h,000h	; 7a2e
	defb 074h,000h	; 7a30
	defb 00ah,000h	; 7a32
	defb 00ah,000h	; 7a34
	defb 014h,000h	; 7a36
	defb 0e8h,000h	; 7a38
	defb 03fh,0c0h	; 7a3a
	defb 006h,0f8h	; 7a3c
	defb 003h,0fch	; 7a3e
	defb 000h,0ffh	; 7a40
	defb 000h,0ffh	; 7a42
	defb 001h,0feh	; 7a44
	defb 003h,0fch	; 7a46
	defb 002h,0fch	; 7a48
	defb 007h,0f8h	; 7a4a
	defb 004h,0f8h	; 7a4c
	defb 007h,0f8h	; 7a4e
	defb 000h,0ffh	; 7a50
	defb 000h,0ffh	; 7a52
	defb 000h,0ffh	; 7a54
	defb 000h,0ffh	; 7a56
	defb 000h,0ffh	; 7a58
	defb 0ffh,000h	; 7a5a
	defb 080h,000h	; 7a5c
	defb 0ffh,000h	; 7a5e
	defb 001h,000h	; 7a60
	defb 000h,000h	; 7a62
	defb 0fch,000h	; 7a64
	defb 079h,000h	; 7a66
	defb 003h,000h	; 7a68
	defb 0ffh,000h	; 7a6a
	defb 02ah,000h	; 7a6c
	defb 0d5h,000h	; 7a6e
	defb 01ah,0e0h	; 7a70
	defb 0fdh,000h	; 7a72
	defb 0f2h,000h	; 7a74
	defb 085h,000h	; 7a76
	defb 0f9h,000h	; 7a78
	defb 002h,000h	; 7a7a
	defb 0e7h,000h	; 7a7c
	defb 0fch,003h	; 7a7e
	defb 000h,0ffh	; 7a80
	defb 070h,08fh	; 7a82
	defb 05fh,080h	; 7a84
	defb 060h,080h	; 7a86
	defb 030h,0c0h	; 7a88
	defb 0ffh,000h	; 7a8a
	defb 000h,000h	; 7a8c
	defb 0ffh,000h	; 7a8e
	defb 0aah,000h	; 7a90
	defb 080h,000h	; 7a92
	defb 0ffh,000h	; 7a94
	defb 080h,000h	; 7a96
	defb 03fh,000h	; 7a98
	defb 0ffh,000h	; 7a9a
	defb 03fh,000h	; 7a9c
	defb 064h,000h	; 7a9e
	defb 011h,000h	; 7aa0
	defb 020h,000h	; 7aa2
	defb 08eh,000h	; 7aa4
	defb 050h,000h	; 7aa6
	defb 0bfh,000h	; 7aa8
	defb 058h,007h	; 7aaa
	defb 0ech,003h	; 7aac
	defb 036h,0c1h	; 7aae
	defb 01bh,0e0h	; 7ab0
	defb 078h,080h	; 7ab2
	defb 0c1h,000h	; 7ab4
	defb 00fh,000h	; 7ab6
	defb 078h,007h	; 7ab8
	defb 0ffh,000h	; 7aba
	defb 000h,000h	; 7abc
	defb 0ffh,000h	; 7abe
	defb 0a0h,000h	; 7ac0
	defb 01fh,000h	; 7ac2
	defb 0e0h,000h	; 7ac4
	defb 01fh,000h	; 7ac6
	defb 0feh,000h	; 7ac8
	defb 0fbh,000h	; 7aca
	defb 0f1h,00eh	; 7acc
	defb 051h,00eh	; 7ace
	defb 011h,00eh	; 7ad0
	defb 073h,00ch	; 7ad2
	defb 046h,038h	; 7ad4
	defb 04ch,030h	; 7ad6
	defb 089h,070h	; 7ad8
	defb 01bh,0e0h	; 7ada
	defb 036h,0c1h	; 7adc
	defb 0ech,003h	; 7ade
	defb 088h,007h	; 7ae0
	defb 038h,007h	; 7ae2
	defb 0e0h,01fh	; 7ae4
	defb 000h,0ffh	; 7ae6
	defb 000h,0ffh	; 7ae8
	defb 008h,000h	; 7aea
	defb 00ch,000h	; 7aec
	defb 0ffh,000h	; 7aee
	defb 000h,000h	; 7af0
	defb 0c3h,000h	; 7af2
	defb 02eh,001h	; 7af4
	defb 0d8h,007h	; 7af6
	defb 030h,00fh	; 7af8
	defb 010h,00fh	; 7afa
	defb 030h,00fh	; 7afc
	defb 0a0h,01fh	; 7afe
	defb 020h,01fh	; 7b00
	defb 060h,01fh	; 7b02
	defb 040h,03fh	; 7b04
	defb 0c0h,03fh	; 7b06
	defb 080h,07fh	; 7b08
	defb 000h,0ffh	; 7b0a
	defb 000h,0ffh	; 7b0c
	defb 000h,0ffh	; 7b0e
	defb 000h,0ffh	; 7b10
	defb 000h,0ffh	; 7b12
	defb 000h,0ffh	; 7b14
	defb 000h,0ffh	; 7b16
	defb 000h,0ffh	; 7b18
	defb 080h,000h	; 7b1a
	defb 060h,000h	; 7b1c
	defb 098h,000h	; 7b1e
	defb 074h,000h	; 7b20
	defb 00ah,000h	; 7b22
	defb 00ah,000h	; 7b24
	defb 014h,000h	; 7b26
	defb 0e8h,000h	; 7b28
	defb 03fh,0c0h	; 7b2a
	defb 000h,0ffh	; 7b2c
	defb 000h,0ffh	; 7b2e
	defb 000h,0ffh	; 7b30
	defb 000h,0ffh	; 7b32
	defb 000h,0ffh	; 7b34
	defb 000h,0ffh	; 7b36
	defb 000h,0ffh	; 7b38
	defb 000h,0ffh	; 7b3a
	defb 000h,0ffh	; 7b3c
	defb 000h,0ffh	; 7b3e
	defb 000h,0ffh	; 7b40
	defb 000h,0ffh	; 7b42
	defb 000h,0ffh	; 7b44
	defb 000h,0ffh	; 7b46
	defb 000h,0ffh	; 7b48
	defb 0ffh,000h	; 7b4a
	defb 080h,000h	; 7b4c
	defb 0ffh,000h	; 7b4e
	defb 001h,000h	; 7b50
	defb 078h,000h	; 7b52
	defb 0fch,000h	; 7b54
	defb 001h,000h	; 7b56
	defb 003h,000h	; 7b58
	defb 0ffh,000h	; 7b5a
	defb 02eh,0c0h	; 7b5c
	defb 017h,0e0h	; 7b5e
	defb 00ah,0f0h	; 7b60
	defb 00dh,0f0h	; 7b62
	defb 00ah,0f0h	; 7b64
	defb 009h,0f0h	; 7b66
	defb 019h,0e0h	; 7b68
	defb 01fh,0e0h	; 7b6a
	defb 000h,0ffh	; 7b6c
	defb 000h,0ffh	; 7b6e
	defb 000h,0ffh	; 7b70
	defb 070h,08fh	; 7b72
	defb 05fh,080h	; 7b74
	defb 060h,080h	; 7b76
	defb 030h,0c0h	; 7b78
	defb 0ffh,000h	; 7b7a
	defb 000h,000h	; 7b7c
	defb 0ffh,000h	; 7b7e
	defb 0aah,000h	; 7b80
	defb 080h,000h	; 7b82
	defb 0ffh,000h	; 7b84
	defb 080h,000h	; 7b86
	defb 03fh,000h	; 7b88
	defb 0ffh,000h	; 7b8a
	defb 03fh,000h	; 7b8c
	defb 064h,000h	; 7b8e
	defb 011h,000h	; 7b90
	defb 020h,000h	; 7b92
	defb 08eh,000h	; 7b94
	defb 050h,000h	; 7b96
	defb 0bfh,000h	; 7b98
	defb 0d8h,007h	; 7b9a
	defb 02ch,0c3h	; 7b9c
	defb 036h,0c1h	; 7b9e
	defb 01bh,0e0h	; 7ba0
	defb 078h,080h	; 7ba2
	defb 0c1h,000h	; 7ba4
	defb 00fh,000h	; 7ba6
	defb 078h,007h	; 7ba8
	defb 0ffh,000h	; 7baa
	defb 000h,000h	; 7bac
	defb 0ffh,000h	; 7bae
	defb 0a0h,000h	; 7bb0
	defb 01fh,000h	; 7bb2
	defb 0e0h,000h	; 7bb4
	defb 01fh,000h	; 7bb6
	defb 0fch,000h	; 7bb8
	defb 0f6h,000h	; 7bba
	defb 0e2h,01ch	; 7bbc
	defb 051h,00eh	; 7bbe
	defb 011h,00eh	; 7bc0
	defb 073h,00ch	; 7bc2
	defb 046h,038h	; 7bc4
	defb 04ch,030h	; 7bc6
	defb 089h,070h	; 7bc8
	defb 01bh,0e0h	; 7bca
	defb 036h,0c1h	; 7bcc
	defb 0ech,003h	; 7bce
	defb 088h,007h	; 7bd0
	defb 038h,007h	; 7bd2
	defb 0e0h,01fh	; 7bd4
	defb 000h,0ffh	; 7bd6
	defb 000h,0ffh	; 7bd8
	defb 008h,000h	; 7bda
	defb 00ch,000h	; 7bdc
	defb 0ffh,000h	; 7bde
	defb 000h,000h	; 7be0
	defb 0c3h,000h	; 7be2
	defb 02eh,001h	; 7be4
	defb 0b0h,00fh	; 7be6
	defb 060h,01fh	; 7be8
	defb 020h,01fh	; 7bea
	defb 060h,01fh	; 7bec
	defb 0a0h,01fh	; 7bee
	defb 020h,01fh	; 7bf0
	defb 060h,01fh	; 7bf2
	defb 040h,03fh	; 7bf4
	defb 0c0h,03fh	; 7bf6
	defb 080h,07fh	; 7bf8
	defb 000h,0ffh	; 7bfa
	defb 000h,0ffh	; 7bfc
	defb 000h,0ffh	; 7bfe
	defb 000h,0ffh	; 7c00
	defb 000h,0ffh	; 7c02
	defb 000h,0ffh	; 7c04
	defb 000h,0ffh	; 7c06
	defb 000h,0ffh	; 7c08
	defb 080h,000h	; 7c0a
	defb 060h,000h	; 7c0c
	defb 098h,000h	; 7c0e
	defb 074h,000h	; 7c10
	defb 00ah,000h	; 7c12
	defb 00ah,000h	; 7c14
	defb 014h,000h	; 7c16
	defb 0e8h,000h	; 7c18
	defb 03fh,0c0h	; 7c1a
	defb 000h,0ffh	; 7c1c
	defb 000h,0ffh	; 7c1e
	defb 000h,0ffh	; 7c20
	defb 000h,0ffh	; 7c22
	defb 000h,0ffh	; 7c24
	defb 000h,0ffh	; 7c26
	defb 00eh,0f1h	; 7c28
	defb 00bh,0f0h	; 7c2a
	defb 00ch,0f0h	; 7c2c
	defb 006h,0f8h	; 7c2e
	defb 003h,0fch	; 7c30
	defb 0ffh,000h	; 7c32
	defb 080h,000h	; 7c34
	defb 0ffh,000h	; 7c36
	defb 001h,000h	; 7c38
	defb 000h,000h	; 7c3a
	defb 0fch,000h	; 7c3c
	defb 079h,000h	; 7c3e
	defb 003h,000h	; 7c40
	defb 0ffh,000h	; 7c42
	defb 02ah,0c0h	; 7c44
	defb 025h,0c0h	; 7c46
	defb 032h,0c0h	; 7c48
	defb 01dh,0e0h	; 7c4a
	defb 007h,0f0h	; 7c4c
	defb 007h,0f8h	; 7c4e
	defb 01fh,0e0h	; 7c50
	defb 0f8h,000h	; 7c52
	defb 000h,000h	; 7c54
	defb 00fh,000h	; 7c56
	defb 0f8h,007h	; 7c58
	defb 0ffh,000h	; 7c5a
	defb 000h,000h	; 7c5c
	defb 0ffh,000h	; 7c5e
	defb 0aah,000h	; 7c60
	defb 080h,000h	; 7c62
	defb 0ffh,000h	; 7c64
	defb 080h,000h	; 7c66
	defb 03fh,000h	; 7c68
	defb 0ffh,000h	; 7c6a
	defb 027h,000h	; 7c6c
	defb 040h,000h	; 7c6e
	defb 0cfh,000h	; 7c70
	defb 07fh,000h	; 7c72
	defb 0d7h,020h	; 7c74
	defb 0f8h,000h	; 7c76
	defb 081h,000h	; 7c78
	defb 00fh,000h	; 7c7a
	defb 0f8h,007h	; 7c7c
	defb 080h,07fh	; 7c7e
	defb 000h,0ffh	; 7c80
	defb 0ffh,000h	; 7c82
	defb 000h,000h	; 7c84
	defb 0ffh,000h	; 7c86
	defb 0a0h,000h	; 7c88
	defb 01fh,000h	; 7c8a
	defb 0e0h,000h	; 7c8c
	defb 01fh,000h	; 7c8e
	defb 0feh,000h	; 7c90
	defb 0f8h,000h	; 7c92
	defb 0fch,000h	; 7c94
	defb 0f9h,000h	; 7c96
	defb 0f3h,000h	; 7c98
	defb 0c6h,001h	; 7c9a
	defb 01ch,003h	; 7c9c
	defb 070h,00fh	; 7c9e
	defb 080h,07fh	; 7ca0
	defb 000h,0ffh	; 7ca2
	defb 000h,0ffh	; 7ca4
	defb 000h,0ffh	; 7ca6
	defb 000h,0ffh	; 7ca8
	defb 008h,000h	; 7caa
	defb 00ch,000h	; 7cac
	defb 0ffh,000h	; 7cae
	defb 000h,000h	; 7cb0
	defb 0c3h,000h	; 7cb2
	defb 02eh,001h	; 7cb4
	defb 0d8h,007h	; 7cb6
	defb 030h,00fh	; 7cb8
	defb 0e0h,01fh	; 7cba
	defb 0c0h,03fh	; 7cbc
	defb 080h,07fh	; 7cbe
	defb 000h,0ffh	; 7cc0
	defb 000h,0ffh	; 7cc2
	defb 000h,0ffh	; 7cc4
	defb 000h,0ffh	; 7cc6
	defb 000h,0ffh	; 7cc8
	defb 000h,0ffh	; 7cca
	defb 000h,0ffh	; 7ccc
	defb 000h,0ffh	; 7cce
	defb 000h,0ffh	; 7cd0
	defb 080h,000h	; 7cd2
	defb 060h,000h	; 7cd4
	defb 098h,000h	; 7cd6
	defb 074h,000h	; 7cd8
	defb 00ah,000h	; 7cda
	defb 00ah,000h	; 7cdc
	defb 014h,000h	; 7cde
	defb 0e8h,000h	; 7ce0
	defb 03fh,0c0h	; 7ce2
	defb 01fh,0e0h	; 7ce4
	defb 07ch,080h	; 7ce6
	defb 05ch,080h	; 7ce8
	defb 061h,080h	; 7cea
	defb 033h,0c0h	; 7cec
	defb 01eh,0e1h	; 7cee
	defb 0ffh,000h	; 7cf0
	defb 080h,000h	; 7cf2
	defb 0ffh,000h	; 7cf4
	defb 001h,000h	; 7cf6
	defb 000h,000h	; 7cf8
	defb 0fch,000h	; 7cfa
	defb 079h,000h	; 7cfc
	defb 003h,000h	; 7cfe
	defb 0ffh,000h	; 7d00
	defb 0ffh,000h	; 7d02
	defb 005h,000h	; 7d04
	defb 0c1h,000h	; 7d06
	defb 07fh,000h	; 7d08
	defb 0f9h,006h	; 7d0a
	defb 000h,0ffh	; 7d0c
	defb 0ffh,000h	; 7d0e
	defb 000h,000h	; 7d10
	defb 0ffh,000h	; 7d12
	defb 0aah,000h	; 7d14
	defb 080h,000h	; 7d16
	defb 0ffh,000h	; 7d18
	defb 080h,000h	; 7d1a
	defb 03fh,000h	; 7d1c
	defb 0ffh,000h	; 7d1e
	defb 0f8h,000h	; 7d20
	defb 040h,000h	; 7d22
	defb 04ch,000h	; 7d24
	defb 0f7h,000h	; 7d26
	defb 0fch,003h	; 7d28
	defb 000h,0ffh	; 7d2a
	defb 0ffh,000h	; 7d2c
	defb 000h,000h	; 7d2e
	defb 0ffh,000h	; 7d30
	defb 0a0h,000h	; 7d32
	defb 01fh,000h	; 7d34
	defb 0e0h,000h	; 7d36
	defb 01fh,000h	; 7d38
	defb 0feh,000h	; 7d3a
	defb 0f8h,000h	; 7d3c
	defb 0a1h,000h	; 7d3e
	defb 057h,000h	; 7d40
	defb 01ch,003h	; 7d42
	defb 0f0h,00fh	; 7d44
	defb 000h,0ffh	; 7d46
	defb 000h,0ffh	; 7d48
	defb 008h,000h	; 7d4a
	defb 00ch,000h	; 7d4c
	defb 0ffh,000h	; 7d4e
	defb 000h,000h	; 7d50
	defb 0c3h,000h	; 7d52
	defb 02eh,001h	; 7d54
	defb 0d8h,007h	; 7d56
	defb 030h,00fh	; 7d58
	defb 0e0h,01fh	; 7d5a
	defb 080h,07fh	; 7d5c
	defb 000h,0ffh	; 7d5e
	defb 000h,0ffh	; 7d60
	defb 000h,0ffh	; 7d62
	defb 000h,0ffh	; 7d64
	defb 000h,0ffh	; 7d66
	defb 0e7h,000h	; 7d68
	defb 080h,000h	; 7d6a
	defb 0ffh,000h	; 7d6c
	defb 0d2h,000h	; 7d6e
	defb 0a1h,000h	; 7d70
	defb 080h,000h	; 7d72
	defb 080h,000h	; 7d74
	defb 0c0h,000h	; 7d76
	defb 0c0h,000h	; 7d78
	defb 08fh,000h	; 7d7a
	defb 0c9h,000h	; 7d7c
	defb 0ffh,000h	; 7d7e
	defb 0ffh,000h	; 7d80
	defb 080h,000h	; 7d82
	defb 0bfh,000h	; 7d84
	defb 0b8h,000h	; 7d86
	defb 0bfh,000h	; 7d88
	defb 0d0h,000h	; 7d8a
	defb 058h,080h	; 7d8c
	defb 06dh,080h	; 7d8e
	defb 036h,0c0h	; 7d90
	defb 019h,0e0h	; 7d92
	defb 00eh,0f0h	; 7d94
	defb 003h,0fch	; 7d96
	defb 09fh,000h	; 7d98
	defb 008h,000h	; 7d9a
	defb 0edh,000h	; 7d9c
	defb 0eah,000h	; 7d9e
	defb 0edh,000h	; 7da0
	defb 0eah,000h	; 7da2
	defb 06dh,000h	; 7da4
	defb 06eh,000h	; 7da6
	defb 02eh,000h	; 7da8
	defb 02dh,000h	; 7daa
	defb 03eh,000h	; 7dac
	defb 0efh,000h	; 7dae
	defb 0feh,000h	; 7db0
	defb 01fh,000h	; 7db2
	defb 0cfh,000h	; 7db4
	defb 02fh,000h	; 7db6
	defb 0afh,000h	; 7db8
	defb 017h,000h	; 7dba
	defb 017h,000h	; 7dbc
	defb 00bh,000h	; 7dbe
	defb 005h,000h	; 7dc0
	defb 0a2h,000h	; 7dc2
	defb 000h,000h	; 7dc4
	defb 0ffh,000h	; 7dc6
	defb 0bch,003h	; 7dc8
	defb 006h,001h	; 7dca
	defb 0f2h,001h	; 7dcc
	defb 0bah,001h	; 7dce
	defb 07ah,001h	; 7dd0
	defb 0b6h,001h	; 7dd2
	defb 056h,001h	; 7dd4
	defb 0a2h,001h	; 7dd6
	defb 0aah,001h	; 7dd8
	defb 052h,001h	; 7dda
	defb 0aah,001h	; 7ddc
	defb 056h,001h	; 7dde
	defb 0e2h,001h	; 7de0
	defb 056h,001h	; 7de2
	defb 0aah,001h	; 7de4
	defb 07ah,001h	; 7de6
	defb 0eah,001h	; 7de8
	defb 0dah,001h	; 7dea
	defb 0fah,001h	; 7dec
	defb 0f6h,001h	; 7dee
	defb 0f4h,003h	; 7df0
	defb 0ech,003h	; 7df2
	defb 018h,007h	; 7df4
	defb 0f0h,00fh	; 7df6
	defb 000h,0ffh	; 7df8
	defb 01eh,0e1h	; 7dfa
	defb 033h,0c0h	; 7dfc
	defb 029h,0c0h	; 7dfe
	defb 029h,0c0h	; 7e00
	defb 034h,0c0h	; 7e02
	defb 014h,0e0h	; 7e04
	defb 03fh,0c0h	; 7e06
	defb 021h,0c0h	; 7e08
	defb 03ch,0c0h	; 7e0a
	defb 022h,0c0h	; 7e0c
	defb 031h,0c0h	; 7e0e
	defb 011h,0e0h	; 7e10
	defb 018h,0e0h	; 7e12
	defb 008h,0f0h	; 7e14
	defb 00fh,0f0h	; 7e16
	defb 001h,0feh	; 7e18
	defb 000h,0ffh	; 7e1a
	defb 000h,0ffh	; 7e1c
	defb 000h,0ffh	; 7e1e
	defb 000h,0ffh	; 7e20
	defb 000h,0ffh	; 7e22
	defb 000h,0ffh	; 7e24
	defb 000h,0ffh	; 7e26
	defb 03fh,0c0h	; 7e28
	defb 02ah,0c0h	; 7e2a
	defb 02ah,0c0h	; 7e2c
	defb 035h,0c0h	; 7e2e
	defb 095h,060h	; 7e30
	defb 0dah,020h	; 7e32
	defb 06ah,010h	; 7e34
	defb 03dh,000h	; 7e36
	defb 0dfh,000h	; 7e38
	defb 0d0h,000h	; 7e3a
	defb 06fh,000h	; 7e3c
	defb 068h,000h	; 7e3e
	defb 030h,000h	; 7e40
	defb 0b4h,000h	; 7e42
	defb 098h,000h	; 7e44
	defb 05eh,000h	; 7e46
	defb 0ffh,000h	; 7e48
	defb 057h,080h	; 7e4a
	defb 057h,080h	; 7e4c
	defb 06bh,080h	; 7e4e
	defb 02ah,0c0h	; 7e50
	defb 031h,0c0h	; 7e52
	defb 01fh,0e0h	; 7e54
	defb 000h,0ffh	; 7e56
	defb 09dh,002h	; 7e58
	defb 017h,000h	; 7e5a
	defb 096h,000h	; 7e5c
	defb 043h,000h	; 7e5e
	defb 043h,000h	; 7e60
	defb 085h,000h	; 7e62
	defb 085h,000h	; 7e64
	defb 0e2h,000h	; 7e66
	defb 072h,000h	; 7e68
	defb 0a9h,000h	; 7e6a
	defb 029h,000h	; 7e6c
	defb 098h,000h	; 7e6e
	defb 07ch,000h	; 7e70
	defb 07eh,000h	; 7e72
	defb 02ah,000h	; 7e74
	defb 027h,000h	; 7e76
	defb 0f6h,000h	; 7e78
	defb 0d8h,000h	; 7e7a
	defb 0bah,000h	; 7e7c
	defb 06dh,010h	; 7e7e
	defb 0c5h,038h	; 7e80
	defb 086h,078h	; 7e82
	defb 003h,0fch	; 7e84
	defb 000h,0ffh	; 7e86
	defb 0deh,021h	; 7e88
	defb 072h,001h	; 7e8a
	defb 0ebh,000h	; 7e8c
	defb 0c5h,000h	; 7e8e
	defb 0aah,000h	; 7e90
	defb 015h,000h	; 7e92
	defb 0abh,000h	; 7e94
	defb 0d6h,001h	; 7e96
	defb 0ech,003h	; 7e98
	defb 058h,007h	; 7e9a
	defb 070h,00fh	; 7e9c
	defb 0a0h,01fh	; 7e9e
	defb 0b0h,00fh	; 7ea0
	defb 050h,00fh	; 7ea2
	defb 058h,007h	; 7ea4
	defb 028h,007h	; 7ea6
	defb 0ach,003h	; 7ea8
	defb 094h,003h	; 7eaa
	defb 014h,003h	; 7eac
	defb 054h,003h	; 7eae
	defb 00ch,003h	; 7eb0
	defb 098h,007h	; 7eb2
	defb 0b0h,00fh	; 7eb4
	defb 0e0h,01fh	; 7eb6
	defb 038h,0c0h	; 7eb8
	defb 067h,080h	; 7eba
	defb 05fh,080h	; 7ebc
	defb 05fh,080h	; 7ebe
	defb 05fh,080h	; 7ec0
	defb 057h,080h	; 7ec2
	defb 06fh,080h	; 7ec4
	defb 02fh,0c0h	; 7ec6
	defb 02fh,0c0h	; 7ec8
	defb 02fh,0c0h	; 7eca
	defb 02fh,0c0h	; 7ecc
	defb 06fh,080h	; 7ece
	defb 0dfh,000h	; 7ed0
	defb 0bfh,000h	; 7ed2
	defb 0afh,000h	; 7ed4
	defb 0afh,000h	; 7ed6
	defb 0afh,000h	; 7ed8
	defb 0bfh,000h	; 7eda
	defb 0dfh,000h	; 7edc
	defb 05fh,080h	; 7ede
	defb 053h,080h	; 7ee0
	defb 06eh,080h	; 7ee2
	defb 02fh,0c0h	; 7ee4
	defb 037h,0c0h	; 7ee6
	defb 017h,0e0h	; 7ee8
	defb 01bh,0e0h	; 7eea
	defb 00ch,0f0h	; 7eec
	defb 007h,0f8h	; 7eee
	defb 001h,0feh	; 7ef0
	defb 000h,000h	; 7ef2
	defb 0ffh,000h	; 7ef4
	defb 0d0h,000h	; 7ef6
	defb 0a8h,000h	; 7ef8
	defb 050h,000h	; 7efa
	defb 0ffh,000h	; 7efc
	defb 0f5h,000h	; 7efe
	defb 0d5h,000h	; 7f00
	defb 0f5h,000h	; 7f02
	defb 0f5h,000h	; 7f04
	defb 0d7h,000h	; 7f06
	defb 0dfh,000h	; 7f08
	defb 0deh,000h	; 7f0a
	defb 0ddh,000h	; 7f0c
	defb 0d6h,000h	; 7f0e
	defb 0d5h,000h	; 7f10
	defb 054h,000h	; 7f12
	defb 0f4h,000h	; 7f14
	defb 0fbh,000h	; 7f16
	defb 0fch,000h	; 7f18
	defb 041h,000h	; 7f1a
	defb 0a0h,000h	; 7f1c
	defb 048h,000h	; 7f1e
	defb 081h,000h	; 7f20
	defb 0c1h,000h	; 7f22
	defb 0f6h,000h	; 7f24
	defb 0f9h,000h	; 7f26
	defb 007h,000h	; 7f28
	defb 0fch,003h	; 7f2a
	defb 0e0h,01fh	; 7f2c
	defb 030h,00fh	; 7f2e
	defb 0d0h,00fh	; 7f30
	defb 050h,00fh	; 7f32
	defb 058h,007h	; 7f34
	defb 0a8h,007h	; 7f36
	defb 058h,007h	; 7f38
	defb 050h,00fh	; 7f3a
	defb 050h,00fh	; 7f3c
	defb 050h,00fh	; 7f3e
	defb 0b0h,00fh	; 7f40
	defb 0d8h,007h	; 7f42
	defb 028h,007h	; 7f44
	defb 028h,007h	; 7f46
	defb 068h,007h	; 7f48
	defb 0d8h,007h	; 7f4a
	defb 0b0h,00fh	; 7f4c
	defb 0b0h,00fh	; 7f4e
	defb 0d8h,007h	; 7f50
	defb 028h,007h	; 7f52
	defb 0d8h,007h	; 7f54
	defb 0b0h,00fh	; 7f56
	defb 0a0h,01fh	; 7f58
	defb 060h,01fh	; 7f5a
	defb 040h,03fh	; 7f5c
	defb 0c0h,03fh	; 7f5e
	defb 080h,07fh	; 7f60
	defb 000h,0ffh	; 7f62
	defb 000h,0ffh	; 7f64
	defb 000h,0ffh	; 7f66
	defb 000h,0ffh	; 7f68
	defb 000h,0ffh	; 7f6a
	defb 000h,0ffh	; 7f6c
	defb 000h,0ffh	; 7f6e
	defb 000h,0ffh	; 7f70
	defb 000h,0ffh	; 7f72
	defb 000h,0ffh	; 7f74
	defb 000h,0ffh	; 7f76
	defb 000h,0ffh	; 7f78
	defb 000h,0ffh	; 7f7a
	defb 000h,0ffh	; 7f7c
	defb 000h,0ffh	; 7f7e
	defb 000h,0ffh	; 7f80
	defb 01fh,0e0h	; 7f82
	defb 030h,0c0h	; 7f84
	defb 026h,0c0h	; 7f86
	defb 027h,0c0h	; 7f88
	defb 030h,0c0h	; 7f8a
	defb 01dh,0e0h	; 7f8c
	defb 007h,0f8h	; 7f8e
	defb 000h,0ffh	; 7f90
	defb 000h,0ffh	; 7f92
	defb 007h,0f8h	; 7f94
	defb 004h,0f8h	; 7f96
	defb 077h,088h	; 7f98
	defb 0dch,000h	; 7f9a
	defb 08fh,000h	; 7f9c
	defb 0dch,000h	; 7f9e
	defb 087h,000h	; 7fa0
	defb 0dch,000h	; 7fa2
	defb 077h,088h	; 7fa4
	defb 00ch,0f0h	; 7fa6
	defb 008h,0f0h	; 7fa8
	defb 00eh,0f0h	; 7faa
	defb 003h,0fch	; 7fac
	defb 003h,0fch	; 7fae
	defb 0ceh,030h	; 7fb0
	defb 07ah,000h	; 7fb2
	defb 00ah,000h	; 7fb4
	defb 00ah,000h	; 7fb6
	defb 07ah,000h	; 7fb8
	defb 0ceh,030h	; 7fba
	defb 003h,0fch	; 7fbc
	defb 000h,0ffh	; 7fbe
	defb 000h,0ffh	; 7fc0
	defb 098h,007h	; 7fc2
	defb 0cfh,000h	; 7fc4
	defb 0e6h,000h	; 7fc6
	defb 0b9h,040h	; 7fc8
	defb 0e7h,000h	; 7fca
	defb 09fh,000h	; 7fcc
	defb 0bbh,000h	; 7fce
	defb 0e5h,000h	; 7fd0
	defb 0a9h,040h	; 7fd2
	defb 0eah,000h	; 7fd4
	defb 072h,000h	; 7fd6
	defb 0d6h,020h	; 7fd8
	defb 0f7h,000h	; 7fda
	defb 0bfh,000h	; 7fdc
	defb 02ah,000h	; 7fde
	defb 00ah,000h	; 7fe0
	defb 000h,000h	; 7fe2
	defb 02ah,000h	; 7fe4
	defb 02ah,000h	; 7fe6
	defb 03eh,000h	; 7fe8
	defb 0a1h,000h	; 7fea
	defb 0fch,000h	; 7fec
	defb 007h,0f8h	; 7fee
	defb 0a8h,000h	; 7ff0
	defb 0bfh,000h	; 7ff2
	defb 0d5h,000h	; 7ff4
	defb 0ffh,000h	; 7ff6
	defb 058h,007h	; 7ff8
	defb 068h,007h	; 7ffa
	defb 0e9h,006h	; 7ffc
	defb 02fh,000h	; 7ffe
	defb 0dch,000h	; 8000
	defb 073h,000h	; 8002
	defb 09dh,000h	; 8004
	defb 0e7h,000h	; 8006
	defb 079h,000h	; 8008
	defb 0fch,000h	; 800a
	defb 086h,000h	; 800c
	defb 0b1h,000h	; 800e
	defb 0fch,000h	; 8010
	defb 0b4h,000h	; 8012
	defb 085h,000h	; 8014
	defb 0fbh,000h	; 8016
	defb 086h,001h	; 8018
	defb 06ch,003h	; 801a
	defb 0f8h,007h	; 801c
	defb 001h,000h	; 801e
	defb 0ffh,000h	; 8020
	defb 055h,000h	; 8022
	defb 0ffh,000h	; 8024
	defb 0ach,000h	; 8026
	defb 0d3h,000h	; 8028
	defb 0cdh,000h	; 802a
	defb 037h,000h	; 802c
	defb 0dch,003h	; 802e
	defb 073h,00ch	; 8030
	defb 0ceh,030h	; 8032
	defb 038h,0c0h	; 8034
	defb 0e1h,000h	; 8036
	defb 08eh,000h	; 8038
	defb 0f0h,000h	; 803a
	defb 06fh,000h	; 803c
	defb 0f8h,000h	; 803e
	defb 005h,000h	; 8040
	defb 055h,000h	; 8042
	defb 0f8h,000h	; 8044
	defb 00fh,0f0h	; 8046
	defb 005h,0f8h	; 8048
	defb 006h,0f8h	; 804a
	defb 063h,01ch	; 804c
	defb 0b6h,008h	; 804e
	defb 05ch,000h	; 8050
	defb 029h,000h	; 8052
	defb 057h,000h	; 8054
	defb 0aah,000h	; 8056
	defb 0e8h,000h	; 8058
	defb 034h,0c0h	; 805a
	defb 0e8h,000h	; 805c
	defb 089h,000h	; 805e
	defb 044h,000h	; 8060
	defb 03bh,000h	; 8062
	defb 0e9h,010h	; 8064
	defb 03fh,000h	; 8066
	defb 013h,000h	; 8068
	defb 081h,000h	; 806a
	defb 083h,000h	; 806c
	defb 0c3h,000h	; 806e
	defb 0c6h,000h	; 8070
	defb 086h,000h	; 8072
	defb 08ch,000h	; 8074
	defb 0ffh,000h	; 8076
	defb 000h,000h	; 8078
	defb 03ch,003h	; 807a
	defb 064h,003h	; 807c
	defb 0fch,003h	; 807e
	defb 0e4h,003h	; 8080
	defb 07ch,003h	; 8082
	defb 067h,000h	; 8084
	defb 07eh,000h	; 8086
	defb 0e7h,000h	; 8088
	defb 07eh,000h	; 808a
	defb 0e7h,000h	; 808c
	defb 0beh,040h	; 808e
	defb 0a7h,040h	; 8090
	defb 0ffh,000h	; 8092
	defb 043h,000h	; 8094
	defb 025h,000h	; 8096
	defb 09dh,000h	; 8098
	defb 09dh,000h	; 809a
	defb 04bh,000h	; 809c
	defb 04eh,001h	; 809e
	defb 025h,002h	; 80a0
	defb 027h,000h	; 80a2
	defb 0f2h,000h	; 80a4
	defb 000h,000h	; 80a6
	defb 000h,0ffh	; 80a8
	defb 000h,0ffh	; 80aa
	defb 000h,0ffh	; 80ac
	defb 000h,0ffh	; 80ae
	defb 07fh,080h	; 80b0
	defb 0cdh,000h	; 80b2
	defb 0b9h,000h	; 80b4
	defb 069h,000h	; 80b6
	defb 03dh,000h	; 80b8
	defb 02fh,000h	; 80ba
	defb 03ch,003h	; 80bc
	defb 0a4h,003h	; 80be
	defb 004h,003h	; 80c0
	defb 0f4h,003h	; 80c2
	defb 02ch,0c3h	; 80c4
	defb 068h,087h	; 80c6
	defb 058h,087h	; 80c8
	defb 0d0h,00fh	; 80ca
	defb 0b0h,00fh	; 80cc
	defb 0a0h,01fh	; 80ce
	defb 060h,01fh	; 80d0
	defb 030h,00fh	; 80d2
	defb 018h,007h	; 80d4
	defb 00fh,0f0h	; 80d6
	defb 038h,0c0h	; 80d8
	defb 063h,080h	; 80da
	defb 04dh,080h	; 80dc
	defb 0d6h,000h	; 80de
	defb 09bh,000h	; 80e0
	defb 0afh,000h	; 80e2
	defb 0b6h,000h	; 80e4
	defb 0aeh,000h	; 80e6
	defb 0dbh,000h	; 80e8
	defb 057h,080h	; 80ea
	defb 065h,080h	; 80ec
	defb 038h,0c0h	; 80ee
	defb 0efh,010h	; 80f0
	defb 038h,007h	; 80f2
	defb 08fh,000h	; 80f4
	defb 0e2h,000h	; 80f6
	defb 03ch,0c0h	; 80f8
	defb 019h,0e0h	; 80fa
	defb 011h,0e0h	; 80fc
	defb 033h,0c0h	; 80fe
	defb 026h,0c1h	; 8100
	defb 03ch,0c3h	; 8102
	defb 000h,0ffh	; 8104
	defb 000h,0ffh	; 8106
	defb 000h,0ffh	; 8108
	defb 000h,0ffh	; 810a
	defb 000h,0ffh	; 810c
	defb 000h,0ffh	; 810e
	defb 000h,0ffh	; 8110
	defb 0e0h,01fh	; 8112
	defb 038h,007h	; 8114
	defb 08ch,003h	; 8116
	defb 064h,003h	; 8118
	defb 0d6h,001h	; 811a
	defb 0b3h,000h	; 811c
	defb 0ebh,000h	; 811e
	defb 0dbh,000h	; 8120
	defb 0ebh,000h	; 8122
	defb 076h,000h	; 8124
	defb 077h,000h	; 8126
	defb 0afh,000h	; 8128
	defb 01ch,000h	; 812a
	defb 0dbh,000h	; 812c
	defb 0e8h,000h	; 812e
	defb 080h,000h	; 8130
	defb 011h,000h	; 8132
	defb 0d9h,000h	; 8134
	defb 0f6h,000h	; 8136
	defb 06fh,080h	; 8138
	defb 05ch,080h	; 813a
	defb 058h,080h	; 813c
	defb 053h,080h	; 813e
	defb 06fh,080h	; 8140
	defb 030h,0c0h	; 8142
	defb 042h,080h	; 8144
	defb 043h,080h	; 8146
	defb 040h,080h	; 8148
	defb 061h,080h	; 814a
	defb 03fh,0c0h	; 814c
	defb 000h,0ffh	; 814e
	defb 000h,0ffh	; 8150
	defb 000h,0ffh	; 8152
	defb 038h,0c7h	; 8154
	defb 0eeh,001h	; 8156
	defb 093h,000h	; 8158
	defb 06ch,000h	; 815a
	defb 0beh,000h	; 815c
	defb 0c2h,000h	; 815e
	defb 067h,000h	; 8160
	defb 02eh,000h	; 8162
	defb 0e7h,000h	; 8164
	defb 0cdh,000h	; 8166
	defb 08eh,000h	; 8168
	defb 01fh,000h	; 816a
	defb 07ch,000h	; 816c
	defb 0dch,000h	; 816e
	defb 0e7h,000h	; 8170
	defb 0f8h,000h	; 8172
	defb 02fh,000h	; 8174
	defb 006h,001h	; 8176
	defb 0f3h,000h	; 8178
	defb 017h,0e0h	; 817a
	defb 098h,060h	; 817c
	defb 08fh,070h	; 817e
	defb 080h,07fh	; 8180
	defb 080h,07fh	; 8182
	defb 080h,07fh	; 8184
	defb 080h,07fh	; 8186
	defb 000h,0ffh	; 8188
	defb 000h,0ffh	; 818a
	defb 003h,0fch	; 818c
	defb 004h,0f8h	; 818e
	defb 00dh,0f0h	; 8190
	defb 00bh,0f0h	; 8192
	defb 0cah,030h	; 8194
	defb 07bh,000h	; 8196
	defb 099h,000h	; 8198
	defb 0dch,000h	; 819a
	defb 077h,008h	; 819c
	defb 0dch,000h	; 819e
	defb 056h,000h	; 81a0
	defb 0e9h,000h	; 81a2
	defb 06ch,000h	; 81a4
	defb 0b3h,000h	; 81a6
	defb 0dbh,000h	; 81a8
	defb 0d5h,000h	; 81aa
	defb 0b5h,000h	; 81ac
	defb 06dh,000h	; 81ae
	defb 0e3h,000h	; 81b0
	defb 0dah,001h	; 81b2
	defb 09eh,001h	; 81b4
	defb 030h,00fh	; 81b6
	defb 0e0h,01fh	; 81b8
	defb 080h,07fh	; 81ba
	defb 000h,0ffh	; 81bc
	defb 000h,0ffh	; 81be
	defb 000h,0ffh	; 81c0
	defb 000h,0ffh	; 81c2
	defb 000h,0ffh	; 81c4
	defb 000h,0ffh	; 81c6
	defb 006h,001h	; 81c8
	defb 0d9h,000h	; 81ca
	defb 055h,000h	; 81cc
	defb 0feh,000h	; 81ce
	defb 052h,000h	; 81d0
	defb 0feh,000h	; 81d2
	defb 09ah,000h	; 81d4
	defb 0d5h,000h	; 81d6
	defb 04dh,000h	; 81d8
	defb 0f3h,000h	; 81da
	defb 08eh,001h	; 81dc
	defb 0fch,003h	; 81de
	defb 0f4h,003h	; 81e0
	defb 00ch,003h	; 81e2
	defb 0f8h,007h	; 81e4
	defb 000h,0ffh	; 81e6
	defb 000h,0ffh	; 81e8
	defb 000h,0ffh	; 81ea
	defb 000h,0ffh	; 81ec
	defb 000h,0ffh	; 81ee
	defb 000h,0ffh	; 81f0
	defb 000h,0ffh	; 81f2
	defb 000h,0ffh	; 81f4
	defb 000h,0ffh	; 81f6
	defb 000h,0ffh	; 81f8
	defb 000h,0ffh	; 81fa
	defb 000h,0ffh	; 81fc
	defb 000h,0ffh	; 81fe
	defb 000h,0ffh	; 8200
	defb 00fh,0f0h	; 8202
	defb 038h,0c0h	; 8204
	defb 063h,080h	; 8206
	defb 04dh,080h	; 8208
	defb 0d6h,000h	; 820a
	defb 09bh,000h	; 820c
	defb 0afh,000h	; 820e
	defb 0b6h,000h	; 8210
	defb 0aeh,000h	; 8212
	defb 0dah,000h	; 8214
	defb 057h,080h	; 8216
	defb 0e5h,000h	; 8218
	defb 079h,000h	; 821a
	defb 06fh,010h	; 821c
	defb 0b9h,006h	; 821e
	defb 08fh,000h	; 8220
	defb 07ah,080h	; 8222
	defb 0c6h,000h	; 8224
	defb 08dh,000h	; 8226
	defb 03fh,000h	; 8228
	defb 0e3h,01ch	; 822a
	defb 002h,0fch	; 822c
	defb 002h,0fch	; 822e
	defb 002h,0fch	; 8230
	defb 002h,0fch	; 8232
	defb 001h,0feh	; 8234
	defb 001h,0feh	; 8236
	defb 002h,0fch	; 8238
	defb 002h,0fch	; 823a
	defb 002h,0fch	; 823c
	defb 001h,0feh	; 823e
	defb 000h,0ffh	; 8240
	defb 0e0h,01fh	; 8242
	defb 038h,007h	; 8244
	defb 08ch,003h	; 8246
	defb 064h,003h	; 8248
	defb 0d6h,001h	; 824a
	defb 0b2h,001h	; 824c
	defb 0eah,001h	; 824e
	defb 0dah,001h	; 8250
	defb 0aah,001h	; 8252
	defb 0d7h,000h	; 8254
	defb 076h,000h	; 8256
	defb 04dh,000h	; 8258
	defb 07dh,000h	; 825a
	defb 07bh,000h	; 825c
	defb 0e2h,000h	; 825e
	defb 085h,000h	; 8260
	defb 01fh,000h	; 8262
	defb 071h,000h	; 8264
	defb 0f0h,000h	; 8266
	defb 0c8h,000h	; 8268
	defb 037h,000h	; 826a
	defb 0f5h,002h	; 826c
	defb 0cdh,002h	; 826e
	defb 087h,000h	; 8270
	defb 095h,000h	; 8272
	defb 038h,000h	; 8274
	defb 085h,000h	; 8276
	defb 016h,000h	; 8278
	defb 01eh,000h	; 827a
	defb 007h,000h	; 827c
	defb 00dh,002h	; 827e
	defb 0f0h,00fh	; 8280
	defb 000h,0ffh	; 8282
	defb 000h,0ffh	; 8284
	defb 000h,0ffh	; 8286
	defb 000h,0ffh	; 8288
	defb 000h,0ffh	; 828a
	defb 000h,0ffh	; 828c
	defb 000h,0ffh	; 828e
	defb 000h,0ffh	; 8290
	defb 070h,08fh	; 8292
	defb 0d8h,007h	; 8294
	defb 0aeh,001h	; 8296
	defb 0d3h,000h	; 8298
	defb 07dh,000h	; 829a
	defb 0aeh,000h	; 829c
	defb 0e3h,000h	; 829e
	defb 04ah,000h	; 82a0
	defb 0deh,000h	; 82a2
	defb 01eh,000h	; 82a4
	defb 03ah,000h	; 82a6
	defb 0fbh,000h	; 82a8
	defb 0fdh,000h	; 82aa
	defb 06eh,000h	; 82ac
	defb 047h,000h	; 82ae
	defb 0adh,000h	; 82b0
	defb 09bh,000h	; 82b2
	defb 0e6h,000h	; 82b4
	defb 0bdh,040h	; 82b6
	defb 0f3h,000h	; 82b8
	defb 024h,000h	; 82ba
	defb 09dh,000h	; 82bc
	defb 0f7h,008h	; 82be
	defb 000h,0ffh	; 82c0
	defb 000h,0ffh	; 82c2
	defb 000h,0ffh	; 82c4
	defb 000h,0ffh	; 82c6
	defb 000h,0ffh	; 82c8
	defb 000h,0ffh	; 82ca
	defb 000h,0ffh	; 82cc
	defb 000h,0ffh	; 82ce
	defb 000h,0ffh	; 82d0
	defb 000h,0ffh	; 82d2
	defb 000h,0ffh	; 82d4
	defb 000h,0ffh	; 82d6
	defb 000h,0ffh	; 82d8
	defb 080h,07fh	; 82da
	defb 087h,078h	; 82dc
	defb 09ch,060h	; 82de
	defb 093h,060h	; 82e0
	defb 0b5h,040h	; 82e2
	defb 0afh,040h	; 82e4
	defb 0e9h,000h	; 82e6
	defb 0afh,000h	; 82e8
	defb 0b4h,000h	; 82ea
	defb 096h,000h	; 82ec
	defb 0dbh,000h	; 82ee
	defb 0cch,000h	; 82f0
	defb 063h,000h	; 82f2
	defb 0f8h,000h	; 82f4
	defb 04fh,030h	; 82f6
	defb 040h,03fh	; 82f8
	defb 0c0h,03fh	; 82fa
	defb 080h,07fh	; 82fc
	defb 000h,0ffh	; 82fe
	defb 000h,0ffh	; 8300
	defb 000h,0ffh	; 8302
	defb 000h,0ffh	; 8304
	defb 000h,0ffh	; 8306
	defb 000h,0ffh	; 8308
	defb 000h,0ffh	; 830a
	defb 000h,0ffh	; 830c
	defb 000h,0ffh	; 830e
	defb 000h,0ffh	; 8310
	defb 000h,0ffh	; 8312
	defb 000h,0ffh	; 8314
	defb 000h,0ffh	; 8316
	defb 000h,0ffh	; 8318
	defb 000h,0ffh	; 831a
	defb 0f0h,00fh	; 831c
	defb 01ch,003h	; 831e
	defb 064h,003h	; 8320
	defb 056h,001h	; 8322
	defb 0fah,001h	; 8324
	defb 02ah,001h	; 8326
	defb 07ah,001h	; 8328
	defb 05ah,001h	; 832a
	defb 0f6h,001h	; 832c
	defb 0a4h,003h	; 832e
	defb 01ch,003h	; 8330
	defb 0f0h,00fh	; 8332
	defb 080h,07fh	; 8334
	defb 080h,07fh	; 8336
	defb 000h,0ffh	; 8338
	defb 000h,0ffh	; 833a
	defb 000h,0ffh	; 833c
	defb 000h,0ffh	; 833e
	defb 000h,0ffh	; 8340
	defb 000h,0ffh	; 8342
	defb 000h,0ffh	; 8344
	defb 001h,0feh	; 8346
	defb 01fh,0e0h	; 8348
	defb 010h,0e0h	; 834a
	defb 03fh,0c0h	; 834c
	defb 0e0h,000h	; 834e
	defb 000h,000h	; 8350
	defb 01ch,000h	; 8352
	defb 0e0h,000h	; 8354
	defb 03fh,0c0h	; 8356
	defb 010h,0e0h	; 8358
	defb 01fh,0e0h	; 835a
	defb 001h,0feh	; 835c
	defb 000h,0ffh	; 835e
	defb 000h,0ffh	; 8360
	defb 000h,0ffh	; 8362
	defb 000h,0ffh	; 8364
	defb 000h,0ffh	; 8366
	defb 000h,0ffh	; 8368
	defb 000h,0ffh	; 836a
	defb 000h,0ffh	; 836c
	defb 000h,0ffh	; 836e
	defb 000h,0ffh	; 8370
	defb 07fh,080h	; 8372
	defb 0c0h,000h	; 8374
	defb 080h,000h	; 8376
	defb 02ah,000h	; 8378
	defb 055h,000h	; 837a
	defb 0ffh,000h	; 837c
	defb 000h,000h	; 837e
	defb 060h,000h	; 8380
	defb 070h,000h	; 8382
	defb 028h,000h	; 8384
	defb 0feh,000h	; 8386
	defb 0c3h,03ch	; 8388
	defb 063h,01ch	; 838a
	defb 0beh,000h	; 838c
	defb 0dbh,000h	; 838e
	defb 060h,080h	; 8390
	defb 03bh,0c0h	; 8392
	defb 00eh,0f1h	; 8394
	defb 000h,0ffh	; 8396
	defb 000h,0ffh	; 8398
	defb 000h,0ffh	; 839a
	defb 000h,0ffh	; 839c
	defb 000h,0ffh	; 839e
	defb 000h,0ffh	; 83a0
	defb 0ffh,000h	; 83a2
	defb 001h,000h	; 83a4
	defb 054h,000h	; 83a6
	defb 0abh,000h	; 83a8
	defb 07fh,000h	; 83aa
	defb 0ffh,000h	; 83ac
	defb 000h,000h	; 83ae
	defb 0ffh,000h	; 83b0
	defb 038h,000h	; 83b2
	defb 01eh,000h	; 83b4
	defb 007h,000h	; 83b6
	defb 0c1h,000h	; 83b8
	defb 0e0h,000h	; 83ba
	defb 001h,000h	; 83bc
	defb 0eeh,000h	; 83be
	defb 007h,000h	; 83c0
	defb 0f3h,000h	; 83c2
	defb 019h,0e0h	; 83c4
	defb 00ch,0f0h	; 83c6
	defb 00eh,0f0h	; 83c8
	defb 009h,0f0h	; 83ca
	defb 00fh,0f0h	; 83cc
	defb 000h,0ffh	; 83ce
	defb 000h,0ffh	; 83d0
	defb 09ch,000h	; 83d2
	defb 080h,000h	; 83d4
	defb 0e3h,000h	; 83d6
	defb 0a3h,000h	; 83d8
	defb 0ffh,000h	; 83da
	defb 0feh,000h	; 83dc
	defb 000h,000h	; 83de
	defb 0ffh,000h	; 83e0
	defb 000h,000h	; 83e2
	defb 000h,000h	; 83e4
	defb 0c1h,000h	; 83e6
	defb 0ffh,000h	; 83e8
	defb 007h,000h	; 83ea
	defb 00eh,000h	; 83ec
	defb 018h,000h	; 83ee
	defb 0f8h,000h	; 83f0
	defb 00fh,0f0h	; 83f2
	defb 08fh,070h	; 83f4
	defb 0f8h,000h	; 83f6
	defb 008h,000h	; 83f8
	defb 008h,000h	; 83fa
	defb 0f8h,000h	; 83fc
	defb 00fh,0f0h	; 83fe
	defb 000h,0ffh	; 8400
	defb 0ffh,000h	; 8402
	defb 0f0h,000h	; 8404
	defb 0eah,000h	; 8406
	defb 0d5h,000h	; 8408
	defb 0ffh,000h	; 840a
	defb 000h,000h	; 840c
	defb 000h,000h	; 840e
	defb 0ffh,000h	; 8410
	defb 018h,000h	; 8412
	defb 019h,000h	; 8414
	defb 0ffh,000h	; 8416
	defb 0ffh,000h	; 8418
	defb 0c0h,000h	; 841a
	defb 000h,000h	; 841c
	defb 002h,000h	; 841e
	defb 03fh,000h	; 8420
	defb 0c2h,000h	; 8422
	defb 0e0h,000h	; 8424
	defb 0f7h,000h	; 8426
	defb 088h,000h	; 8428
	defb 08ch,000h	; 842a
	defb 0feh,000h	; 842c
	defb 083h,07ch	; 842e
	defb 000h,0ffh	; 8430
	defb 0ffh,000h	; 8432
	defb 001h,000h	; 8434
	defb 0aah,000h	; 8436
	defb 07fh,000h	; 8438
	defb 0ffh,000h	; 843a
	defb 000h,000h	; 843c
	defb 000h,000h	; 843e
	defb 0ffh,000h	; 8440
	defb 006h,000h	; 8442
	defb 057h,000h	; 8444
	defb 0ffh,000h	; 8446
	defb 0ffh,000h	; 8448
	defb 003h,000h	; 844a
	defb 001h,000h	; 844c
	defb 0e1h,000h	; 844e
	defb 0f0h,000h	; 8450
	defb 0b8h,000h	; 8452
	defb 006h,000h	; 8454
	defb 0f9h,000h	; 8456
	defb 007h,000h	; 8458
	defb 000h,000h	; 845a
	defb 000h,000h	; 845c
	defb 081h,000h	; 845e
	defb 0feh,000h	; 8460
	defb 09ch,000h	; 8462
	defb 080h,000h	; 8464
	defb 0e3h,000h	; 8466
	defb 0c3h,000h	; 8468
	defb 0ffh,000h	; 846a
	defb 000h,000h	; 846c
	defb 000h,000h	; 846e
	defb 0ffh,000h	; 8470
	defb 003h,000h	; 8472
	defb 001h,000h	; 8474
	defb 003h,000h	; 8476
	defb 081h,000h	; 8478
	defb 0c3h,000h	; 847a
	defb 0c9h,000h	; 847c
	defb 0ffh,000h	; 847e
	defb 0f8h,000h	; 8480
	defb 03fh,000h	; 8482
	defb 008h,000h	; 8484
	defb 08fh,000h	; 8486
	defb 040h,000h	; 8488
	defb 0a7h,000h	; 848a
	defb 0afh,000h	; 848c
	defb 047h,000h	; 848e
	defb 080h,000h	; 8490
	defb 0ffh,000h	; 8492
	defb 0f0h,000h	; 8494
	defb 0eah,000h	; 8496
	defb 0d5h,000h	; 8498
	defb 0ffh,000h	; 849a
	defb 000h,000h	; 849c
	defb 000h,000h	; 849e
	defb 0ffh,000h	; 84a0
	defb 052h,000h	; 84a2
	defb 061h,000h	; 84a4
	defb 052h,000h	; 84a6
	defb 065h,000h	; 84a8
	defb 052h,000h	; 84aa
	defb 06dh,000h	; 84ac
	defb 0ffh,000h	; 84ae
	defb 00fh,000h	; 84b0
	defb 0ffh,000h	; 84b2
	defb 000h,000h	; 84b4
	defb 0ffh,000h	; 84b6
	defb 01ah,000h	; 84b8
	defb 088h,000h	; 84ba
	defb 0cfh,000h	; 84bc
	defb 098h,000h	; 84be
	defb 033h,000h	; 84c0
	defb 0ffh,000h	; 84c2
	defb 001h,000h	; 84c4
	defb 0aah,000h	; 84c6
	defb 05fh,000h	; 84c8
	defb 0ffh,000h	; 84ca
	defb 000h,000h	; 84cc
	defb 000h,000h	; 84ce
	defb 0ffh,000h	; 84d0
	defb 0b6h,000h	; 84d2
	defb 073h,000h	; 84d4
	defb 0e1h,000h	; 84d6
	defb 064h,000h	; 84d8
	defb 0ceh,000h	; 84da
	defb 0c4h,000h	; 84dc
	defb 081h,000h	; 84de
	defb 0ffh,000h	; 84e0
	defb 0ffh,000h	; 84e2
	defb 000h,000h	; 84e4
	defb 0ffh,000h	; 84e6
	defb 0aah,000h	; 84e8
	defb 001h,000h	; 84ea
	defb 0feh,000h	; 84ec
	defb 001h,000h	; 84ee
	defb 0ffh,000h	; 84f0
	defb 09ch,000h	; 84f2
	defb 080h,000h	; 84f4
	defb 0e3h,000h	; 84f6
	defb 0f3h,000h	; 84f8
	defb 0ffh,000h	; 84fa
	defb 000h,000h	; 84fc
	defb 000h,000h	; 84fe
	defb 0fch,000h	; 8500
	defb 080h,000h	; 8502
	defb 040h,000h	; 8504
	defb 0e5h,000h	; 8506
	defb 0ffh,000h	; 8508
	defb 07ch,000h	; 850a
	defb 07ch,000h	; 850c
	defb 0fch,000h	; 850e
	defb 0f9h,000h	; 8510
	defb 0f0h,000h	; 8512
	defb 000h,000h	; 8514
	defb 0ffh,000h	; 8516
	defb 000h,000h	; 8518
	defb 0fch,000h	; 851a
	defb 002h,000h	; 851c
	defb 0ffh,000h	; 851e
	defb 000h,0ffh	; 8520
	defb 0ffh,000h	; 8522
	defb 0f0h,000h	; 8524
	defb 0eah,000h	; 8526
	defb 0d5h,000h	; 8528
	defb 0ffh,000h	; 852a
	defb 000h,000h	; 852c
	defb 000h,000h	; 852e
	defb 000h,000h	; 8530
	defb 0f8h,000h	; 8532
	defb 000h,000h	; 8534
	defb 055h,000h	; 8536
	defb 0ffh,000h	; 8538
	defb 033h,000h	; 853a
	defb 073h,000h	; 853c
	defb 0ffh,000h	; 853e
	defb 055h,000h	; 8540
	defb 080h,000h	; 8542
	defb 0c1h,000h	; 8544
	defb 0fbh,000h	; 8546
	defb 00eh,001h	; 8548
	defb 038h,007h	; 854a
	defb 0e0h,01fh	; 854c
	defb 080h,07fh	; 854e
	defb 000h,0ffh	; 8550
	defb 0e0h,01fh	; 8552
	defb 020h,01fh	; 8554
	defb 0b0h,00fh	; 8556
	defb 050h,00fh	; 8558
	defb 0ffh,000h	; 855a
	defb 000h,000h	; 855c
	defb 007h,000h	; 855e
	defb 002h,001h	; 8560
	defb 002h,001h	; 8562
	defb 007h,000h	; 8564
	defb 040h,000h	; 8566
	defb 0ffh,000h	; 8568
	defb 008h,007h	; 856a
	defb 018h,007h	; 856c
	defb 0b0h,00fh	; 856e
	defb 0fch,003h	; 8570
	defb 004h,003h	; 8572
	defb 03ch,003h	; 8574
	defb 0e0h,01fh	; 8576
	defb 000h,0ffh	; 8578
	defb 000h,0ffh	; 857a
	defb 000h,0ffh	; 857c
	defb 000h,0ffh	; 857e
	defb 000h,0ffh	; 8580
	defb 01fh,0e0h	; 8582
	defb 030h,0c0h	; 8584
	defb 020h,0c0h	; 8586
	defb 020h,0c0h	; 8588
	defb 020h,0c0h	; 858a
	defb 030h,0c0h	; 858c
	defb 01eh,0e0h	; 858e
	defb 000h,0ffh	; 8590
	defb 07fh,000h	; 8592
	defb 0ebh,004h	; 8594
	defb 01eh,000h	; 8596
	defb 001h,000h	; 8598
	defb 05dh,000h	; 859a
	defb 0e7h,000h	; 859c
	defb 07ah,001h	; 859e
	defb 000h,0ffh	; 85a0
	defb 080h,07fh	; 85a2
	defb 0f0h,00fh	; 85a4
	defb 01eh,001h	; 85a6
	defb 0e3h,000h	; 85a8
	defb 0beh,000h	; 85aa
	defb 0e3h,01ch	; 85ac
	defb 000h,0ffh	; 85ae
	defb 075h,088h	; 85b0
	defb 000h,0ffh	; 85b2
	defb 000h,0ffh	; 85b4
	defb 070h,08fh	; 85b6
	defb 0d0h,00fh	; 85b8
	defb 070h,00fh	; 85ba
	defb 0c0h,03fh	; 85bc
	defb 000h,0ffh	; 85be
	defb 0c0h,03fh	; 85c0
	defb 01fh,0e0h	; 85c2
	defb 01fh,0e0h	; 85c4
	defb 030h,0c0h	; 85c6
	defb 020h,0c0h	; 85c8
	defb 020h,0c0h	; 85ca
	defb 020h,0c0h	; 85cc
	defb 030h,0c0h	; 85ce
	defb 01fh,0e0h	; 85d0
	defb 0f8h,007h	; 85d2
	defb 0bch,003h	; 85d4
	defb 0f5h,002h	; 85d6
	defb 01fh,000h	; 85d8
	defb 002h,000h	; 85da
	defb 05eh,000h	; 85dc
	defb 0efh,000h	; 85de
	defb 076h,000h	; 85e0
	defb 000h,0ffh	; 85e2
	defb 000h,0ffh	; 85e4
	defb 0f8h,007h	; 85e6
	defb 00fh,000h	; 85e8
	defb 0f1h,000h	; 85ea
	defb 0dfh,000h	; 85ec
	defb 0f1h,00eh	; 85ee
	defb 080h,07fh	; 85f0
	defb 000h,0ffh	; 85f2
	defb 000h,0ffh	; 85f4
	defb 000h,0ffh	; 85f6
	defb 038h,0c7h	; 85f8
	defb 0e8h,007h	; 85fa
	defb 038h,007h	; 85fc
	defb 0e0h,01fh	; 85fe
	defb 000h,0ffh	; 8600
	defb 001h,0feh	; 8602
	defb 003h,0fch	; 8604
	defb 01eh,0e0h	; 8606
	defb 030h,0c0h	; 8608
	defb 020h,0c0h	; 860a
	defb 020h,0c0h	; 860c
	defb 020h,0c0h	; 860e
	defb 030h,0c0h	; 8610
	defb 0fch,003h	; 8612
	defb 0aeh,011h	; 8614
	defb 07ah,001h	; 8616
	defb 0e7h,000h	; 8618
	defb 05dh,000h	; 861a
	defb 001h,000h	; 861c
	defb 01eh,000h	; 861e
	defb 0ebh,004h	; 8620
	defb 000h,0ffh	; 8622
	defb 000h,0ffh	; 8624
	defb 000h,0ffh	; 8626
	defb 0e3h,01ch	; 8628
	defb 0beh,000h	; 862a
	defb 0e3h,000h	; 862c
	defb 01eh,001h	; 862e
	defb 0f0h,00fh	; 8630
	defb 000h,0ffh	; 8632
	defb 000h,0ffh	; 8634
	defb 000h,0ffh	; 8636
	defb 0c0h,03fh	; 8638
	defb 070h,00fh	; 863a
	defb 0d0h,00fh	; 863c
	defb 070h,08fh	; 863e
	defb 000h,0ffh	; 8640
	defb 000h,0ffh	; 8642
	defb 01fh,0e0h	; 8644
	defb 030h,0c0h	; 8646
	defb 020h,0c0h	; 8648
	defb 020h,0c0h	; 864a
	defb 020h,0c0h	; 864c
	defb 030h,0c0h	; 864e
	defb 01fh,0e0h	; 8650
	defb 077h,088h	; 8652
	defb 0ddh,000h	; 8654
	defb 0b3h,000h	; 8656
	defb 07fh,000h	; 8658
	defb 01eh,000h	; 865a
	defb 002h,000h	; 865c
	defb 02fh,000h	; 865e
	defb 075h,002h	; 8660
	defb 000h,0ffh	; 8662
	defb 000h,0ffh	; 8664
	defb 071h,08eh	; 8666
	defb 0d7h,008h	; 8668
	defb 0fdh,000h	; 866a
	defb 0f3h,000h	; 866c
	defb 00eh,001h	; 866e
	defb 0f8h,007h	; 8670
	defb 000h,0ffh	; 8672
	defb 000h,0ffh	; 8674
	defb 0e0h,01fh	; 8676
	defb 020h,01fh	; 8678
	defb 0f8h,007h	; 867a
	defb 028h,0c7h	; 867c
	defb 038h,0c7h	; 867e
	defb 000h,0ffh	; 8680
	defb 000h,0ffh	; 8682
	defb 000h,0ffh	; 8684
	defb 000h,0ffh	; 8686
	defb 001h,0feh	; 8688
	defb 007h,0f8h	; 868a
	defb 01ch,0e0h	; 868c
	defb 071h,080h	; 868e
	defb 047h,080h	; 8690
	defb 041h,080h	; 8692
	defb 040h,080h	; 8694
	defb 040h,080h	; 8696
	defb 040h,080h	; 8698
	defb 041h,080h	; 869a
	defb 040h,080h	; 869c
	defb 041h,080h	; 869e
	defb 041h,080h	; 86a0
	defb 047h,080h	; 86a2
	defb 071h,080h	; 86a4
	defb 01ch,0e0h	; 86a6
	defb 007h,0f8h	; 86a8
	defb 001h,0feh	; 86aa
	defb 000h,0ffh	; 86ac
	defb 000h,0ffh	; 86ae
	defb 000h,0ffh	; 86b0
	defb 007h,0f8h	; 86b2
	defb 01ch,0e0h	; 86b4
	defb 071h,080h	; 86b6
	defb 0c6h,000h	; 86b8
	defb 01ch,000h	; 86ba
	defb 070h,000h	; 86bc
	defb 0e0h,000h	; 86be
	defb 0c0h,000h	; 86c0
	defb 000h,000h	; 86c2
	defb 000h,000h	; 86c4
	defb 000h,000h	; 86c6
	defb 000h,000h	; 86c8
	defb 000h,000h	; 86ca
	defb 000h,000h	; 86cc
	defb 000h,000h	; 86ce
	defb 000h,000h	; 86d0
	defb 0c0h,000h	; 86d2
	defb 0e0h,000h	; 86d4
	defb 070h,000h	; 86d6
	defb 01ch,000h	; 86d8
	defb 0c6h,000h	; 86da
	defb 071h,080h	; 86dc
	defb 01ch,0e0h	; 86de
	defb 007h,0f8h	; 86e0
	defb 0f0h,000h	; 86e2
	defb 050h,000h	; 86e4
	defb 0d0h,000h	; 86e6
	defb 05fh,000h	; 86e8
	defb 0d1h,000h	; 86ea
	defb 050h,000h	; 86ec
	defb 0d1h,000h	; 86ee
	defb 05fh,000h	; 86f0
	defb 050h,000h	; 86f2
	defb 0d0h,000h	; 86f4
	defb 050h,000h	; 86f6
	defb 0dfh,000h	; 86f8
	defb 057h,000h	; 86fa
	defb 0d2h,000h	; 86fc
	defb 057h,000h	; 86fe
	defb 0dfh,000h	; 8700
	defb 050h,000h	; 8702
	defb 0d0h,000h	; 8704
	defb 050h,000h	; 8706
	defb 0dfh,000h	; 8708
	defb 051h,000h	; 870a
	defb 0d0h,000h	; 870c
	defb 051h,000h	; 870e
	defb 0ffh,000h	; 8710
	defb 01dh,000h	; 8712
	defb 009h,000h	; 8714
	defb 01dh,000h	; 8716
	defb 0ffh,000h	; 8718
	defb 0c3h,000h	; 871a
	defb 081h,000h	; 871c
	defb 0c3h,000h	; 871e
	defb 0ffh,000h	; 8720
	defb 0e1h,000h	; 8722
	defb 041h,000h	; 8724
	defb 0e1h,000h	; 8726
	defb 0ffh,000h	; 8728
	defb 007h,000h	; 872a
	defb 003h,000h	; 872c
	defb 007h,000h	; 872e
	defb 0ffh,000h	; 8730
	defb 01dh,000h	; 8732
	defb 009h,000h	; 8734
	defb 01dh,000h	; 8736
	defb 0ffh,000h	; 8738
	defb 0c3h,000h	; 873a
	defb 081h,000h	; 873c
	defb 0c3h,000h	; 873e
	defb 07eh,081h	; 8740
	defb 0aah,000h	; 8742
	defb 0d5h,000h	; 8744
	defb 080h,000h	; 8746
	defb 0bfh,000h	; 8748
	defb 080h,000h	; 874a
	defb 0bfh,000h	; 874c
	defb 080h,000h	; 874e
	defb 0bfh,000h	; 8750
	defb 080h,000h	; 8752
	defb 080h,000h	; 8754
	defb 080h,000h	; 8756
	defb 0c1h,000h	; 8758
	defb 0a3h,000h	; 875a
	defb 0d3h,000h	; 875c
	defb 068h,080h	; 875e
	defb 03fh,0c0h	; 8760
	defb 0ach,003h	; 8762
	defb 054h,003h	; 8764
	defb 004h,003h	; 8766
	defb 0f4h,003h	; 8768
	defb 004h,003h	; 876a
	defb 0f4h,003h	; 876c
	defb 004h,003h	; 876e
	defb 0f4h,003h	; 8770
	defb 004h,003h	; 8772
	defb 064h,003h	; 8774
	defb 0e4h,003h	; 8776
	defb 0e4h,003h	; 8778
	defb 0cch,003h	; 877a
	defb 098h,007h	; 877c
	defb 030h,00fh	; 877e
	defb 0e0h,01fh	; 8780
	defb 023h,0c0h	; 8782
	defb 021h,0c0h	; 8784
	defb 030h,0c0h	; 8786
	defb 01fh,0e0h	; 8788
	defb 011h,0e0h	; 878a
	defb 011h,0e0h	; 878c
	defb 011h,0e0h	; 878e
	defb 01fh,0e0h	; 8790
	defb 01fh,0e0h	; 8792
	defb 011h,0e0h	; 8794
	defb 011h,0e0h	; 8796
	defb 071h,080h	; 8798
	defb 059h,080h	; 879a
	defb 051h,080h	; 879c
	defb 041h,080h	; 879e
	defb 061h,080h	; 87a0
	defb 031h,0c0h	; 87a2
	defb 011h,0e0h	; 87a4
	defb 011h,0e0h	; 87a6
	defb 011h,0e0h	; 87a8
	defb 01ah,0e0h	; 87aa
	defb 008h,0f0h	; 87ac
	defb 00dh,0f0h	; 87ae
	defb 007h,0f8h	; 87b0
	defb 024h,018h	; 87b2
	defb 024h,018h	; 87b4
	defb 066h,018h	; 87b6
	defb 0c3h,03ch	; 87b8
	defb 042h,03ch	; 87ba
	defb 042h,03ch	; 87bc
	defb 042h,03ch	; 87be
	defb 0c3h,03ch	; 87c0
	defb 0c3h,03ch	; 87c2
	defb 042h,03ch	; 87c4
	defb 042h,03ch	; 87c6
	defb 07eh,000h	; 87c8
	defb 0dbh,000h	; 87ca
	defb 05ah,000h	; 87cc
	defb 018h,000h	; 87ce
	defb 03ch,000h	; 87d0
	defb 066h,018h	; 87d2
	defb 042h,03ch	; 87d4
	defb 042h,03ch	; 87d6
	defb 042h,03ch	; 87d8
	defb 0c3h,03ch	; 87da
	defb 081h,07eh	; 87dc
	defb 081h,07eh	; 87de
	defb 000h,0ffh	; 87e0
	defb 064h,003h	; 87e2
	defb 024h,003h	; 87e4
	defb 00ch,003h	; 87e6
	defb 0f8h,007h	; 87e8
	defb 028h,007h	; 87ea
	defb 028h,007h	; 87ec
	defb 028h,007h	; 87ee
	defb 0f8h,007h	; 87f0
	defb 0f8h,007h	; 87f2
	defb 028h,007h	; 87f4
	defb 028h,007h	; 87f6
	defb 02eh,001h	; 87f8
	defb 03ah,001h	; 87fa
	defb 02ah,001h	; 87fc
	defb 022h,001h	; 87fe
	defb 026h,001h	; 8800
	defb 02ch,003h	; 8802
	defb 028h,007h	; 8804
	defb 028h,007h	; 8806
	defb 028h,007h	; 8808
	defb 058h,007h	; 880a
	defb 010h,00fh	; 880c
	defb 0b0h,00fh	; 880e
	defb 0e0h,01fh	; 8810
	defb 01fh,0e0h	; 8812
	defb 030h,0c0h	; 8814
	defb 020h,0c0h	; 8816
	defb 030h,0c0h	; 8818
	defb 020h,0c0h	; 881a
	defb 030h,0c0h	; 881c
	defb 020h,0c0h	; 881e
	defb 030h,0c0h	; 8820
	defb 020h,0c0h	; 8822
	defb 030h,0c0h	; 8824
	defb 020h,0c0h	; 8826
	defb 030h,0c0h	; 8828
	defb 020h,0c0h	; 882a
	defb 030h,0c0h	; 882c
	defb 020h,0c0h	; 882e
	defb 030h,0c0h	; 8830
	defb 020h,0c0h	; 8832
	defb 030h,0c0h	; 8834
	defb 068h,080h	; 8836
	defb 044h,080h	; 8838
	defb 062h,080h	; 883a
	defb 031h,0c0h	; 883c
	defb 01bh,0e0h	; 883e
	defb 00eh,0f1h	; 8840
	defb 0ffh,000h	; 8842
	defb 000h,000h	; 8844
	defb 000h,000h	; 8846
	defb 0c0h,000h	; 8848
	defb 061h,000h	; 884a
	defb 033h,000h	; 884c
	defb 012h,000h	; 884e
	defb 000h,000h	; 8850
	defb 000h,000h	; 8852
	defb 012h,000h	; 8854
	defb 033h,000h	; 8856
	defb 061h,000h	; 8858
	defb 0c0h,000h	; 885a
	defb 000h,000h	; 885c
	defb 000h,000h	; 885e
	defb 000h,000h	; 8860
	defb 000h,000h	; 8862
	defb 003h,000h	; 8864
	defb 00fh,000h	; 8866
	defb 00eh,000h	; 8868
	defb 000h,000h	; 886a
	defb 001h,000h	; 886c
	defb 087h,000h	; 886e
	defb 0fch,003h	; 8870
	defb 0fch,003h	; 8872
	defb 006h,001h	; 8874
	defb 002h,001h	; 8876
	defb 0c2h,001h	; 8878
	defb 082h,001h	; 887a
	defb 002h,001h	; 887c
	defb 002h,001h	; 887e
	defb 002h,001h	; 8880
	defb 002h,001h	; 8882
	defb 002h,001h	; 8884
	defb 002h,001h	; 8886
	defb 082h,001h	; 8888
	defb 0c2h,001h	; 888a
	defb 002h,001h	; 888c
	defb 002h,001h	; 888e
	defb 032h,001h	; 8890
	defb 0f2h,001h	; 8892
	defb 0e2h,001h	; 8894
	defb 086h,001h	; 8896
	defb 01ch,003h	; 8898
	defb 070h,00fh	; 889a
	defb 0c0h,03fh	; 889c
	defb 000h,0ffh	; 889e
	defb 000h,0ffh	; 88a0
	defb 000h,0ffh	; 88a2
	defb 000h,0ffh	; 88a4
	defb 03ch,0c3h	; 88a6
	defb 076h,081h	; 88a8
	defb 062h,081h	; 88aa
	defb 062h,081h	; 88ac
	defb 076h,081h	; 88ae
	defb 03ch,0c3h	; 88b0
	defb 000h,0ffh	; 88b2
	defb 07fh,080h	; 88b4
	defb 0c0h,000h	; 88b6
	defb 0bfh,000h	; 88b8
	defb 0b5h,000h	; 88ba
	defb 0aah,000h	; 88bc
	defb 0b5h,000h	; 88be
	defb 0aah,000h	; 88c0
	defb 0b5h,000h	; 88c2
	defb 0aah,000h	; 88c4
	defb 0b5h,000h	; 88c6
	defb 0aah,000h	; 88c8
	defb 0b7h,000h	; 88ca
	defb 0aeh,000h	; 88cc
	defb 0bch,000h	; 88ce
	defb 0b8h,000h	; 88d0
	defb 0b8h,000h	; 88d2
	defb 0a8h,000h	; 88d4
	defb 0b4h,000h	; 88d6
	defb 0aah,000h	; 88d8
	defb 0b5h,000h	; 88da
	defb 0bfh,000h	; 88dc
	defb 0c0h,000h	; 88de
	defb 07fh,080h	; 88e0
	defb 0ffh,000h	; 88e2
	defb 000h,000h	; 88e4
	defb 0ffh,000h	; 88e6
	defb 057h,000h	; 88e8
	defb 0aeh,000h	; 88ea
	defb 05ch,000h	; 88ec
	defb 0bch,000h	; 88ee
	defb 054h,000h	; 88f0
	defb 0aah,000h	; 88f2
	defb 055h,000h	; 88f4
	defb 0aah,000h	; 88f6
	defb 0d5h,000h	; 88f8
	defb 0eah,000h	; 88fa
	defb 075h,000h	; 88fc
	defb 03ah,000h	; 88fe
	defb 03dh,000h	; 8900
	defb 02ah,000h	; 8902
	defb 055h,000h	; 8904
	defb 0aah,000h	; 8906
	defb 055h,000h	; 8908
	defb 0ffh,000h	; 890a
	defb 000h,000h	; 890c
	defb 0ffh,000h	; 890e
	defb 0feh,001h	; 8910
	defb 003h,000h	; 8912
	defb 0fdh,000h	; 8914
	defb 075h,000h	; 8916
	defb 03dh,000h	; 8918
	defb 01dh,000h	; 891a
	defb 01dh,000h	; 891c
	defb 015h,000h	; 891e
	defb 02dh,000h	; 8920
	defb 055h,000h	; 8922
	defb 0adh,000h	; 8924
	defb 055h,000h	; 8926
	defb 0adh,000h	; 8928
	defb 055h,000h	; 892a
	defb 0adh,000h	; 892c
	defb 055h,000h	; 892e
	defb 0adh,000h	; 8930
	defb 055h,000h	; 8932
	defb 0adh,000h	; 8934
	defb 055h,000h	; 8936
	defb 0fdh,000h	; 8938
	defb 003h,000h	; 893a
	defb 0feh,001h	; 893c
	defb 07fh,080h	; 893e
	defb 0c0h,000h	; 8940
	defb 0bfh,000h	; 8942
	defb 0b7h,000h	; 8944
	defb 0afh,000h	; 8946
	defb 0fdh,000h	; 8948
	defb 0f0h,000h	; 894a
	defb 083h,000h	; 894c
	defb 0efh,000h	; 894e
	defb 0b8h,000h	; 8950
	defb 0f8h,000h	; 8952
	defb 080h,000h	; 8954
	defb 0f8h,000h	; 8956
	defb 0f8h,000h	; 8958
	defb 0cfh,000h	; 895a
	defb 080h,000h	; 895c
	defb 0f1h,000h	; 895e
	defb 0bfh,000h	; 8960
	defb 0aah,000h	; 8962
	defb 0b5h,000h	; 8964
	defb 0bfh,000h	; 8966
	defb 0c0h,000h	; 8968
	defb 07fh,080h	; 896a
	defb 0ffh,000h	; 896c
	defb 000h,000h	; 896e
	defb 0ffh,000h	; 8970
	defb 0d5h,000h	; 8972
	defb 0eah,000h	; 8974
	defb 0f5h,000h	; 8976
	defb 07ah,000h	; 8978
	defb 02fh,000h	; 897a
	defb 087h,000h	; 897c
	defb 0ffh,000h	; 897e
	defb 074h,000h	; 8980
	defb 004h,000h	; 8982
	defb 074h,000h	; 8984
	defb 0ffh,000h	; 8986
	defb 02ah,000h	; 8988
	defb 055h,000h	; 898a
	defb 0aah,000h	; 898c
	defb 055h,000h	; 898e
	defb 0aah,000h	; 8990
	defb 055h,000h	; 8992
	defb 0ffh,000h	; 8994
	defb 000h,000h	; 8996
	defb 0ffh,000h	; 8998
	defb 0feh,001h	; 899a
	defb 003h,000h	; 899c
	defb 0fdh,000h	; 899e
	defb 055h,000h	; 89a0
	defb 0adh,000h	; 89a2
	defb 055h,000h	; 89a4
	defb 0adh,000h	; 89a6
	defb 0fdh,000h	; 89a8
	defb 0fdh,000h	; 89aa
	defb 0fdh,000h	; 89ac
	defb 0ddh,000h	; 89ae
	defb 0cdh,000h	; 89b0
	defb 0ddh,000h	; 89b2
	defb 0f5h,000h	; 89b4
	defb 0adh,000h	; 89b6
	defb 055h,000h	; 89b8
	defb 0adh,000h	; 89ba
	defb 055h,000h	; 89bc
	defb 0adh,000h	; 89be
	defb 055h,000h	; 89c0
	defb 0fdh,000h	; 89c2
	defb 003h,000h	; 89c4
	defb 0feh,001h	; 89c6
	defb 006h,0f8h	; 89c8
	defb 00eh,0f0h	; 89ca
	defb 02dh,0d0h	; 89cc
	defb 07fh,080h	; 89ce
	defb 0f9h,000h	; 89d0
	defb 0f9h,000h	; 89d2
	defb 017h,0e0h	; 89d4
	defb 01bh,0e0h	; 89d6
	defb 01bh,0e0h	; 89d8
	defb 00dh,0f0h	; 89da
	defb 00ch,0f0h	; 89dc
	defb 006h,0f8h	; 89de
	defb 003h,0fch	; 89e0
	defb 000h,0ffh	; 89e2
	defb 000h,0ffh	; 89e4
	defb 0ffh,000h	; 89e6
	defb 000h,000h	; 89e8
	defb 055h,000h	; 89ea
	defb 0ffh,000h	; 89ec
	defb 099h,000h	; 89ee
	defb 099h,000h	; 89f0
	defb 0ffh,000h	; 89f2
	defb 0f0h,000h	; 89f4
	defb 0e0h,000h	; 89f6
	defb 0e0h,000h	; 89f8
	defb 0f1h,000h	; 89fa
	defb 03ch,000h	; 89fc
	defb 081h,000h	; 89fe
	defb 0ffh,000h	; 8a00
	defb 000h,0ffh	; 8a02
	defb 060h,01fh	; 8a04
	defb 060h,01fh	; 8a06
	defb 034h,00bh	; 8a08
	defb 0feh,001h	; 8a0a
	defb 09fh,000h	; 8a0c
	defb 09fh,000h	; 8a0e
	defb 0e8h,007h	; 8a10
	defb 0d8h,007h	; 8a12
	defb 0d8h,007h	; 8a14
	defb 030h,00fh	; 8a16
	defb 030h,00fh	; 8a18
	defb 060h,01fh	; 8a1a
	defb 0c0h,03fh	; 8a1c
	defb 000h,0ffh	; 8a1e
	defb 000h,0ffh	; 8a20
	defb 006h,0f8h	; 8a22
	defb 00eh,0f0h	; 8a24
	defb 02dh,0d0h	; 8a26
	defb 07fh,080h	; 8a28
	defb 0f3h,000h	; 8a2a
	defb 0f3h,000h	; 8a2c
	defb 017h,0e0h	; 8a2e
	defb 01bh,0e0h	; 8a30
	defb 01bh,0e0h	; 8a32
	defb 00dh,0f0h	; 8a34
	defb 00ch,0f0h	; 8a36
	defb 006h,0f8h	; 8a38
	defb 003h,0fch	; 8a3a
	defb 000h,0ffh	; 8a3c
	defb 000h,0ffh	; 8a3e
	defb 0ffh,000h	; 8a40
	defb 000h,000h	; 8a42
	defb 055h,000h	; 8a44
	defb 0ffh,000h	; 8a46
	defb 033h,000h	; 8a48
	defb 033h,000h	; 8a4a
	defb 0ffh,000h	; 8a4c
	defb 0f0h,000h	; 8a4e
	defb 0e0h,000h	; 8a50
	defb 0e0h,000h	; 8a52
	defb 0f1h,000h	; 8a54
	defb 03ch,000h	; 8a56
	defb 081h,000h	; 8a58
	defb 0ffh,000h	; 8a5a
	defb 000h,0ffh	; 8a5c
	defb 060h,01fh	; 8a5e
	defb 060h,01fh	; 8a60
	defb 034h,00bh	; 8a62
	defb 0feh,001h	; 8a64
	defb 03fh,000h	; 8a66
	defb 03fh,000h	; 8a68
	defb 0e8h,007h	; 8a6a
	defb 0d8h,007h	; 8a6c
	defb 0d8h,007h	; 8a6e
	defb 030h,00fh	; 8a70
	defb 030h,00fh	; 8a72
	defb 060h,01fh	; 8a74
	defb 0c0h,03fh	; 8a76
	defb 000h,0ffh	; 8a78
	defb 000h,0ffh	; 8a7a
	defb 006h,0f8h	; 8a7c
	defb 00eh,0f0h	; 8a7e
	defb 02dh,0d0h	; 8a80
	defb 07fh,080h	; 8a82
	defb 0f6h,000h	; 8a84
	defb 0f6h,000h	; 8a86
	defb 017h,0e0h	; 8a88
	defb 01bh,0e0h	; 8a8a
	defb 01bh,0e0h	; 8a8c
	defb 00dh,0f0h	; 8a8e
	defb 00ch,0f0h	; 8a90
	defb 006h,0f8h	; 8a92
	defb 003h,0fch	; 8a94
	defb 000h,0ffh	; 8a96
	defb 000h,0ffh	; 8a98
	defb 0ffh,000h	; 8a9a
	defb 000h,000h	; 8a9c
	defb 055h,000h	; 8a9e
	defb 0ffh,000h	; 8aa0
	defb 066h,000h	; 8aa2
	defb 066h,000h	; 8aa4
	defb 0ffh,000h	; 8aa6
	defb 0f0h,000h	; 8aa8
	defb 0e0h,000h	; 8aaa
	defb 0e0h,000h	; 8aac
	defb 0f1h,000h	; 8aae
	defb 03ch,000h	; 8ab0
	defb 081h,000h	; 8ab2
	defb 0ffh,000h	; 8ab4
	defb 000h,0ffh	; 8ab6
	defb 060h,01fh	; 8ab8
	defb 060h,01fh	; 8aba
	defb 034h,00bh	; 8abc
	defb 0feh,001h	; 8abe
	defb 06fh,000h	; 8ac0
	defb 06fh,000h	; 8ac2
	defb 0e8h,007h	; 8ac4
	defb 0d8h,007h	; 8ac6
	defb 0d8h,007h	; 8ac8
	defb 030h,00fh	; 8aca
	defb 030h,00fh	; 8acc
	defb 060h,01fh	; 8ace
	defb 0c0h,03fh	; 8ad0
	defb 000h,0ffh	; 8ad2
	defb 000h,0ffh	; 8ad4
	defb 001h,0feh	; 8ad6
	defb 001h,0feh	; 8ad8
	defb 003h,0fch	; 8ada
	defb 003h,0fch	; 8adc
	defb 03eh,0c0h	; 8ade
	defb 07eh,080h	; 8ae0
	defb 00ch,0f0h	; 8ae2
	defb 01eh,0e0h	; 8ae4
	defb 01ch,0e0h	; 8ae6
	defb 007h,0f8h	; 8ae8
	defb 040h,0bfh	; 8aea
	defb 0c0h,03fh	; 8aec
	defb 020h,01fh	; 8aee
	defb 020h,01fh	; 8af0
	defb 05eh,001h	; 8af2
	defb 0ffh,000h	; 8af4
	defb 068h,007h	; 8af6
	defb 0fch,003h	; 8af8
	defb 06ch,003h	; 8afa
	defb 0f8h,007h	; 8afc
	defb 018h,0e7h	; 8afe
	defb 03ch,0c3h	; 8b00
	defb 066h,081h	; 8b02
	defb 0d3h,000h	; 8b04
	defb 07eh,081h	; 8b06
	defb 000h,0ffh	; 8b08
	defb 000h,0ffh	; 8b0a
	defb 01dh,0e0h	; 8b0c
	defb 01ch,0e0h	; 8b0e
	defb 01dh,0e0h	; 8b10
	defb 01ch,0e0h	; 8b12
	defb 01dh,0e0h	; 8b14
	defb 01ch,0e0h	; 8b16
	defb 01dh,0e0h	; 8b18
	defb 01ch,0e0h	; 8b1a
	defb 01dh,0e0h	; 8b1c
	defb 01ch,0e0h	; 8b1e
	defb 01dh,0e0h	; 8b20
	defb 01ch,0e0h	; 8b22
	defb 01dh,0e0h	; 8b24
	defb 01ch,0e0h	; 8b26
	defb 007h,0f8h	; 8b28
	defb 00ch,0f0h	; 8b2a
	defb 01bh,0e0h	; 8b2c
	defb 03bh,0c0h	; 8b2e
	defb 03ah,0c0h	; 8b30
	defb 03ah,0c0h	; 8b32
	defb 03ah,0c0h	; 8b34
	defb 03ah,0c0h	; 8b36
	defb 03ah,0c0h	; 8b38
	defb 03ah,0c0h	; 8b3a
	defb 03ah,0c0h	; 8b3c
	defb 03ah,0c0h	; 8b3e
	defb 03ah,0c0h	; 8b40
	defb 03ah,0c0h	; 8b42
	defb 03ah,0c0h	; 8b44
	defb 03bh,0c0h	; 8b46
	defb 03bh,0c0h	; 8b48
	defb 03ch,0c0h	; 8b4a
	defb 03fh,0c0h	; 8b4c
	defb 01fh,0e0h	; 8b4e
	defb 00fh,0f0h	; 8b50
	defb 0ffh,000h	; 8b52
	defb 000h,000h	; 8b54
	defb 0ffh,000h	; 8b56
	defb 000h,000h	; 8b58
	defb 01eh,000h	; 8b5a
	defb 03fh,000h	; 8b5c
	defb 07fh,000h	; 8b5e
	defb 079h,000h	; 8b60
	defb 070h,000h	; 8b62
	defb 07fh,000h	; 8b64
	defb 070h,000h	; 8b66
	defb 039h,000h	; 8b68
	defb 01eh,000h	; 8b6a
	defb 03dh,000h	; 8b6c
	defb 03fh,000h	; 8b6e
	defb 000h,000h	; 8b70
	defb 0ffh,000h	; 8b72
	defb 000h,000h	; 8b74
	defb 0ffh,000h	; 8b76
	defb 0ffh,000h	; 8b78
	defb 0ffh,000h	; 8b7a
	defb 0fch,003h	; 8b7c
	defb 006h,001h	; 8b7e
	defb 0fah,001h	; 8b80
	defb 01ah,001h	; 8b82
	defb 00ah,001h	; 8b84
	defb 00ah,001h	; 8b86
	defb 08ah,001h	; 8b88
	defb 08ah,001h	; 8b8a
	defb 08ah,001h	; 8b8c
	defb 08ah,001h	; 8b8e
	defb 08ah,001h	; 8b90
	defb 00ah,001h	; 8b92
	defb 00ah,001h	; 8b94
	defb 00ah,001h	; 8b96
	defb 00ah,001h	; 8b98
	defb 01ah,001h	; 8b9a
	defb 0fah,001h	; 8b9c
	defb 002h,001h	; 8b9e
	defb 0feh,001h	; 8ba0
	defb 0fch,003h	; 8ba2
	defb 0f0h,00fh	; 8ba4
	defb 00fh,0f0h	; 8ba6
	defb 018h,0e0h	; 8ba8
	defb 037h,0c0h	; 8baa
	defb 076h,080h	; 8bac
	defb 074h,080h	; 8bae
	defb 074h,080h	; 8bb0
	defb 074h,080h	; 8bb2
	defb 074h,080h	; 8bb4
	defb 075h,080h	; 8bb6
	defb 075h,080h	; 8bb8
	defb 075h,080h	; 8bba
	defb 074h,080h	; 8bbc
	defb 074h,080h	; 8bbe
	defb 074h,080h	; 8bc0
	defb 074h,080h	; 8bc2
	defb 076h,080h	; 8bc4
	defb 077h,080h	; 8bc6
	defb 078h,080h	; 8bc8
	defb 07fh,080h	; 8bca
	defb 03fh,0c0h	; 8bcc
	defb 01fh,0e0h	; 8bce
	defb 0ffh,000h	; 8bd0
	defb 000h,000h	; 8bd2
	defb 0ffh,000h	; 8bd4
	defb 0b0h,000h	; 8bd6
	defb 058h,000h	; 8bd8
	defb 05ch,000h	; 8bda
	defb 02eh,000h	; 8bdc
	defb 027h,000h	; 8bde
	defb 0ffh,000h	; 8be0
	defb 07fh,000h	; 8be2
	defb 07ch,000h	; 8be4
	defb 0beh,000h	; 8be6
	defb 0bfh,000h	; 8be8
	defb 05fh,000h	; 8bea
	defb 05fh,000h	; 8bec
	defb 02fh,000h	; 8bee
	defb 0ffh,000h	; 8bf0
	defb 000h,000h	; 8bf2
	defb 0ffh,000h	; 8bf4
	defb 0ffh,000h	; 8bf6
	defb 0ffh,000h	; 8bf8
	defb 0f8h,007h	; 8bfa
	defb 00ch,003h	; 8bfc
	defb 0f4h,003h	; 8bfe
	defb 034h,003h	; 8c00
	defb 014h,003h	; 8c02
	defb 014h,003h	; 8c04
	defb 014h,003h	; 8c06
	defb 014h,003h	; 8c08
	defb 094h,003h	; 8c0a
	defb 0d4h,003h	; 8c0c
	defb 014h,003h	; 8c0e
	defb 014h,003h	; 8c10
	defb 014h,003h	; 8c12
	defb 094h,003h	; 8c14
	defb 0d4h,003h	; 8c16
	defb 0b4h,003h	; 8c18
	defb 0f4h,003h	; 8c1a
	defb 004h,003h	; 8c1c
	defb 0fch,003h	; 8c1e
	defb 0f8h,007h	; 8c20
	defb 0e0h,01fh	; 8c22
	defb 00fh,0f0h	; 8c24
	defb 018h,0e0h	; 8c26
	defb 037h,0c0h	; 8c28
	defb 076h,080h	; 8c2a
	defb 074h,080h	; 8c2c
	defb 074h,080h	; 8c2e
	defb 060h,080h	; 8c30
	defb 05dh,080h	; 8c32
	defb 051h,080h	; 8c34
	defb 058h,080h	; 8c36
	defb 051h,080h	; 8c38
	defb 05dh,080h	; 8c3a
	defb 060h,080h	; 8c3c
	defb 075h,080h	; 8c3e
	defb 075h,080h	; 8c40
	defb 076h,080h	; 8c42
	defb 077h,080h	; 8c44
	defb 078h,080h	; 8c46
	defb 07fh,080h	; 8c48
	defb 03fh,0c0h	; 8c4a
	defb 01fh,0e0h	; 8c4c
	defb 0ffh,000h	; 8c4e
	defb 000h,000h	; 8c50
	defb 0ffh,000h	; 8c52
	defb 000h,000h	; 8c54
	defb 0ffh,000h	; 8c56
	defb 0ffh,000h	; 8c58
	defb 000h,000h	; 8c5a
	defb 049h,000h	; 8c5c
	defb 049h,000h	; 8c5e
	defb 089h,000h	; 8c60
	defb 049h,000h	; 8c62
	defb 05dh,000h	; 8c64
	defb 000h,000h	; 8c66
	defb 0ffh,000h	; 8c68
	defb 0ffh,000h	; 8c6a
	defb 000h,000h	; 8c6c
	defb 0ffh,000h	; 8c6e
	defb 000h,000h	; 8c70
	defb 0ffh,000h	; 8c72
	defb 0ffh,000h	; 8c74
	defb 0ffh,000h	; 8c76
	defb 0f8h,007h	; 8c78
	defb 00ch,003h	; 8c7a
	defb 0f4h,003h	; 8c7c
	defb 034h,003h	; 8c7e
	defb 094h,003h	; 8c80
	defb 094h,003h	; 8c82
	defb 002h,001h	; 8c84
	defb 054h,003h	; 8c86
	defb 054h,003h	; 8c88
	defb 09ch,003h	; 8c8a
	defb 054h,003h	; 8c8c
	defb 0dch,003h	; 8c8e
	defb 002h,001h	; 8c90
	defb 0d4h,003h	; 8c92
	defb 0d4h,003h	; 8c94
	defb 034h,003h	; 8c96
	defb 0f4h,003h	; 8c98
	defb 004h,003h	; 8c9a
	defb 0fch,003h	; 8c9c
	defb 0f8h,007h	; 8c9e
	defb 0e0h,01fh	; 8ca0
	defb 00fh,0f0h	; 8ca2
	defb 018h,0e0h	; 8ca4
	defb 037h,0c0h	; 8ca6
	defb 076h,080h	; 8ca8
	defb 074h,080h	; 8caa
	defb 074h,080h	; 8cac
	defb 074h,080h	; 8cae
	defb 075h,080h	; 8cb0
	defb 077h,080h	; 8cb2
	defb 077h,080h	; 8cb4
	defb 077h,080h	; 8cb6
	defb 077h,080h	; 8cb8
	defb 077h,080h	; 8cba
	defb 075h,080h	; 8cbc
	defb 074h,080h	; 8cbe
	defb 076h,080h	; 8cc0
	defb 077h,080h	; 8cc2
	defb 078h,080h	; 8cc4
	defb 07fh,080h	; 8cc6
	defb 03fh,0c0h	; 8cc8
	defb 01fh,0e0h	; 8cca
	defb 0ffh,000h	; 8ccc
	defb 000h,000h	; 8cce
	defb 0ffh,000h	; 8cd0
	defb 01ch,000h	; 8cd2
	defb 03eh,000h	; 8cd4
	defb 07fh,000h	; 8cd6
	defb 0ffh,000h	; 8cd8
	defb 0ffh,000h	; 8cda
	defb 0feh,000h	; 8cdc
	defb 0ffh,000h	; 8cde
	defb 0ffh,000h	; 8ce0
	defb 0feh,000h	; 8ce2
	defb 0fch,000h	; 8ce4
	defb 0ffh,000h	; 8ce6
	defb 0f7h,000h	; 8ce8
	defb 000h,000h	; 8cea
	defb 0ffh,000h	; 8cec
	defb 000h,000h	; 8cee
	defb 0ffh,000h	; 8cf0
	defb 0ffh,000h	; 8cf2
	defb 0ffh,000h	; 8cf4
	defb 0f8h,007h	; 8cf6
	defb 00ch,003h	; 8cf8
	defb 0f4h,003h	; 8cfa
	defb 034h,003h	; 8cfc
	defb 014h,003h	; 8cfe
	defb 014h,003h	; 8d00
	defb 094h,003h	; 8d02
	defb 0d4h,003h	; 8d04
	defb 0f4h,003h	; 8d06
	defb 0f4h,003h	; 8d08
	defb 074h,003h	; 8d0a
	defb 074h,003h	; 8d0c
	defb 0f4h,003h	; 8d0e
	defb 0d4h,003h	; 8d10
	defb 094h,003h	; 8d12
	defb 034h,003h	; 8d14
	defb 0f4h,003h	; 8d16
	defb 004h,003h	; 8d18
	defb 0fch,003h	; 8d1a
	defb 0f8h,007h	; 8d1c
	defb 0e0h,01fh	; 8d1e
	defb 000h,0ffh	; 8d20
	defb 000h,0e0h	; 8d22
	defb 009h,0e0h	; 8d24
	defb 017h,0e8h	; 8d26
	defb 003h,0fch	; 8d28
	defb 000h,0ffh	; 8d2a
	defb 000h,0ffh	; 8d2c
	defb 000h,0ffh	; 8d2e
	defb 000h,0ffh	; 8d30
	defb 000h,0ffh	; 8d32
	defb 000h,0ffh	; 8d34
	defb 000h,0ffh	; 8d36
	defb 000h,0ffh	; 8d38
	defb 042h,000h	; 8d3a
	defb 0f7h,000h	; 8d3c
	defb 0ffh,000h	; 8d3e
	defb 0e8h,000h	; 8d40
	defb 0ech,000h	; 8d42
	defb 07ch,080h	; 8d44
	defb 03dh,0c0h	; 8d46
	defb 00eh,0f1h	; 8d48
	defb 000h,0ffh	; 8d4a
	defb 000h,0ffh	; 8d4c
	defb 000h,0ffh	; 8d4e
	defb 000h,0ffh	; 8d50
	defb 0e0h,000h	; 8d52
	defb 0f4h,000h	; 8d54
	defb 023h,000h	; 8d56
	defb 07eh,000h	; 8d58
	defb 05fh,000h	; 8d5a
	defb 0ffh,000h	; 8d5c
	defb 09fh,060h	; 8d5e
	defb 00fh,0f0h	; 8d60
	defb 003h,0fch	; 8d62
	defb 001h,0feh	; 8d64
	defb 000h,0ffh	; 8d66
	defb 000h,0ffh	; 8d68
	defb 027h,000h	; 8d6a
	defb 085h,000h	; 8d6c
	defb 0f2h,000h	; 8d6e
	defb 0fdh,000h	; 8d70
	defb 007h,000h	; 8d72
	defb 0c3h,000h	; 8d74
	defb 006h,001h	; 8d76
	defb 08ch,003h	; 8d78
	defb 098h,007h	; 8d7a
	defb 0d0h,00fh	; 8d7c
	defb 0f0h,00fh	; 8d7e
	defb 000h,0ffh	; 8d80
	defb 000h,003h	; 8d82
	defb 040h,001h	; 8d84
	defb 0f2h,001h	; 8d86
	defb 0cch,001h	; 8d88
	defb 0f2h,00dh	; 8d8a
	defb 080h,07fh	; 8d8c
	defb 000h,0ffh	; 8d8e
	defb 000h,0ffh	; 8d90
	defb 000h,0ffh	; 8d92
	defb 000h,0ffh	; 8d94
	defb 000h,0ffh	; 8d96
	defb 000h,0ffh	; 8d98
	defb 000h,0ffh	; 8d9a
	defb 086h,000h	; 8d9c
	defb 0cfh,000h	; 8d9e
	defb 0feh,000h	; 8da0
	defb 038h,0c0h	; 8da2
	defb 01ch,0e0h	; 8da4
	defb 007h,0f8h	; 8da6
	defb 000h,0ffh	; 8da8
	defb 000h,0ffh	; 8daa
	defb 000h,000h	; 8dac
	defb 0cfh,000h	; 8dae
	defb 0bdh,000h	; 8db0
	defb 03eh,000h	; 8db2
	defb 0e7h,018h	; 8db4
	defb 080h,07fh	; 8db6
	defb 000h,0ffh	; 8db8
	defb 000h,0ffh	; 8dba
	defb 000h,01fh	; 8dbc
	defb 020h,001h	; 8dbe
	defb 0fah,001h	; 8dc0
	defb 07ch,003h	; 8dc2
	defb 0d0h,00fh	; 8dc4
	defb 000h,0ffh	; 8dc6
	defb 000h,0ffh	; 8dc8
	defb 000h,0ffh	; 8dca
	defb 000h,0ffh	; 8dcc
	defb 038h,0c7h	; 8dce
	defb 03fh,0c0h	; 8dd0
	defb 00eh,0f0h	; 8dd2
	defb 003h,0fch	; 8dd4
	defb 000h,0ffh	; 8dd6
	defb 000h,0ffh	; 8dd8
	defb 000h,0ffh	; 8dda
	defb 000h,0ffh	; 8ddc
	defb 000h,0ffh	; 8dde
	defb 000h,0ffh	; 8de0
	defb 000h,0ffh	; 8de2
	defb 000h,0ffh	; 8de4
	defb 000h,0ffh	; 8de6
	defb 000h,0ffh	; 8de8
	defb 000h,0ffh	; 8dea
	defb 000h,0ffh	; 8dec
	defb 000h,0ffh	; 8dee
	defb 000h,0ffh	; 8df0
	defb 000h,0ffh	; 8df2
	defb 000h,0ffh	; 8df4
	defb 000h,0ffh	; 8df6
	defb 000h,0ffh	; 8df8
	defb 000h,0ffh	; 8dfa
	defb 000h,0ffh	; 8dfc
	defb 000h,0ffh	; 8dfe
	defb 080h,07fh	; 8e00
	defb 0f9h,006h	; 8e02
	defb 0dfh,000h	; 8e04
	defb 08fh,000h	; 8e06
	defb 073h,080h	; 8e08
	defb 019h,0e0h	; 8e0a
	defb 00eh,0f0h	; 8e0c
	defb 006h,0f8h	; 8e0e
	defb 007h,0f8h	; 8e10
	defb 004h,0f8h	; 8e12
	defb 004h,0f8h	; 8e14
	defb 007h,0f8h	; 8e16
	defb 007h,0f8h	; 8e18
	defb 003h,0fch	; 8e1a
	defb 003h,0fch	; 8e1c
	defb 001h,0feh	; 8e1e
	defb 000h,0ffh	; 8e20
	defb 000h,0ffh	; 8e22
	defb 000h,0ffh	; 8e24
	defb 000h,0ffh	; 8e26
	defb 007h,0f8h	; 8e28
	defb 01eh,0e0h	; 8e2a
	defb 035h,0c0h	; 8e2c
	defb 01bh,0e0h	; 8e2e
	defb 03ch,0c0h	; 8e30
	defb 07ah,080h	; 8e32
	defb 0cdh,000h	; 8e34
	defb 0eeh,000h	; 8e36
	defb 0b6h,000h	; 8e38
	defb 037h,000h	; 8e3a
	defb 067h,000h	; 8e3c
	defb 0eeh,000h	; 8e3e
	defb 093h,000h	; 8e40
	defb 03ah,000h	; 8e42
	defb 0fbh,000h	; 8e44
	defb 0fah,000h	; 8e46
	defb 0fbh,000h	; 8e48
	defb 0f6h,000h	; 8e4a
	defb 0efh,000h	; 8e4c
	defb 0b9h,000h	; 8e4e
	defb 0e0h,000h	; 8e50
	defb 070h,080h	; 8e52
	defb 01ch,0e0h	; 8e54
	defb 007h,0f8h	; 8e56
	defb 0c0h,03fh	; 8e58
	defb 0f0h,00fh	; 8e5a
	defb 0f8h,007h	; 8e5c
	defb 07dh,002h	; 8e5e
	defb 03fh,000h	; 8e60
	defb 07fh,000h	; 8e62
	defb 01ch,000h	; 8e64
	defb 03fh,000h	; 8e66
	defb 07fh,000h	; 8e68
	defb 0ffh,000h	; 8e6a
	defb 0bfh,000h	; 8e6c
	defb 03eh,000h	; 8e6e
	defb 0bfh,000h	; 8e70
	defb 0ddh,000h	; 8e72
	defb 09ch,000h	; 8e74
	defb 05eh,000h	; 8e76
	defb 08bh,000h	; 8e78
	defb 047h,000h	; 8e7a
	defb 0c6h,000h	; 8e7c
	defb 078h,000h	; 8e7e
	defb 030h,000h	; 8e80
	defb 023h,000h	; 8e82
	defb 03eh,001h	; 8e84
	defb 0e0h,01fh	; 8e86
	defb 000h,0ffh	; 8e88
	defb 003h,0fch	; 8e8a
	defb 003h,0fch	; 8e8c
	defb 0f7h,008h	; 8e8e
	defb 0bfh,000h	; 8e90
	defb 07dh,000h	; 8e92
	defb 0eeh,000h	; 8e94
	defb 0c7h,000h	; 8e96
	defb 0e3h,000h	; 8e98
	defb 0ffh,000h	; 8e9a
	defb 0fch,000h	; 8e9c
	defb 0c1h,000h	; 8e9e
	defb 0e7h,000h	; 8ea0
	defb 0feh,001h	; 8ea2
	defb 076h,001h	; 8ea4
	defb 00ch,003h	; 8ea6
	defb 03eh,001h	; 8ea8
	defb 0eeh,001h	; 8eaa
	defb 01bh,000h	; 8eac
	defb 03dh,000h	; 8eae
	defb 0ffh,000h	; 8eb0
	defb 086h,079h	; 8eb2
	defb 000h,0ffh	; 8eb4
	defb 000h,0ffh	; 8eb6
	defb 000h,0ffh	; 8eb8
	defb 0c0h,03fh	; 8eba
	defb 0a0h,01fh	; 8ebc
	defb 0a0h,01fh	; 8ebe
	defb 0a0h,01fh	; 8ec0
	defb 040h,03fh	; 8ec2
	defb 080h,07fh	; 8ec4
	defb 000h,0ffh	; 8ec6
	defb 0deh,021h	; 8ec8
	defb 0f6h,001h	; 8eca
	defb 038h,007h	; 8ecc
	defb 0c0h,03fh	; 8ece
	defb 000h,0ffh	; 8ed0
	defb 000h,0ffh	; 8ed2
	defb 000h,0ffh	; 8ed4
	defb 000h,0ffh	; 8ed6
	defb 000h,0ffh	; 8ed8
	defb 000h,0ffh	; 8eda
	defb 000h,0ffh	; 8edc
	defb 000h,0ffh	; 8ede
	defb 000h,0ffh	; 8ee0
	defb 000h,0ffh	; 8ee2
	defb 000h,0ffh	; 8ee4
	defb 000h,0ffh	; 8ee6
	defb 078h,087h	; 8ee8
	defb 0a7h,000h	; 8eea
	defb 0b0h,000h	; 8eec
	defb 090h,000h	; 8eee
	defb 049h,080h	; 8ef0
	defb 045h,080h	; 8ef2
	defb 022h,0c0h	; 8ef4
	defb 011h,0e0h	; 8ef6
	defb 00ch,0f0h	; 8ef8
	defb 002h,0fch	; 8efa
	defb 001h,0feh	; 8efc
	defb 001h,0feh	; 8efe
	defb 000h,0ffh	; 8f00
	defb 000h,0ffh	; 8f02
	defb 000h,0ffh	; 8f04
	defb 000h,0ffh	; 8f06
	defb 000h,0ffh	; 8f08
	defb 000h,0ffh	; 8f0a
	defb 000h,0ffh	; 8f0c
	defb 000h,0ffh	; 8f0e
	defb 000h,0ffh	; 8f10
	defb 000h,0ffh	; 8f12
	defb 000h,0ffh	; 8f14
	defb 000h,0ffh	; 8f16
	defb 043h,0bch	; 8f18
	defb 0bch,040h	; 8f1a
	defb 043h,000h	; 8f1c
	defb 0fdh,000h	; 8f1e
	defb 0e3h,000h	; 8f20
	defb 081h,000h	; 8f22
	defb 003h,000h	; 8f24
	defb 087h,000h	; 8f26
	defb 01eh,000h	; 8f28
	defb 07ch,000h	; 8f2a
	defb 0beh,000h	; 8f2c
	defb 05fh,000h	; 8f2e
	defb 0a3h,000h	; 8f30
	defb 0b8h,000h	; 8f32
	defb 047h,080h	; 8f34
	defb 039h,0c0h	; 8f36
	defb 006h,0f8h	; 8f38
	defb 001h,0feh	; 8f3a
	defb 000h,0ffh	; 8f3c
	defb 000h,0ffh	; 8f3e
	defb 000h,0ffh	; 8f40
	defb 000h,0ffh	; 8f42
	defb 000h,0ffh	; 8f44
	defb 000h,0ffh	; 8f46
	defb 018h,0e7h	; 8f48
	defb 0e7h,000h	; 8f4a
	defb 031h,000h	; 8f4c
	defb 0dch,000h	; 8f4e
	defb 0feh,000h	; 8f50
	defb 08fh,000h	; 8f52
	defb 080h,000h	; 8f54
	defb 000h,000h	; 8f56
	defb 001h,000h	; 8f58
	defb 003h,000h	; 8f5a
	defb 006h,000h	; 8f5c
	defb 0dch,000h	; 8f5e
	defb 0f3h,000h	; 8f60
	defb 007h,000h	; 8f62
	defb 01fh,000h	; 8f64
	defb 0dfh,000h	; 8f66
	defb 006h,000h	; 8f68
	defb 0f0h,000h	; 8f6a
	defb 00fh,0f0h	; 8f6c
	defb 000h,0ffh	; 8f6e
	defb 000h,0ffh	; 8f70
	defb 000h,0ffh	; 8f72
	defb 000h,0ffh	; 8f74
	defb 000h,0ffh	; 8f76
	defb 000h,0ffh	; 8f78
	defb 07ch,083h	; 8f7a
	defb 08fh,000h	; 8f7c
	defb 0c4h,000h	; 8f7e
	defb 0e6h,000h	; 8f80
	defb 0f7h,000h	; 8f82
	defb 0ffh,000h	; 8f84
	defb 0feh,000h	; 8f86
	defb 0ffh,000h	; 8f88
	defb 01fh,000h	; 8f8a
	defb 017h,000h	; 8f8c
	defb 0fbh,000h	; 8f8e
	defb 0fbh,000h	; 8f90
	defb 0f2h,000h	; 8f92
	defb 0c6h,000h	; 8f94
	defb 08ch,000h	; 8f96
	defb 001h,000h	; 8f98
	defb 060h,000h	; 8f9a
	defb 080h,000h	; 8f9c
	defb 07ch,080h	; 8f9e
	defb 003h,0fch	; 8fa0
	defb 000h,0ffh	; 8fa2
	defb 000h,0ffh	; 8fa4
	defb 000h,0ffh	; 8fa6
	defb 00fh,0f0h	; 8fa8
	defb 019h,0e0h	; 8faa
	defb 0b6h,040h	; 8fac
	defb 0ech,000h	; 8fae
	defb 079h,000h	; 8fb0
	defb 05bh,000h	; 8fb2
	defb 06fh,000h	; 8fb4
	defb 0d6h,000h	; 8fb6
	defb 0e5h,000h	; 8fb8
	defb 0f3h,000h	; 8fba
	defb 0ebh,000h	; 8fbc
	defb 0f9h,000h	; 8fbe
	defb 0fdh,000h	; 8fc0
	defb 07ah,000h	; 8fc2
	defb 07eh,000h	; 8fc4
	defb 0ceh,000h	; 8fc6
	defb 08fh,000h	; 8fc8
	defb 013h,000h	; 8fca
	defb 003h,000h	; 8fcc
	defb 005h,000h	; 8fce
	defb 0c1h,000h	; 8fd0
	defb 039h,0c0h	; 8fd2
	defb 004h,0f8h	; 8fd4
	defb 003h,0fch	; 8fd6
	defb 000h,0ffh	; 8fd8
	defb 080h,07fh	; 8fda
	defb 080h,07fh	; 8fdc
	defb 080h,07fh	; 8fde
	defb 0c0h,03fh	; 8fe0
	defb 0e0h,01fh	; 8fe2
	defb 030h,00fh	; 8fe4
	defb 0d0h,00fh	; 8fe6
	defb 090h,00fh	; 8fe8
	defb 030h,00fh	; 8fea
	defb 060h,01fh	; 8fec
	defb 0c0h,03fh	; 8fee
	defb 0c0h,03fh	; 8ff0
	defb 0c0h,03fh	; 8ff2
	defb 040h,03fh	; 8ff4
	defb 060h,01fh	; 8ff6
	defb 020h,01fh	; 8ff8
	defb 020h,01fh	; 8ffa
	defb 010h,00fh	; 8ffc
	defb 090h,00fh	; 8ffe
	defb 0d0h,00fh	; 9000
	defb 0d0h,00fh	; 9002
	defb 010h,00fh	; 9004
	defb 060h,01fh	; 9006
	defb 000h,0ffh	; 9008
	defb 000h,0ffh	; 900a
	defb 000h,0ffh	; 900c
	defb 000h,0ffh	; 900e
	defb 000h,0ffh	; 9010
	defb 000h,0ffh	; 9012
	defb 001h,0feh	; 9014
	defb 006h,0f8h	; 9016
	defb 008h,0f0h	; 9018
	defb 073h,080h	; 901a
	defb 087h,000h	; 901c
	defb 073h,000h	; 901e
	defb 07ah,000h	; 9020
	defb 072h,000h	; 9022
	defb 087h,000h	; 9024
	defb 073h,080h	; 9026
	defb 008h,0f0h	; 9028
	defb 006h,0f8h	; 902a
	defb 001h,0feh	; 902c
	defb 000h,0ffh	; 902e
	defb 000h,0ffh	; 9030
	defb 000h,0ffh	; 9032
	defb 000h,0ffh	; 9034
	defb 000h,0ffh	; 9036
	defb 01fh,0e0h	; 9038
	defb 020h,0c0h	; 903a
	defb 043h,080h	; 903c
	defb 046h,081h	; 903e
	defb 087h,000h	; 9040
	defb 080h,000h	; 9042
	defb 08fh,000h	; 9044
	defb 07fh,000h	; 9046
	defb 0c3h,000h	; 9048
	defb 0fch,000h	; 904a
	defb 0feh,000h	; 904c
	defb 03fh,000h	; 904e
	defb 01fh,000h	; 9050
	defb 00ch,000h	; 9052
	defb 003h,000h	; 9054
	defb 0c0h,000h	; 9056
	defb 0f1h,000h	; 9058
	defb 03fh,000h	; 905a
	defb 082h,000h	; 905c
	defb 080h,000h	; 905e
	defb 087h,000h	; 9060
	defb 047h,080h	; 9062
	defb 043h,080h	; 9064
	defb 020h,0c0h	; 9066
	defb 000h,0ffh	; 9068
	defb 080h,07fh	; 906a
	defb 000h,0ffh	; 906c
	defb 000h,0ffh	; 906e
	defb 080h,07fh	; 9070
	defb 060h,01fh	; 9072
	defb 018h,007h	; 9074
	defb 0cch,003h	; 9076
	defb 0e3h,000h	; 9078
	defb 0f0h,000h	; 907a
	defb 037h,000h	; 907c
	defb 0f7h,000h	; 907e
	defb 0f3h,000h	; 9080
	defb 007h,000h	; 9082
	defb 0e7h,000h	; 9084
	defb 060h,000h	; 9086
	defb 0c3h,000h	; 9088
	defb 08ch,003h	; 908a
	defb 010h,00fh	; 908c
	defb 060h,01fh	; 908e
	defb 080h,07fh	; 9090
	defb 000h,0ffh	; 9092
	defb 080h,07fh	; 9094
	defb 0c0h,03fh	; 9096
	defb 000h,0ffh	; 9098
	defb 001h,0feh	; 909a
	defb 002h,0fch	; 909c
	defb 004h,0f8h	; 909e
	defb 004h,0f8h	; 90a0
	defb 004h,0f8h	; 90a2
	defb 004h,0f8h	; 90a4
	defb 004h,0f8h	; 90a6
	defb 00dh,0f0h	; 90a8
	defb 00bh,0f0h	; 90aa
	defb 012h,0e0h	; 90ac
	defb 037h,0c0h	; 90ae
	defb 027h,0c0h	; 90b0
	defb 06fh,080h	; 90b2
	defb 043h,080h	; 90b4
	defb 0b3h,000h	; 90b6
	defb 0bdh,000h	; 90b8
	defb 0bbh,000h	; 90ba
	defb 040h,080h	; 90bc
	defb 03fh,0c0h	; 90be
	defb 000h,0ffh	; 90c0
	defb 000h,0ffh	; 90c2
	defb 000h,0ffh	; 90c4
	defb 000h,0ffh	; 90c6
	defb 0d0h,00fh	; 90c8
	defb 020h,01fh	; 90ca
	defb 060h,01fh	; 90cc
	defb 07eh,001h	; 90ce
	defb 021h,000h	; 90d0
	defb 01eh,000h	; 90d2
	defb 07fh,000h	; 90d4
	defb 0ffh,000h	; 90d6
	defb 0c4h,000h	; 90d8
	defb 03bh,000h	; 90da
	defb 0ffh,000h	; 90dc
	defb 0fch,000h	; 90de
	defb 0f3h,000h	; 90e0
	defb 09fh,000h	; 90e2
	defb 004h,000h	; 90e4
	defb 000h,000h	; 90e6
	defb 0c3h,000h	; 90e8
	defb 0ffh,000h	; 90ea
	defb 068h,000h	; 90ec
	defb 000h,000h	; 90ee
	defb 0fch,000h	; 90f0
	defb 002h,0fch	; 90f2
	defb 001h,0feh	; 90f4
	defb 000h,0ffh	; 90f6
	defb 000h,0ffh	; 90f8
	defb 000h,0ffh	; 90fa
	defb 018h,0e7h	; 90fc
	defb 024h,0c3h	; 90fe
	defb 0deh,001h	; 9100
	defb 01eh,001h	; 9102
	defb 03fh,000h	; 9104
	defb 097h,000h	; 9106
	defb 0ceh,000h	; 9108
	defb 0c5h,000h	; 910a
	defb 001h,000h	; 910c
	defb 0e6h,001h	; 910e
	defb 0f4h,003h	; 9110
	defb 034h,003h	; 9112
	defb 064h,003h	; 9114
	defb 0ech,003h	; 9116
	defb 0c8h,007h	; 9118
	defb 018h,007h	; 911a
	defb 03eh,001h	; 911c
	defb 01dh,000h	; 911e
	defb 002h,001h	; 9120
	defb 004h,003h	; 9122
	defb 0f8h,007h	; 9124
	defb 000h,0ffh	; 9126
	defb 000h,0ffh	; 9128
	defb 000h,0ffh	; 912a
	defb 000h,0ffh	; 912c
	defb 000h,0ffh	; 912e
	defb 01fh,0e0h	; 9130
	defb 060h,080h	; 9132
	defb 05bh,080h	; 9134
	defb 0bdh,000h	; 9136
	defb 0b3h,000h	; 9138
	defb 043h,080h	; 913a
	defb 02fh,0c0h	; 913c
	defb 026h,0c0h	; 913e
	defb 016h,0e0h	; 9140
	defb 013h,0e0h	; 9142
	defb 00bh,0f0h	; 9144
	defb 009h,0f0h	; 9146
	defb 008h,0f0h	; 9148
	defb 008h,0f0h	; 914a
	defb 008h,0f0h	; 914c
	defb 008h,0f0h	; 914e
	defb 004h,0f8h	; 9150
	defb 004h,0f8h	; 9152
	defb 003h,0fch	; 9154
	defb 000h,0ffh	; 9156
	defb 003h,0fch	; 9158
	defb 004h,0f8h	; 915a
	defb 008h,0f0h	; 915c
	defb 0f0h,000h	; 915e
	defb 001h,000h	; 9160
	defb 068h,000h	; 9162
	defb 0ffh,000h	; 9164
	defb 0c7h,000h	; 9166
	defb 0f9h,000h	; 9168
	defb 0feh,000h	; 916a
	defb 03eh,000h	; 916c
	defb 01fh,000h	; 916e
	defb 013h,000h	; 9170
	defb 03ch,000h	; 9172
	defb 01fh,000h	; 9174
	defb 087h,000h	; 9176
	defb 0e1h,000h	; 9178
	defb 07fh,000h	; 917a
	defb 09eh,000h	; 917c
	defb 0e1h,000h	; 917e
	defb 0beh,041h	; 9180
	defb 040h,03fh	; 9182
	defb 020h,01fh	; 9184
	defb 0e0h,01fh	; 9186
	defb 0e0h,01fh	; 9188
	defb 010h,00fh	; 918a
	defb 008h,007h	; 918c
	defb 0f4h,003h	; 918e
	defb 0dch,023h	; 9190
	defb 060h,01fh	; 9192
	defb 018h,007h	; 9194
	defb 0c8h,007h	; 9196
	defb 0ech,003h	; 9198
	defb 0e4h,003h	; 919a
	defb 074h,003h	; 919c
	defb 0f4h,003h	; 919e
	defb 0e4h,003h	; 91a0
	defb 0c4h,003h	; 91a2
	defb 008h,007h	; 91a4
	defb 084h,003h	; 91a6
	defb 092h,001h	; 91a8
	defb 02dh,000h	; 91aa
	defb 03dh,000h	; 91ac
	defb 0beh,001h	; 91ae
	defb 048h,087h	; 91b0
	defb 030h,0cfh	; 91b2
	defb 000h,0ffh	; 91b4
	defb 000h,0ffh	; 91b6
	defb 000h,0ffh	; 91b8
	defb 000h,0ffh	; 91ba
	defb 000h,0ffh	; 91bc
	defb 000h,0ffh	; 91be
	defb 010h,0efh	; 91c0
	defb 000h,0ffh	; 91c2
	defb 000h,0ffh	; 91c4
	defb 000h,0ffh	; 91c6
	defb 000h,0ffh	; 91c8
	defb 001h,0feh	; 91ca
	defb 001h,0feh	; 91cc
	defb 003h,0fch	; 91ce
	defb 007h,0f8h	; 91d0
	defb 005h,0f8h	; 91d2
	defb 00ah,0f0h	; 91d4
	defb 008h,0f0h	; 91d6
	defb 00ah,0f0h	; 91d8
	defb 004h,0f8h	; 91da
	defb 002h,0fch	; 91dc
	defb 001h,0feh	; 91de
	defb 000h,0ffh	; 91e0
	defb 000h,0ffh	; 91e2
	defb 000h,0ffh	; 91e4
	defb 000h,0ffh	; 91e6
	defb 000h,0ffh	; 91e8
	defb 000h,0ffh	; 91ea
	defb 000h,0ffh	; 91ec
	defb 000h,0ffh	; 91ee
	defb 000h,0ffh	; 91f0
	defb 03fh,0c0h	; 91f2
	defb 0e0h,000h	; 91f4
	defb 09fh,000h	; 91f6
	defb 060h,000h	; 91f8
	defb 000h,000h	; 91fa
	defb 080h,000h	; 91fc
	defb 0eah,000h	; 91fe
	defb 0d0h,000h	; 9200
	defb 0a0h,000h	; 9202
	defb 040h,000h	; 9204
	defb 0a0h,000h	; 9206
	defb 040h,000h	; 9208
	defb 020h,000h	; 920a
	defb 080h,000h	; 920c
	defb 048h,080h	; 920e
	defb 030h,0c0h	; 9210
	defb 00ch,0f0h	; 9212
	defb 003h,0fch	; 9214
	defb 000h,0ffh	; 9216
	defb 000h,0ffh	; 9218
	defb 000h,0ffh	; 921a
	defb 0ffh,000h	; 921c
	defb 000h,000h	; 921e
	defb 0ffh,000h	; 9220
	defb 000h,000h	; 9222
	defb 000h,000h	; 9224
	defb 000h,000h	; 9226
	defb 000h,000h	; 9228
	defb 080h,000h	; 922a
	defb 00fh,000h	; 922c
	defb 010h,000h	; 922e
	defb 02fh,000h	; 9230
	defb 02fh,000h	; 9232
	defb 05fh,000h	; 9234
	defb 05fh,000h	; 9236
	defb 05fh,000h	; 9238
	defb 05fh,000h	; 923a
	defb 02eh,000h	; 923c
	defb 02fh,000h	; 923e
	defb 017h,000h	; 9240
	defb 0c1h,000h	; 9242
	defb 038h,0c0h	; 9244
	defb 007h,0f8h	; 9246
	defb 080h,07fh	; 9248
	defb 07ch,003h	; 924a
	defb 083h,000h	; 924c
	defb 078h,000h	; 924e
	defb 006h,000h	; 9250
	defb 001h,000h	; 9252
	defb 000h,000h	; 9254
	defb 000h,000h	; 9256
	defb 0ffh,000h	; 9258
	defb 000h,000h	; 925a
	defb 0ffh,000h	; 925c
	defb 0ffh,000h	; 925e
	defb 0ffh,000h	; 9260
	defb 0ffh,000h	; 9262
	defb 0ffh,000h	; 9264
	defb 0ffh,000h	; 9266
	defb 0ffh,000h	; 9268
	defb 03fh,000h	; 926a
	defb 0fch,000h	; 926c
	defb 0e3h,000h	; 926e
	defb 01ch,003h	; 9270
	defb 0e0h,01fh	; 9272
	defb 000h,0ffh	; 9274
	defb 000h,0ffh	; 9276
	defb 0c0h,03fh	; 9278
	defb 03fh,000h	; 927a
	defb 00ah,000h	; 927c
	defb 004h,000h	; 927e
	defb 000h,000h	; 9280
	defb 000h,000h	; 9282
	defb 000h,000h	; 9284
	defb 0f0h,000h	; 9286
	defb 00ch,000h	; 9288
	defb 0f2h,000h	; 928a
	defb 0fdh,000h	; 928c
	defb 0f6h,000h	; 928e
	defb 0edh,000h	; 9290
	defb 0fah,001h	; 9292
	defb 0e4h,003h	; 9294
	defb 098h,007h	; 9296
	defb 060h,01fh	; 9298
	defb 080h,07fh	; 929a
	defb 000h,0ffh	; 929c
	defb 000h,0ffh	; 929e
	defb 000h,0ffh	; 92a0
	defb 000h,0ffh	; 92a2
	defb 000h,0ffh	; 92a4
	defb 0f8h,007h	; 92a6
	defb 054h,003h	; 92a8
	defb 04ah,001h	; 92aa
	defb 065h,001h	; 92ac
	defb 022h,001h	; 92ae
	defb 031h,001h	; 92b0
	defb 01ah,001h	; 92b2
	defb 004h,003h	; 92b4
	defb 018h,007h	; 92b6
	defb 020h,01fh	; 92b8
	defb 0c0h,03fh	; 92ba
	defb 000h,0ffh	; 92bc
	defb 000h,0ffh	; 92be
	defb 000h,0ffh	; 92c0
	defb 000h,0ffh	; 92c2
	defb 000h,0ffh	; 92c4
	defb 000h,0ffh	; 92c6
	defb 000h,0ffh	; 92c8
	defb 000h,0ffh	; 92ca
	defb 000h,0ffh	; 92cc
	defb 000h,0ffh	; 92ce
	defb 000h,0ffh	; 92d0
	defb 001h,0feh	; 92d2
	defb 003h,0fch	; 92d4
	defb 007h,0f8h	; 92d6
	defb 00fh,0f0h	; 92d8
	defb 005h,0f8h	; 92da
	defb 00dh,0f0h	; 92dc
	defb 00ah,0f0h	; 92de
	defb 03ah,0c0h	; 92e0
	defb 07dh,080h	; 92e2
	defb 05ch,080h	; 92e4
	defb 06eh,080h	; 92e6
	defb 05dh,080h	; 92e8
	defb 04ch,080h	; 92ea
	defb 05ch,080h	; 92ec
	defb 038h,0c0h	; 92ee
	defb 00ah,0f0h	; 92f0
	defb 01ah,0e0h	; 92f2
	defb 01dh,0e0h	; 92f4
	defb 01ch,0e0h	; 92f6
	defb 00fh,0f0h	; 92f8
	defb 007h,0f8h	; 92fa
	defb 003h,0fch	; 92fc
	defb 002h,0fch	; 92fe
	defb 001h,0feh	; 9300
	defb 000h,0ffh	; 9302
	defb 00fh,0f0h	; 9304
	defb 018h,0e0h	; 9306
	defb 02fh,0c0h	; 9308
	defb 0bfh,040h	; 930a
	defb 0ebh,000h	; 930c
	defb 061h,000h	; 930e
	defb 083h,000h	; 9310
	defb 039h,000h	; 9312
	defb 078h,000h	; 9314
	defb 071h,000h	; 9316
	defb 023h,000h	; 9318
	defb 047h,000h	; 931a
	defb 00ch,000h	; 931c
	defb 00ah,000h	; 931e
	defb 079h,000h	; 9320
	defb 008h,000h	; 9322
	defb 0c4h,000h	; 9324
	defb 0e3h,000h	; 9326
	defb 0e1h,000h	; 9328
	defb 0e0h,000h	; 932a
	defb 041h,000h	; 932c
	defb 083h,000h	; 932e
	defb 021h,000h	; 9330
	defb 0c1h,000h	; 9332
	defb 0f0h,000h	; 9334
	defb 039h,000h	; 9336
	defb 09fh,000h	; 9338
	defb 070h,08fh	; 933a
	defb 0e0h,01fh	; 933c
	defb 0d8h,007h	; 933e
	defb 0eeh,001h	; 9340
	defb 0ffh,000h	; 9342
	defb 0ffh,000h	; 9344
	defb 07fh,000h	; 9346
	defb 097h,000h	; 9348
	defb 03bh,000h	; 934a
	defb 03eh,000h	; 934c
	defb 0ddh,000h	; 934e
	defb 0ech,000h	; 9350
	defb 0f1h,000h	; 9352
	defb 074h,000h	; 9354
	defb 0b9h,000h	; 9356
	defb 07bh,000h	; 9358
	defb 0b3h,000h	; 935a
	defb 063h,000h	; 935c
	defb 0c1h,000h	; 935e
	defb 002h,000h	; 9360
	defb 000h,000h	; 9362
	defb 0eah,000h	; 9364
	defb 0f0h,000h	; 9366
	defb 0e9h,000h	; 9368
	defb 023h,000h	; 936a
	defb 00fh,000h	; 936c
	defb 03dh,002h	; 936e
	defb 0fch,003h	; 9370
	defb 070h,08fh	; 9372
	defb 000h,0ffh	; 9374
	defb 000h,0ffh	; 9376
	defb 000h,0ffh	; 9378
	defb 040h,0bfh	; 937a
	defb 0e0h,01fh	; 937c
	defb 0f0h,00fh	; 937e
	defb 0e8h,007h	; 9380
	defb 0f8h,007h	; 9382
	defb 0dch,003h	; 9384
	defb 06ch,003h	; 9386
	defb 0fch,003h	; 9388
	defb 078h,007h	; 938a
	defb 038h,007h	; 938c
	defb 074h,003h	; 938e
	defb 0b8h,007h	; 9390
	defb 0fch,003h	; 9392
	defb 0b8h,007h	; 9394
	defb 07ch,003h	; 9396
	defb 0b8h,007h	; 9398
	defb 068h,007h	; 939a
	defb 0f0h,00fh	; 939c
	defb 0f0h,00fh	; 939e
	defb 0d0h,00fh	; 93a0
	defb 090h,00fh	; 93a2
	defb 020h,01fh	; 93a4
	defb 0c0h,03fh	; 93a6
	defb 000h,0ffh	; 93a8
	defb 000h,0ffh	; 93aa
	defb 000h,0ffh	; 93ac
	defb 000h,0ffh	; 93ae
	defb 000h,0ffh	; 93b0
	defb 01fh,0e0h	; 93b2
	defb 024h,0c0h	; 93b4
	defb 01fh,0e0h	; 93b6
	defb 000h,0ffh	; 93b8
	defb 000h,0ffh	; 93ba
	defb 000h,0ffh	; 93bc
	defb 000h,0ffh	; 93be
	defb 000h,0ffh	; 93c0
	defb 000h,0ffh	; 93c2
	defb 000h,0ffh	; 93c4
	defb 000h,0ffh	; 93c6
	defb 000h,0ffh	; 93c8
	defb 003h,0fch	; 93ca
	defb 00ch,0f0h	; 93cc
	defb 031h,0c0h	; 93ce
	defb 043h,080h	; 93d0
	defb 04eh,080h	; 93d2
	defb 03eh,0c0h	; 93d4
	defb 00fh,0f0h	; 93d6
	defb 008h,0f0h	; 93d8
	defb 007h,0f8h	; 93da
	defb 01eh,0e0h	; 93dc
	defb 025h,0c0h	; 93de
	defb 041h,080h	; 93e0
	defb 03fh,0c0h	; 93e2
	defb 009h,0f0h	; 93e4
	defb 017h,0e0h	; 93e6
	defb 02eh,0c0h	; 93e8
	defb 042h,080h	; 93ea
	defb 08eh,000h	; 93ec
	defb 032h,00ch	; 93ee
	defb 0c2h,03ch	; 93f0
	defb 001h,0feh	; 93f2
	defb 000h,0ffh	; 93f4
	defb 000h,0ffh	; 93f6
	defb 000h,0ffh	; 93f8
	defb 000h,0ffh	; 93fa
	defb 00fh,0f0h	; 93fc
	defb 0f0h,000h	; 93fe
	defb 003h,000h	; 9400
	defb 0feh,000h	; 9402
	defb 001h,0feh	; 9404
	defb 001h,0feh	; 9406
	defb 000h,0ffh	; 9408
	defb 000h,0ffh	; 940a
	defb 000h,0ffh	; 940c
	defb 000h,0ffh	; 940e
	defb 000h,0ffh	; 9410
	defb 00fh,0f0h	; 9412
	defb 078h,080h	; 9414
	defb 0f6h,000h	; 9416
	defb 0ech,000h	; 9418
	defb 0ech,000h	; 941a
	defb 046h,000h	; 941c
	defb 0c0h,000h	; 941e
	defb 04ch,000h	; 9420
	defb 098h,000h	; 9422
	defb 098h,000h	; 9424
	defb 08dh,000h	; 9426
	defb 081h,000h	; 9428
	defb 01dh,000h	; 942a
	defb 031h,000h	; 942c
	defb 031h,000h	; 942e
	defb 01dh,000h	; 9430
	defb 000h,000h	; 9432
	defb 024h,000h	; 9434
	defb 026h,000h	; 9436
	defb 026h,000h	; 9438
	defb 013h,000h	; 943a
	defb 00ch,000h	; 943c
	defb 080h,000h	; 943e
	defb 061h,080h	; 9440
	defb 01eh,0e1h	; 9442
	defb 000h,0ffh	; 9444
	defb 01fh,0e0h	; 9446
	defb 0e0h,000h	; 9448
	defb 01eh,000h	; 944a
	defb 0f6h,000h	; 944c
	defb 005h,002h	; 944e
	defb 068h,007h	; 9450
	defb 008h,007h	; 9452
	defb 0b0h,00fh	; 9454
	defb 098h,007h	; 9456
	defb 0ach,003h	; 9458
	defb 056h,081h	; 945a
	defb 0ffh,000h	; 945c
	defb 000h,000h	; 945e
	defb 000h,000h	; 9460
	defb 07fh,000h	; 9462
	defb 080h,000h	; 9464
	defb 07fh,000h	; 9466
	defb 05fh,000h	; 9468
	defb 0bfh,000h	; 946a
	defb 0b8h,000h	; 946c
	defb 0b0h,000h	; 946e
	defb 0b7h,000h	; 9470
	defb 07fh,000h	; 9472
	defb 06fh,000h	; 9474
	defb 07fh,000h	; 9476
	defb 07eh,000h	; 9478
	defb 07eh,000h	; 947a
	defb 07ch,000h	; 947c
	defb 0bdh,000h	; 947e
	defb 0bbh,000h	; 9480
	defb 0bch,000h	; 9482
	defb 05bh,000h	; 9484
	defb 024h,003h	; 9486
	defb 018h,007h	; 9488
	defb 060h,01fh	; 948a
	defb 080h,07fh	; 948c
	defb 000h,0ffh	; 948e
	defb 020h,0dfh	; 9490
	defb 0d8h,007h	; 9492
	defb 087h,000h	; 9494
	defb 078h,000h	; 9496
	defb 001h,000h	; 9498
	defb 0ffh,000h	; 949a
	defb 000h,0ffh	; 949c
	defb 000h,0ffh	; 949e
	defb 000h,0ffh	; 94a0
	defb 000h,0ffh	; 94a2
	defb 000h,0ffh	; 94a4
	defb 0ffh,000h	; 94a6
	defb 000h,000h	; 94a8
	defb 01ch,000h	; 94aa
	defb 03eh,000h	; 94ac
	defb 0dch,000h	; 94ae
	defb 029h,000h	; 94b0
	defb 0d1h,000h	; 94b2
	defb 0efh,000h	; 94b4
	defb 0f3h,000h	; 94b6
	defb 0fch,000h	; 94b8
	defb 07eh,000h	; 94ba
	defb 02eh,000h	; 94bc
	defb 03dh,000h	; 94be
	defb 03bh,000h	; 94c0
	defb 03ah,001h	; 94c2
	defb 074h,003h	; 94c4
	defb 068h,007h	; 94c6
	defb 0d0h,00fh	; 94c8
	defb 0a0h,01fh	; 94ca
	defb 040h,03fh	; 94cc
	defb 080h,07fh	; 94ce
	defb 000h,0ffh	; 94d0
	defb 000h,0ffh	; 94d2
	defb 000h,0ffh	; 94d4
	defb 000h,0ffh	; 94d6
	defb 000h,0ffh	; 94d8
	defb 000h,0ffh	; 94da
	defb 000h,0ffh	; 94dc
	defb 000h,0ffh	; 94de
	defb 000h,0ffh	; 94e0
	defb 0c0h,03fh	; 94e2
	defb 030h,00fh	; 94e4
	defb 0c0h,03fh	; 94e6
	defb 000h,0ffh	; 94e8
	defb 000h,0ffh	; 94ea
	defb 000h,0ffh	; 94ec
	defb 000h,0ffh	; 94ee
	defb 000h,0ffh	; 94f0
	defb 0e0h,01fh	; 94f2
	defb 0f0h,00fh	; 94f4
	defb 070h,00fh	; 94f6
	defb 0f0h,00fh	; 94f8
	defb 0d0h,00fh	; 94fa
	defb 0d0h,00fh	; 94fc
	defb 090h,00fh	; 94fe
	defb 0a0h,01fh	; 9500
	defb 020h,01fh	; 9502
	defb 040h,03fh	; 9504
	defb 080h,07fh	; 9506
	defb 080h,07fh	; 9508
	defb 000h,0ffh	; 950a
	defb 000h,0ffh	; 950c
	defb 000h,0ffh	; 950e
	defb 000h,0ffh	; 9510
	defb 000h,0ffh	; 9512
	defb 000h,0ffh	; 9514
	defb 000h,0ffh	; 9516
	defb 000h,0ffh	; 9518
	defb 000h,0ffh	; 951a
	defb 000h,0ffh	; 951c
	defb 000h,0ffh	; 951e
	defb 000h,0ffh	; 9520
	defb 000h,0ffh	; 9522
	defb 000h,0ffh	; 9524
	defb 000h,0ffh	; 9526
	defb 000h,0ffh	; 9528
	defb 000h,0ffh	; 952a
	defb 000h,0ffh	; 952c
	defb 000h,0ffh	; 952e
	defb 000h,0ffh	; 9530
	defb 000h,0f0h	; 9532
	defb 00fh,0e0h	; 9534
	defb 016h,0c0h	; 9536
	defb 007h,0e0h	; 9538
	defb 016h,0c0h	; 953a
	defb 016h,0c0h	; 953c
	defb 006h,0e0h	; 953e
	defb 017h,0c0h	; 9540
	defb 016h,0c0h	; 9542
	defb 016h,0c0h	; 9544
	defb 01fh,0c0h	; 9546
	defb 00bh,0e0h	; 9548
	defb 01eh,0c0h	; 954a
	defb 017h,0c0h	; 954c
	defb 006h,0e0h	; 954e
	defb 016h,0c0h	; 9550
	defb 014h,0c0h	; 9552
	defb 016h,0c0h	; 9554
	defb 016h,0c0h	; 9556
	defb 016h,0c0h	; 9558
	defb 016h,0c0h	; 955a
	defb 013h,0c0h	; 955c
	defb 000h,0ech	; 955e
	defb 000h,0ffh	; 9560
	defb 000h,000h	; 9562
	defb 0ffh,000h	; 9564
	defb 0afh,000h	; 9566
	defb 0cfh,000h	; 9568
	defb 08fh,000h	; 956a
	defb 01fh,000h	; 956c
	defb 09eh,000h	; 956e
	defb 01eh,000h	; 9570
	defb 09ch,000h	; 9572
	defb 09dh,000h	; 9574
	defb 019h,000h	; 9576
	defb 0fah,000h	; 9578
	defb 0d2h,000h	; 957a
	defb 014h,000h	; 957c
	defb 092h,000h	; 957e
	defb 019h,000h	; 9580
	defb 08ch,000h	; 9582
	defb 082h,000h	; 9584
	defb 0a9h,000h	; 9586
	defb 094h,000h	; 9588
	defb 048h,000h	; 958a
	defb 0bfh,000h	; 958c
	defb 000h,040h	; 958e
	defb 000h,0ffh	; 9590
	defb 000h,000h	; 9592
	defb 0ffh,000h	; 9594
	defb 0ffh,000h	; 9596
	defb 0bfh,000h	; 9598
	defb 05fh,000h	; 959a
	defb 0a7h,000h	; 959c
	defb 053h,000h	; 959e
	defb 0a1h,000h	; 95a0
	defb 001h,000h	; 95a2
	defb 003h,000h	; 95a4
	defb 087h,000h	; 95a6
	defb 047h,000h	; 95a8
	defb 04fh,000h	; 95aa
	defb 08fh,000h	; 95ac
	defb 09fh,000h	; 95ae
	defb 017h,000h	; 95b0
	defb 03bh,000h	; 95b2
	defb 03dh,000h	; 95b4
	defb 03fh,000h	; 95b6
	defb 0ffh,000h	; 95b8
	defb 040h,000h	; 95ba
	defb 080h,03fh	; 95bc
	defb 000h,03fh	; 95be
	defb 000h,0ffh	; 95c0
	defb 000h,03fh	; 95c2
	defb 0c0h,01fh	; 95c4
	defb 0e0h,00fh	; 95c6
	defb 0f0h,007h	; 95c8
	defb 0f8h,003h	; 95ca
	defb 0fch,001h	; 95cc
	defb 0feh,000h	; 95ce
	defb 0aah,000h	; 95d0
	defb 0d2h,000h	; 95d2
	defb 0a4h,001h	; 95d4
	defb 088h,003h	; 95d6
	defb 088h,003h	; 95d8
	defb 010h,007h	; 95da
	defb 010h,007h	; 95dc
	defb 020h,00fh	; 95de
	defb 020h,00fh	; 95e0
	defb 040h,01fh	; 95e2
	defb 080h,03fh	; 95e4
	defb 080h,03fh	; 95e6
	defb 000h,07fh	; 95e8
	defb 000h,0ffh	; 95ea
	defb 000h,0ffh	; 95ec
	defb 000h,0ffh	; 95ee
	defb 000h,0ffh	; 95f0
	defb 000h,0ffh	; 95f2
	defb 000h,0fch	; 95f4
	defb 003h,0f8h	; 95f6
	defb 000h,0fch	; 95f8
	defb 000h,0feh	; 95fa
	defb 000h,0feh	; 95fc
	defb 000h,0ffh	; 95fe
	defb 000h,0ffh	; 9600
	defb 000h,0feh	; 9602
	defb 000h,0feh	; 9604
	defb 000h,0feh	; 9606
	defb 000h,0feh	; 9608
	defb 000h,0feh	; 960a
	defb 001h,0fch	; 960c
	defb 001h,0fch	; 960e
	defb 000h,0feh	; 9610
	defb 000h,0ffh	; 9612
	defb 000h,0ffh	; 9614
	defb 000h,0feh	; 9616
	defb 001h,0fch	; 9618
	defb 001h,0fch	; 961a
	defb 000h,0feh	; 961c
	defb 000h,0ffh	; 961e
	defb 000h,0ffh	; 9620
	defb 000h,0ffh	; 9622
	defb 000h,0ffh	; 9624
	defb 000h,0ffh	; 9626
	defb 000h,0ffh	; 9628
	defb 000h,0ffh	; 962a
	defb 000h,0ffh	; 962c
	defb 000h,0ffh	; 962e
	defb 000h,0ffh	; 9630
	defb 000h,0ffh	; 9632
	defb 000h,0ffh	; 9634
	defb 000h,0ffh	; 9636
	defb 000h,0ffh	; 9638
	defb 000h,0ffh	; 963a
	defb 000h,0ffh	; 963c
	defb 000h,0ffh	; 963e
	defb 000h,0ffh	; 9640
	defb 000h,0ffh	; 9642
	defb 000h,0ffh	; 9644
	defb 000h,0ffh	; 9646
	defb 000h,0ffh	; 9648
	defb 000h,0ffh	; 964a
	defb 000h,0ffh	; 964c
	defb 000h,0ffh	; 964e
	defb 000h,0ffh	; 9650
	defb 000h,0ffh	; 9652
	defb 000h,0f8h	; 9654
	defb 007h,0e0h	; 9656
	defb 01bh,0c0h	; 9658
	defb 023h,000h	; 965a
	defb 0c2h,000h	; 965c
	defb 008h,000h	; 965e
	defb 095h,000h	; 9660
	defb 048h,000h	; 9662
	defb 031h,080h	; 9664
	defb 013h,0c0h	; 9666
	defb 00bh,0e0h	; 9668
	defb 007h,0f0h	; 966a
	defb 000h,0f8h	; 966c
	defb 000h,0ffh	; 966e
	defb 000h,0ffh	; 9670
	defb 000h,0ffh	; 9672
	defb 000h,0ffh	; 9674
	defb 000h,0ffh	; 9676
	defb 000h,0fch	; 9678
	defb 003h,0f0h	; 967a
	defb 00fh,0e0h	; 967c
	defb 013h,0c0h	; 967e
	defb 02ch,080h	; 9680
	defb 017h,0c0h	; 9682
	defb 02ah,080h	; 9684
	defb 057h,000h	; 9686
	defb 056h,000h	; 9688
	defb 02ch,080h	; 968a
	defb 02ah,080h	; 968c
	defb 029h,080h	; 968e
	defb 021h,080h	; 9690
	defb 010h,0c0h	; 9692
	defb 011h,0c0h	; 9694
	defb 008h,0e0h	; 9696
	defb 006h,0f0h	; 9698
	defb 001h,0f8h	; 969a
	defb 000h,0feh	; 969c
	defb 000h,0e0h	; 969e
	defb 01fh,000h	; 96a0
	defb 0ffh,000h	; 96a2
	defb 0ffh,000h	; 96a4
	defb 0ffh,000h	; 96a6
	defb 0feh,000h	; 96a8
	defb 0feh,000h	; 96aa
	defb 07eh,000h	; 96ac
	defb 07ah,000h	; 96ae
	defb 0fah,000h	; 96b0
	defb 0eah,000h	; 96b2
	defb 0f8h,000h	; 96b4
	defb 0ffh,000h	; 96b6
	defb 0f5h,000h	; 96b8
	defb 0feh,000h	; 96ba
	defb 03ch,000h	; 96bc
	defb 0fdh,000h	; 96be
	defb 076h,000h	; 96c0
	defb 07dh,000h	; 96c2
	defb 0ffh,000h	; 96c4
	defb 0fah,000h	; 96c6
	defb 09dh,000h	; 96c8
	defb 0ffh,000h	; 96ca
	defb 07dh,000h	; 96cc
	defb 07ah,000h	; 96ce
	defb 07ch,000h	; 96d0
	defb 078h,000h	; 96d2
	defb 07ah,000h	; 96d4
	defb 03ch,080h	; 96d6
	defb 03ch,080h	; 96d8
	defb 03ah,080h	; 96da
	defb 01ch,0c0h	; 96dc
	defb 01eh,0c0h	; 96de
	defb 00dh,0e0h	; 96e0
	defb 00eh,0e0h	; 96e2
	defb 00fh,0e0h	; 96e4
	defb 006h,0f0h	; 96e6
	defb 007h,0f0h	; 96e8
	defb 003h,0f8h	; 96ea
	defb 007h,0f0h	; 96ec
	defb 006h,0f0h	; 96ee
	defb 00fh,0e0h	; 96f0
	defb 00eh,0e0h	; 96f2
	defb 01ch,0c0h	; 96f4
	defb 01ah,0c0h	; 96f6
	defb 01ch,0c0h	; 96f8
	defb 019h,0c0h	; 96fa
	defb 035h,080h	; 96fc
	defb 039h,080h	; 96fe
	defb 032h,080h	; 9700
	defb 03ah,080h	; 9702
	defb 036h,000h	; 9704
	defb 03ah,000h	; 9706
	defb 0feh,000h	; 9708
	defb 043h,000h	; 970a
	defb 080h,000h	; 970c
	defb 054h,000h	; 970e
	defb 0a8h,000h	; 9710
	defb 002h,000h	; 9712
	defb 0f8h,000h	; 9714
	defb 02fh,000h	; 9716
	defb 034h,000h	; 9718
	defb 024h,081h	; 971a
	defb 034h,081h	; 971c
	defb 064h,001h	; 971e
	defb 054h,001h	; 9720
	defb 06ch,001h	; 9722
	defb 068h,003h	; 9724
	defb 078h,003h	; 9726
	defb 0e8h,001h	; 9728
	defb 0feh,000h	; 972a
	defb 0ffh,000h	; 972c
	defb 0feh,000h	; 972e
	defb 015h,000h	; 9730
	defb 0feh,000h	; 9732
	defb 019h,000h	; 9734
	defb 001h,000h	; 9736
	defb 038h,000h	; 9738
	defb 07ch,000h	; 973a
	defb 0fah,000h	; 973c
	defb 078h,000h	; 973e
	defb 09fh,000h	; 9740
	defb 05fh,000h	; 9742
	defb 04fh,000h	; 9744
	defb 044h,010h	; 9746
	defb 083h,038h	; 9748
	defb 000h,07ch	; 974a
	defb 000h,0ffh	; 974c
	defb 000h,01fh	; 974e
	defb 0e0h,003h	; 9750
	defb 0fch,001h	; 9752
	defb 0e8h,003h	; 9754
	defb 0d8h,003h	; 9756
	defb 0b0h,007h	; 9758
	defb 090h,007h	; 975a
	defb 090h,007h	; 975c
	defb 090h,007h	; 975e
	defb 030h,007h	; 9760
	defb 020h,00fh	; 9762
	defb 0a0h,00fh	; 9764
	defb 070h,007h	; 9766
	defb 088h,003h	; 9768
	defb 070h,007h	; 976a
	defb 020h,00fh	; 976c
	defb 0a0h,00fh	; 976e
	defb 040h,01fh	; 9770
	defb 0e0h,00fh	; 9772
	defb 0d0h,007h	; 9774
	defb 010h,007h	; 9776
	defb 0a0h,00fh	; 9778
	defb 040h,01fh	; 977a
	defb 040h,01fh	; 977c
	defb 040h,01fh	; 977e
	defb 080h,03fh	; 9780
	defb 080h,03fh	; 9782
	defb 080h,03fh	; 9784
	defb 080h,03fh	; 9786
	defb 080h,03fh	; 9788
	defb 080h,03fh	; 978a
	defb 080h,03fh	; 978c
	defb 040h,01fh	; 978e
	defb 040h,01fh	; 9790
	defb 020h,00fh	; 9792
	defb 020h,00fh	; 9794
	defb 020h,00fh	; 9796
	defb 0a0h,00fh	; 9798
	defb 020h,00fh	; 979a
	defb 020h,00fh	; 979c
	defb 040h,01fh	; 979e
	defb 040h,01fh	; 97a0
	defb 080h,03fh	; 97a2
	defb 080h,03fh	; 97a4
	defb 080h,03fh	; 97a6
	defb 000h,07fh	; 97a8
	defb 000h,07fh	; 97aa
	defb 000h,07fh	; 97ac
	defb 000h,0ffh	; 97ae
	defb 000h,0ffh	; 97b0
	defb 000h,0ffh	; 97b2
	defb 000h,0ffh	; 97b4
	defb 000h,003h	; 97b6
	defb 0fch,001h	; 97b8
	defb 04eh,000h	; 97ba
	defb 006h,000h	; 97bc
	defb 026h,000h	; 97be
	defb 016h,000h	; 97c0
	defb 086h,000h	; 97c2
	defb 066h,000h	; 97c4
	defb 01eh,080h	; 97c6
	defb 000h,0e1h	; 97c8
	defb 000h,0ffh	; 97ca
	defb 000h,0ffh	; 97cc
	defb 000h,0ffh	; 97ce
	defb 000h,0ffh	; 97d0
	defb 000h,0ffh	; 97d2
	defb 000h,0ffh	; 97d4
	defb 000h,0ffh	; 97d6
	defb 000h,07fh	; 97d8
	defb 080h,03fh	; 97da
	defb 0c0h,01fh	; 97dc
	defb 0c0h,01fh	; 97de
	defb 080h,03fh	; 97e0
	defb 040h,01fh	; 97e2
	defb 0a0h,00fh	; 97e4
	defb 0a0h,00fh	; 97e6
	defb 050h,007h	; 97e8
	defb 050h,007h	; 97ea
	defb 090h,007h	; 97ec
	defb 020h,00fh	; 97ee
	defb 020h,00fh	; 97f0
	defb 040h,01fh	; 97f2
	defb 080h,03fh	; 97f4
	defb 000h,07fh	; 97f6
	defb 000h,0ffh	; 97f8
	defb 000h,0ffh	; 97fa
	defb 000h,0ffh	; 97fc
	defb 000h,0ffh	; 97fe
	defb 000h,0ffh	; 9800
	defb 000h,0ffh	; 9802
	defb 000h,0ffh	; 9804
	defb 000h,0ffh	; 9806
	defb 000h,0ffh	; 9808
	defb 000h,0ffh	; 980a
	defb 000h,0ffh	; 980c
	defb 000h,0feh	; 980e
	defb 001h,0fch	; 9810
	defb 001h,0fch	; 9812
	defb 000h,0feh	; 9814
	defb 000h,0ffh	; 9816
	defb 000h,0feh	; 9818
	defb 001h,0fch	; 981a
	defb 001h,0fch	; 981c
	defb 003h,0f8h	; 981e
	defb 007h,0f0h	; 9820
	defb 003h,0f8h	; 9822
	defb 000h,0fch	; 9824
	defb 001h,0fch	; 9826
	defb 003h,0f8h	; 9828
	defb 007h,0f0h	; 982a
	defb 007h,0f0h	; 982c
	defb 00eh,0e0h	; 982e
	defb 007h,0f0h	; 9830
	defb 001h,0f8h	; 9832
	defb 000h,0feh	; 9834
	defb 000h,0ffh	; 9836
	defb 000h,0ffh	; 9838
	defb 000h,0ffh	; 983a
	defb 001h,0fch	; 983c
	defb 001h,0fch	; 983e
	defb 003h,0f8h	; 9840
	defb 003h,098h	; 9842
	defb 063h,000h	; 9844
	defb 01fh,080h	; 9846
	defb 007h,0e0h	; 9848
	defb 01fh,0c0h	; 984a
	defb 03fh,080h	; 984c
	defb 03fh,000h	; 984e
	defb 0fbh,000h	; 9850
	defb 0f3h,000h	; 9852
	defb 0e2h,000h	; 9854
	defb 087h,000h	; 9856
	defb 07eh,000h	; 9858
	defb 0feh,000h	; 985a
	defb 0f6h,000h	; 985c
	defb 0f6h,000h	; 985e
	defb 0c5h,000h	; 9860
	defb 00ch,000h	; 9862
	defb 0fch,000h	; 9864
	defb 0fch,000h	; 9866
	defb 0feh,000h	; 9868
	defb 0ech,000h	; 986a
	defb 0cah,000h	; 986c
	defb 08ch,000h	; 986e
	defb 01ah,000h	; 9870
	defb 0fdh,000h	; 9872
	defb 0fah,000h	; 9874
	defb 09fh,000h	; 9876
	defb 060h,000h	; 9878
	defb 01fh,080h	; 987a
	defb 000h,0e0h	; 987c
	defb 0f0h,007h	; 987e
	defb 0f8h,003h	; 9880
	defb 0a8h,003h	; 9882
	defb 048h,003h	; 9884
	defb 088h,003h	; 9886
	defb 048h,003h	; 9888
	defb 0fch,001h	; 988a
	defb 0feh,000h	; 988c
	defb 066h,000h	; 988e
	defb 024h,001h	; 9890
	defb 054h,001h	; 9892
	defb 014h,001h	; 9894
	defb 078h,003h	; 9896
	defb 070h,007h	; 9898
	defb 0f0h,007h	; 989a
	defb 0e0h,007h	; 989c
	defb 0f8h,001h	; 989e
	defb 0e4h,001h	; 98a0
	defb 0d8h,001h	; 98a2
	defb 0e0h,007h	; 98a4
	defb 0e0h,00fh	; 98a6
	defb 0b0h,007h	; 98a8
	defb 050h,007h	; 98aa
	defb 010h,007h	; 98ac
	defb 060h,00fh	; 98ae
	defb 020h,00fh	; 98b0
	defb 0a0h,00fh	; 98b2
	defb 020h,00fh	; 98b4
	defb 020h,00fh	; 98b6
	defb 0c0h,01fh	; 98b8
	defb 0e0h,00fh	; 98ba
	defb 080h,01fh	; 98bc
	defb 000h,07fh	; 98be
	defb 000h,0feh	; 98c0
	defb 000h,0feh	; 98c2
	defb 000h,0ffh	; 98c4
	defb 000h,0ffh	; 98c6
	defb 000h,0ffh	; 98c8
	defb 000h,0feh	; 98ca
	defb 000h,0feh	; 98cc
	defb 001h,0fch	; 98ce
	defb 001h,0fch	; 98d0
	defb 001h,0fch	; 98d2
	defb 0c8h,003h	; 98d4
	defb 0e4h,001h	; 98d6
	defb 074h,001h	; 98d8
	defb 064h,001h	; 98da
	defb 054h,001h	; 98dc
	defb 0e8h,003h	; 98de
	defb 0c8h,003h	; 98e0
	defb 090h,007h	; 98e2
	defb 040h,007h	; 98e4
	defb 0e0h,00fh	; 98e6
	defb 000h,0ffh	; 98e8
	defb 000h,0ffh	; 98ea
	defb 000h,0feh	; 98ec
	defb 001h,0fch	; 98ee
	defb 000h,0feh	; 98f0
	defb 000h,0ffh	; 98f2
	defb 000h,0ffh	; 98f4
	defb 000h,0ffh	; 98f6
	defb 000h,0ffh	; 98f8
	defb 000h,0ffh	; 98fa
	defb 000h,0ffh	; 98fc
	defb 000h,0ffh	; 98fe
	defb 000h,0ffh	; 9900
	defb 000h,0ffh	; 9902
	defb 000h,0ffh	; 9904
	defb 000h,0ffh	; 9906
	defb 000h,0ffh	; 9908
	defb 000h,0ffh	; 990a
	defb 000h,0ffh	; 990c
	defb 000h,0ffh	; 990e
	defb 000h,0ffh	; 9910
	defb 000h,0ffh	; 9912
	defb 000h,0ffh	; 9914
	defb 000h,0ffh	; 9916
	defb 000h,0ffh	; 9918
	defb 000h,0ffh	; 991a
	defb 000h,0ffh	; 991c
	defb 000h,0ffh	; 991e
	defb 000h,0ffh	; 9920
	defb 000h,0ffh	; 9922
	defb 000h,0ffh	; 9924
	defb 000h,0ffh	; 9926
	defb 000h,0ffh	; 9928
	defb 000h,0feh	; 992a
	defb 001h,0fch	; 992c
	defb 001h,0fch	; 992e
	defb 001h,0fch	; 9930
	defb 000h,0e0h	; 9932
	defb 01fh,080h	; 9934
	defb 07ah,000h	; 9936
	defb 0f4h,000h	; 9938
	defb 0e8h,000h	; 993a
	defb 074h,000h	; 993c
	defb 078h,000h	; 993e
	defb 074h,000h	; 9940
	defb 03bh,080h	; 9942
	defb 03ch,080h	; 9944
	defb 019h,0c0h	; 9946
	defb 00bh,0e0h	; 9948
	defb 00fh,0e0h	; 994a
	defb 01ch,0c0h	; 994c
	defb 01ah,0c0h	; 994e
	defb 01dh,0c0h	; 9950
	defb 00eh,0e0h	; 9952
	defb 00dh,0e0h	; 9954
	defb 00fh,0e0h	; 9956
	defb 01fh,0c0h	; 9958
	defb 03fh,080h	; 995a
	defb 027h,080h	; 995c
	defb 01eh,0c0h	; 995e
	defb 00fh,0e0h	; 9960
	defb 007h,0f0h	; 9962
	defb 00eh,0e0h	; 9964
	defb 00bh,0e0h	; 9966
	defb 007h,0f0h	; 9968
	defb 006h,0f0h	; 996a
	defb 00fh,0e0h	; 996c
	defb 01eh,0c0h	; 996e
	defb 034h,080h	; 9970
	defb 069h,000h	; 9972
	defb 0e2h,000h	; 9974
	defb 0c4h,001h	; 9976
	defb 0a8h,003h	; 9978
	defb 098h,003h	; 997a
	defb 000h,07fh	; 997c
	defb 080h,00fh	; 997e
	defb 070h,003h	; 9980
	defb 01ch,001h	; 9982
	defb 068h,003h	; 9984
	defb 018h,003h	; 9986
	defb 010h,007h	; 9988
	defb 090h,007h	; 998a
	defb 050h,007h	; 998c
	defb 0d0h,007h	; 998e
	defb 090h,007h	; 9990
	defb 028h,003h	; 9992
	defb 048h,003h	; 9994
	defb 008h,003h	; 9996
	defb 008h,003h	; 9998
	defb 008h,003h	; 999a
	defb 0a8h,003h	; 999c
	defb 058h,003h	; 999e
	defb 0f8h,003h	; 99a0
	defb 0fch,001h	; 99a2
	defb 086h,000h	; 99a4
	defb 072h,000h	; 99a6
	defb 08ch,001h	; 99a8
	defb 048h,003h	; 99aa
	defb 0f8h,003h	; 99ac
	defb 08ch,001h	; 99ae
	defb 0e4h,001h	; 99b0
	defb 0d8h,003h	; 99b2
	defb 088h,003h	; 99b4
	defb 010h,007h	; 99b6
	defb 020h,00fh	; 99b8
	defb 040h,01fh	; 99ba
	defb 080h,03fh	; 99bc
	defb 000h,07fh	; 99be
	defb 000h,0ffh	; 99c0
	defb 000h,0ffh	; 99c2
	defb 000h,0ffh	; 99c4
	defb 040h,080h	; 99c6
	defb 05bh,080h	; 99c8
	defb 053h,080h	; 99ca
	defb 057h,080h	; 99cc
	defb 059h,080h	; 99ce
	defb 05fh,080h	; 99d0
	defb 02bh,0c0h	; 99d2
	defb 02bh,0c0h	; 99d4
	defb 015h,0e0h	; 99d6
	defb 00ah,0f0h	; 99d8
	defb 005h,0f8h	; 99da
	defb 004h,0f8h	; 99dc
	defb 005h,0f8h	; 99de
	defb 005h,0f8h	; 99e0
	defb 000h,000h	; 99e2
	defb 0ffh,000h	; 99e4
	defb 02fh,000h	; 99e6
	defb 015h,000h	; 99e8
	defb 02ah,000h	; 99ea
	defb 080h,000h	; 99ec
	defb 0ffh,000h	; 99ee
	defb 0ebh,000h	; 99f0
	defb 0eah,000h	; 99f2
	defb 0ebh,000h	; 99f4
	defb 0eah,000h	; 99f6
	defb 0eah,000h	; 99f8
	defb 0eah,000h	; 99fa
	defb 0eah,000h	; 99fc
	defb 001h,000h	; 99fe
	defb 0fdh,000h	; 9a00
	defb 0bdh,000h	; 9a02
	defb 05dh,000h	; 9a04
	defb 0a9h,000h	; 9a06
	defb 003h,000h	; 9a08
	defb 0feh,001h	; 9a0a
	defb 06ch,003h	; 9a0c
	defb 0a8h,007h	; 9a0e
	defb 028h,007h	; 9a10
	defb 0a8h,007h	; 9a12
	defb 028h,007h	; 9a14
	defb 028h,007h	; 9a16
	defb 028h,007h	; 9a18
	defb 0bdh,000h	; 9a1a
	defb 0bdh,000h	; 9a1c
	defb 0beh,000h	; 9a1e
	defb 0beh,000h	; 9a20
	defb 0bdh,000h	; 9a22
	defb 0b5h,000h	; 9a24
	defb 0adh,000h	; 9a26
	defb 0bdh,000h	; 9a28
	defb 0edh,000h	; 9a2a
	defb 0b5h,000h	; 9a2c
	defb 095h,000h	; 9a2e
	defb 0b5h,000h	; 9a30
	defb 0edh,000h	; 9a32
	defb 0fdh,000h	; 9a34
	defb 0adh,000h	; 9a36
	defb 0b5h,000h	; 9a38
	defb 0edh,000h	; 9a3a
	defb 0b5h,000h	; 9a3c
	defb 0b5h,000h	; 9a3e
	defb 0adh,000h	; 9a40
	defb 0f5h,000h	; 9a42
	defb 0bdh,000h	; 9a44
	defb 0bdh,000h	; 9a46
	defb 0c5h,000h	; 9a48
	defb 0cdh,000h	; 9a4a
	defb 0edh,000h	; 9a4c
	defb 0d5h,000h	; 9a4e
	defb 045h,000h	; 9a50
	defb 045h,000h	; 9a52
	defb 057h,000h	; 9a54
	defb 04fh,000h	; 9a56
	defb 079h,000h	; 9a58
	defb 056h,000h	; 9a5a
	defb 071h,000h	; 9a5c
	defb 05eh,000h	; 9a5e
	defb 04fh,000h	; 9a60
	defb 055h,000h	; 9a62
	defb 06fh,000h	; 9a64
	defb 045h,000h	; 9a66
	defb 045h,000h	; 9a68
	defb 045h,000h	; 9a6a
	defb 045h,000h	; 9a6c
	defb 0d5h,000h	; 9a6e
	defb 04dh,000h	; 9a70
	defb 055h,000h	; 9a72
	defb 06fh,000h	; 9a74
	defb 000h,0ffh	; 9a76
	defb 000h,0ffh	; 9a78
	defb 000h,0ffh	; 9a7a
	defb 001h,0feh	; 9a7c
	defb 002h,0fch	; 9a7e
	defb 005h,0f8h	; 9a80
	defb 00bh,0f0h	; 9a82
	defb 017h,0e0h	; 9a84
	defb 02fh,0c0h	; 9a86
	defb 05fh,080h	; 9a88
	defb 03fh,000h	; 9a8a
	defb 0ffh,000h	; 9a8c
	defb 0feh,000h	; 9a8e
	defb 0fdh,000h	; 9a90
	defb 0fbh,000h	; 9a92
	defb 0f6h,000h	; 9a94
	defb 01ch,000h	; 9a96
	defb 03bh,000h	; 9a98
	defb 03fh,000h	; 9a9a
	defb 000h,000h	; 9a9c
	defb 0ffh,000h	; 9a9e
	defb 000h,000h	; 9aa0
	defb 0ffh,000h	; 9aa2
	defb 080h,000h	; 9aa4
	defb 0ffh,000h	; 9aa6
	defb 06fh,080h	; 9aa8
	defb 05fh,080h	; 9aaa
	defb 0b7h,000h	; 9aac
	defb 06fh,000h	; 9aae
	defb 0deh,000h	; 9ab0
	defb 0bdh,000h	; 9ab2
	defb 07bh,000h	; 9ab4
	defb 0f6h,000h	; 9ab6
	defb 0edh,000h	; 9ab8
	defb 0d9h,000h	; 9aba
	defb 0b4h,000h	; 9abc
	defb 069h,000h	; 9abe
	defb 0c3h,000h	; 9ac0
	defb 085h,000h	; 9ac2
	defb 049h,000h	; 9ac4
	defb 03fh,000h	; 9ac6
	defb 02bh,000h	; 9ac8
	defb 043h,000h	; 9aca
	defb 08bh,000h	; 9acc
	defb 01bh,000h	; 9ace
	defb 0ffh,000h	; 9ad0
	defb 000h,000h	; 9ad2
	defb 0ffh,000h	; 9ad4
	defb 00ch,000h	; 9ad6
	defb 0f3h,000h	; 9ad8
	defb 059h,000h	; 9ada
	defb 055h,000h	; 9adc
	defb 0dbh,000h	; 9ade
	defb 055h,000h	; 9ae0
	defb 0dbh,000h	; 9ae2
	defb 0bfh,000h	; 9ae4
	defb 07fh,000h	; 9ae6
	defb 0d1h,000h	; 9ae8
	defb 0fbh,000h	; 9aea
	defb 0eah,000h	; 9aec
	defb 0d1h,000h	; 9aee
	defb 088h,000h	; 9af0
	defb 084h,000h	; 9af2
	defb 08ah,000h	; 9af4
	defb 084h,000h	; 9af6
	defb 000h,000h	; 9af8
	defb 020h,000h	; 9afa
	defb 071h,000h	; 9afc
	defb 051h,000h	; 9afe
	defb 020h,000h	; 9b00
	defb 080h,000h	; 9b02
	defb 07fh,000h	; 9b04
	defb 0ffh,000h	; 9b06
	defb 000h,000h	; 9b08
	defb 0ffh,000h	; 9b0a
	defb 060h,01fh	; 9b0c
	defb 060h,01fh	; 9b0e
	defb 060h,01fh	; 9b10
	defb 060h,01fh	; 9b12
	defb 0e0h,01fh	; 9b14
	defb 0a0h,00fh	; 9b16
	defb 0d0h,007h	; 9b18
	defb 048h,003h	; 9b1a
	defb 0d4h,001h	; 9b1c
	defb 0cah,000h	; 9b1e
	defb 061h,000h	; 9b20
	defb 030h,000h	; 9b22
	defb 03ah,000h	; 9b24
	defb 0adh,000h	; 9b26
	defb 026h,000h	; 9b28
	defb 01fh,000h	; 9b2a
	defb 091h,000h	; 9b2c
	defb 0d4h,000h	; 9b2e
	defb 05ah,000h	; 9b30
	defb 095h,000h	; 9b32
	defb 03fh,000h	; 9b34
	defb 0c0h,000h	; 9b36
	defb 0ffh,000h	; 9b38
	defb 020h,000h	; 9b3a
	defb 0dfh,000h	; 9b3c
	defb 000h,0ffh	; 9b3e
	defb 000h,0ffh	; 9b40
	defb 000h,0ffh	; 9b42
	defb 000h,0ffh	; 9b44
	defb 000h,0ffh	; 9b46
	defb 000h,0ffh	; 9b48
	defb 000h,0ffh	; 9b4a
	defb 000h,0ffh	; 9b4c
	defb 000h,0ffh	; 9b4e
	defb 000h,0ffh	; 9b50
	defb 000h,000h	; 9b52
	defb 0ffh,000h	; 9b54
	defb 07fh,000h	; 9b56
	defb 037h,000h	; 9b58
	defb 01bh,000h	; 9b5a
	defb 04fh,000h	; 9b5c
	defb 084h,000h	; 9b5e
	defb 0dah,000h	; 9b60
	defb 07eh,000h	; 9b62
	defb 005h,000h	; 9b64
	defb 0ffh,000h	; 9b66
	defb 000h,000h	; 9b68
	defb 0ffh,000h	; 9b6a
	defb 001h,000h	; 9b6c
	defb 0feh,000h	; 9b6e
	defb 000h,0ffh	; 9b70
	defb 000h,0ffh	; 9b72
	defb 000h,0ffh	; 9b74
	defb 000h,0ffh	; 9b76
	defb 000h,0ffh	; 9b78
	defb 000h,0ffh	; 9b7a
	defb 000h,0ffh	; 9b7c
	defb 000h,0ffh	; 9b7e
	defb 000h,0ffh	; 9b80
	defb 000h,0ffh	; 9b82
	defb 000h,0f0h	; 9b84
	defb 00fh,0e0h	; 9b86
	defb 017h,0c0h	; 9b88
	defb 010h,0c0h	; 9b8a
	defb 012h,0c0h	; 9b8c
	defb 015h,0c0h	; 9b8e
	defb 00ch,0c0h	; 9b90
	defb 03bh,080h	; 9b92
	defb 02ch,080h	; 9b94
	defb 033h,080h	; 9b96
	defb 00ch,0c0h	; 9b98
	defb 003h,0f0h	; 9b9a
	defb 000h,0fch	; 9b9c
	defb 000h,0ffh	; 9b9e
	defb 000h,0ffh	; 9ba0
	defb 003h,0fch	; 9ba2
	defb 005h,0f8h	; 9ba4
	defb 005h,0f8h	; 9ba6
	defb 005h,0f8h	; 9ba8
	defb 005h,0f8h	; 9baa
	defb 00bh,0f0h	; 9bac
	defb 00bh,0f0h	; 9bae
	defb 00ah,0f0h	; 9bb0
	defb 00ah,0f0h	; 9bb2
	defb 00ah,0f0h	; 9bb4
	defb 002h,000h	; 9bb6
	defb 0ffh,000h	; 9bb8
	defb 0fdh,000h	; 9bba
	defb 0f6h,000h	; 9bbc
	defb 03fh,000h	; 9bbe
	defb 00ch,000h	; 9bc0
	defb 049h,000h	; 9bc2
	defb 04bh,000h	; 9bc4
	defb 0cah,000h	; 9bc6
	defb 039h,000h	; 9bc8
	defb 0cfh,000h	; 9bca
	defb 034h,000h	; 9bcc
	defb 0cfh,000h	; 9bce
	defb 038h,000h	; 9bd0
	defb 00fh,0c0h	; 9bd2
	defb 0b5h,000h	; 9bd4
	defb 095h,000h	; 9bd6
	defb 0d5h,000h	; 9bd8
	defb 0b5h,000h	; 9bda
	defb 0b5h,000h	; 9bdc
	defb 057h,000h	; 9bde
	defb 0dbh,000h	; 9be0
	defb 0aeh,000h	; 9be2
	defb 0dfh,000h	; 9be4
	defb 0ffh,000h	; 9be6
	defb 0feh,000h	; 9be8
	defb 0fch,000h	; 9bea
	defb 0fch,000h	; 9bec
	defb 07ch,000h	; 9bee
	defb 0fdh,000h	; 9bf0
	defb 038h,000h	; 9bf2
	defb 099h,000h	; 9bf4
	defb 0dbh,000h	; 9bf6
	defb 05ah,000h	; 9bf8
	defb 099h,000h	; 9bfa
	defb 0fch,000h	; 9bfc
	defb 003h,000h	; 9bfe
	defb 0ffh,000h	; 9c00
	defb 060h,000h	; 9c02
	defb 0ffh,000h	; 9c04
	defb 014h,003h	; 9c06
	defb 014h,003h	; 9c08
	defb 094h,003h	; 9c0a
	defb 054h,003h	; 9c0c
	defb 0beh,001h	; 9c0e
	defb 0fbh,000h	; 9c10
	defb 0feh,000h	; 9c12
	defb 08ah,000h	; 9c14
	defb 0deh,000h	; 9c16
	defb 056h,000h	; 9c18
	defb 08bh,000h	; 9c1a
	defb 041h,000h	; 9c1c
	defb 021h,000h	; 9c1e
	defb 055h,000h	; 9c20
	defb 021h,000h	; 9c22
	defb 000h,000h	; 9c24
	defb 004h,000h	; 9c26
	defb 08eh,000h	; 9c28
	defb 08ah,000h	; 9c2a
	defb 004h,000h	; 9c2c
	defb 001h,000h	; 9c2e
	defb 0feh,000h	; 9c30
	defb 0ffh,000h	; 9c32
	defb 001h,000h	; 9c34
	defb 0ffh,000h	; 9c36
	defb 000h,0ffh	; 9c38
	defb 000h,0ffh	; 9c3a
	defb 000h,0ffh	; 9c3c
	defb 000h,0ffh	; 9c3e
	defb 000h,0ffh	; 9c40
	defb 000h,0ffh	; 9c42
	defb 080h,07fh	; 9c44
	defb 040h,03fh	; 9c46
	defb 0a0h,01fh	; 9c48
	defb 050h,00fh	; 9c4a
	defb 008h,000h	; 9c4c
	defb 087h,000h	; 9c4e
	defb 0d3h,000h	; 9c50
	defb 069h,000h	; 9c52
	defb 030h,000h	; 9c54
	defb 0fah,000h	; 9c56
	defb 08ch,000h	; 9c58
	defb 0a6h,000h	; 9c5a
	defb 0d3h,000h	; 9c5c
	defb 0a8h,000h	; 9c5e
	defb 0ffh,000h	; 9c60
	defb 000h,000h	; 9c62
	defb 0ffh,000h	; 9c64
	defb 000h,000h	; 9c66
	defb 0ffh,000h	; 9c68
	defb 000h,0ffh	; 9c6a
	defb 000h,0ffh	; 9c6c
	defb 000h,0ffh	; 9c6e
	defb 000h,0ffh	; 9c70
	defb 000h,0ffh	; 9c72
	defb 000h,0ffh	; 9c74
	defb 000h,0ffh	; 9c76
	defb 000h,0ffh	; 9c78
	defb 000h,0ffh	; 9c7a
	defb 000h,0ffh	; 9c7c
	defb 000h,000h	; 9c7e
	defb 0ffh,000h	; 9c80
	defb 0ffh,000h	; 9c82
	defb 0dbh,000h	; 9c84
	defb 0e9h,000h	; 9c86
	defb 07fh,000h	; 9c88
	defb 020h,000h	; 9c8a
	defb 0c0h,000h	; 9c8c
	defb 0e4h,000h	; 9c8e
	defb 02ch,000h	; 9c90
	defb 0ffh,000h	; 9c92
	defb 000h,000h	; 9c94
	defb 0ffh,000h	; 9c96
	defb 000h,000h	; 9c98
	defb 0ffh,000h	; 9c9a
	defb 000h,0ffh	; 9c9c
	defb 000h,0ffh	; 9c9e
	defb 000h,0ffh	; 9ca0
	defb 000h,0ffh	; 9ca2
	defb 000h,0ffh	; 9ca4
	defb 000h,0feh	; 9ca6
	defb 001h,0fch	; 9ca8
	defb 003h,0f8h	; 9caa
	defb 006h,0f0h	; 9cac
	defb 00dh,0e0h	; 9cae
	defb 01ah,000h	; 9cb0
	defb 0ffh,000h	; 9cb2
	defb 0ffh,000h	; 9cb4
	defb 0cfh,000h	; 9cb6
	defb 0eeh,000h	; 9cb8
	defb 0fdh,000h	; 9cba
	defb 087h,000h	; 9cbc
	defb 02eh,000h	; 9cbe
	defb 08fh,000h	; 9cc0
	defb 040h,000h	; 9cc2
	defb 0ffh,000h	; 9cc4
	defb 004h,000h	; 9cc6
	defb 0ffh,000h	; 9cc8
	defb 000h,000h	; 9cca
	defb 0ffh,000h	; 9ccc
	defb 016h,0e0h	; 9cce
	defb 005h,0e0h	; 9cd0
	defb 01ch,0c0h	; 9cd2
	defb 035h,080h	; 9cd4
	defb 06bh,000h	; 9cd6
	defb 0d7h,000h	; 9cd8
	defb 0aeh,000h	; 9cda
	defb 07dh,000h	; 9cdc
	defb 0bbh,000h	; 9cde
	defb 0f6h,000h	; 9ce0
	defb 0edh,000h	; 9ce2
	defb 0dah,000h	; 9ce4
	defb 0b4h,000h	; 9ce6
	defb 069h,000h	; 9ce8
	defb 0d2h,000h	; 9cea
	defb 087h,000h	; 9cec
	defb 008h,000h	; 9cee
	defb 0d0h,000h	; 9cf0
	defb 0e2h,000h	; 9cf2
	defb 006h,000h	; 9cf4
	defb 0ffh,000h	; 9cf6
	defb 000h,000h	; 9cf8
	defb 0ffh,000h	; 9cfa
	defb 01ch,000h	; 9cfc
	defb 0e3h,000h	; 9cfe
	defb 05ch,000h	; 9d00
	defb 056h,000h	; 9d02
	defb 0f4h,000h	; 9d04
	defb 0ddh,000h	; 9d06
	defb 0b6h,000h	; 9d08
	defb 06fh,000h	; 9d0a
	defb 0dfh,000h	; 9d0c
	defb 0b4h,000h	; 9d0e
	defb 03eh,000h	; 9d10
	defb 03ah,000h	; 9d12
	defb 034h,000h	; 9d14
	defb 060h,000h	; 9d16
	defb 0e4h,000h	; 9d18
	defb 062h,000h	; 9d1a
	defb 065h,000h	; 9d1c
	defb 0c0h,000h	; 9d1e
	defb 0c9h,000h	; 9d20
	defb 0dch,000h	; 9d22
	defb 0d4h,000h	; 9d24
	defb 0cah,000h	; 9d26
	defb 0e0h,000h	; 9d28
	defb 01fh,000h	; 9d2a
	defb 0ffh,000h	; 9d2c
	defb 000h,000h	; 9d2e
	defb 0ffh,000h	; 9d30
	defb 070h,00fh	; 9d32
	defb 050h,00fh	; 9d34
	defb 0d0h,00fh	; 9d36
	defb 050h,00fh	; 9d38
	defb 0d0h,00fh	; 9d3a
	defb 0d0h,00fh	; 9d3c
	defb 0f0h,00fh	; 9d3e
	defb 050h,00fh	; 9d40
	defb 0f0h,00fh	; 9d42
	defb 0b0h,00fh	; 9d44
	defb 050h,007h	; 9d46
	defb 008h,001h	; 9d48
	defb 04eh,000h	; 9d4a
	defb 0afh,000h	; 9d4c
	defb 04fh,000h	; 9d4e
	defb 086h,000h	; 9d50
	defb 024h,000h	; 9d52
	defb 075h,000h	; 9d54
	defb 055h,000h	; 9d56
	defb 024h,000h	; 9d58
	defb 00fh,000h	; 9d5a
	defb 0f0h,000h	; 9d5c
	defb 0ffh,000h	; 9d5e
	defb 000h,000h	; 9d60
	defb 0ffh,000h	; 9d62
	defb 000h,0ffh	; 9d64
	defb 000h,0ffh	; 9d66
	defb 000h,0ffh	; 9d68
	defb 000h,0ffh	; 9d6a
	defb 000h,0ffh	; 9d6c
	defb 000h,0ffh	; 9d6e
	defb 000h,0ffh	; 9d70
	defb 000h,0ffh	; 9d72
	defb 000h,0ffh	; 9d74
	defb 000h,0ffh	; 9d76
	defb 000h,0ffh	; 9d78
	defb 000h,0ffh	; 9d7a
	defb 000h,07fh	; 9d7c
	defb 080h,01fh	; 9d7e
	defb 0e0h,00fh	; 9d80
	defb 010h,007h	; 9d82
	defb 0c8h,003h	; 9d84
	defb 0e8h,003h	; 9d86
	defb 028h,003h	; 9d88
	defb 0c8h,003h	; 9d8a
	defb 0f8h,003h	; 9d8c
	defb 020h,003h	; 9d8e
	defb 0fch,001h	; 9d90
	defb 004h,001h	; 9d92
	defb 0f8h,003h	; 9d94
	defb 000h,000h	; 9d96
	defb 0ffh,000h	; 9d98
	defb 0ffh,000h	; 9d9a
	defb 0ebh,000h	; 9d9c
	defb 064h,000h	; 9d9e
	defb 0ffh,000h	; 9da0
	defb 004h,000h	; 9da2
	defb 000h,000h	; 9da4
	defb 040h,000h	; 9da6
	defb 000h,000h	; 9da8
	defb 0ffh,000h	; 9daa
	defb 000h,000h	; 9dac
	defb 0dfh,000h	; 9dae
	defb 000h,000h	; 9db0
	defb 0ffh,000h	; 9db2
	defb 000h,000h	; 9db4
	defb 0ffh,000h	; 9db6
	defb 0ffh,000h	; 9db8
	defb 0feh,000h	; 9dba
	defb 089h,000h	; 9dbc
	defb 07fh,000h	; 9dbe
	defb 0a0h,000h	; 9dc0
	defb 040h,000h	; 9dc2
	defb 022h,000h	; 9dc4
	defb 040h,000h	; 9dc6
	defb 0ffh,000h	; 9dc8
	defb 007h,000h	; 9dca
	defb 0fah,000h	; 9dcc
	defb 007h,000h	; 9dce
	defb 0ffh,000h	; 9dd0
	defb 000h,000h	; 9dd2
	defb 0ffh,000h	; 9dd4
	defb 0fch,000h	; 9dd6
	defb 0ffh,000h	; 9dd8
	defb 083h,000h	; 9dda
	defb 0ffh,000h	; 9ddc
	defb 01dh,000h	; 9dde
	defb 02ch,000h	; 9de0
	defb 02ch,000h	; 9de2
	defb 00ch,000h	; 9de4
	defb 0ffh,000h	; 9de6
	defb 000h,000h	; 9de8
	defb 0ffh,000h	; 9dea
	defb 000h,000h	; 9dec
	defb 0ffh,000h	; 9dee
	defb 000h,000h	; 9df0
	defb 0ffh,000h	; 9df2
	defb 0bfh,000h	; 9df4
	defb 017h,000h	; 9df6
	defb 0c9h,000h	; 9df8
	defb 0ffh,000h	; 9dfa
	defb 017h,000h	; 9dfc
	defb 00eh,000h	; 9dfe
	defb 017h,000h	; 9e00
	defb 006h,000h	; 9e02
	defb 0ffh,000h	; 9e04
	defb 018h,000h	; 9e06
	defb 0e7h,000h	; 9e08
	defb 018h,000h	; 9e0a
	defb 0ffh,000h	; 9e0c
	defb 000h,000h	; 9e0e
	defb 0ffh,000h	; 9e10
	defb 0ffh,000h	; 9e12
	defb 0fdh,000h	; 9e14
	defb 013h,000h	; 9e16
	defb 0ffh,000h	; 9e18
	defb 0d8h,000h	; 9e1a
	defb 084h,000h	; 9e1c
	defb 040h,000h	; 9e1e
	defb 080h,000h	; 9e20
	defb 0ffh,000h	; 9e22
	defb 000h,000h	; 9e24
	defb 0ffh,000h	; 9e26
	defb 000h,000h	; 9e28
	defb 0ffh,000h	; 9e2a
	defb 000h,000h	; 9e2c
	defb 0ffh,000h	; 9e2e
	defb 0f9h,000h	; 9e30
	defb 0feh,000h	; 9e32
	defb 007h,000h	; 9e34
	defb 07fh,000h	; 9e36
	defb 000h,000h	; 9e38
	defb 024h,000h	; 9e3a
	defb 000h,000h	; 9e3c
	defb 000h,000h	; 9e3e
	defb 0ffh,000h	; 9e40
	defb 040h,000h	; 9e42
	defb 0bfh,000h	; 9e44
	defb 040h,000h	; 9e46
	defb 0bfh,000h	; 9e48
	defb 000h,000h	; 9e4a
	defb 0ffh,000h	; 9e4c
	defb 07fh,000h	; 9e4e
	defb 02fh,000h	; 9e50
	defb 093h,000h	; 9e52
	defb 0dfh,000h	; 9e54
	defb 000h,000h	; 9e56
	defb 048h,000h	; 9e58
	defb 000h,000h	; 9e5a
	defb 000h,000h	; 9e5c
	defb 0ffh,000h	; 9e5e
	defb 002h,000h	; 9e60
	defb 0fdh,000h	; 9e62
	defb 002h,000h	; 9e64
	defb 0ffh,000h	; 9e66
	defb 01ch,0e3h	; 9e68
	defb 036h,0c1h	; 9e6a
	defb 022h,0c1h	; 9e6c
	defb 036h,0c1h	; 9e6e
	defb 022h,0c1h	; 9e70
	defb 026h,0c1h	; 9e72
	defb 022h,0c1h	; 9e74
	defb 03eh,0c1h	; 9e76
	defb 026h,0c1h	; 9e78
	defb 067h,080h	; 9e7a
	defb 0c5h,000h	; 9e7c
	defb 084h,000h	; 9e7e
	defb 084h,000h	; 9e80
	defb 0e7h,000h	; 9e82
	defb 03eh,0c1h	; 9e84
	defb 000h,0ffh	; 9e86
	defb 000h,0ffh	; 9e88
	defb 07fh,080h	; 9e8a
	defb 0d5h,000h	; 9e8c
	defb 080h,000h	; 9e8e
	defb 0d0h,000h	; 9e90
	defb 07fh,080h	; 9e92
	defb 000h,0ffh	; 9e94
	defb 000h,0ffh	; 9e96
	defb 01eh,0e1h	; 9e98
	defb 032h,0c1h	; 9e9a
	defb 0e3h,000h	; 9e9c
	defb 0ffh,000h	; 9e9e
	defb 081h,000h	; 9ea0
	defb 081h,000h	; 9ea2
	defb 0e3h,000h	; 9ea4
	defb 032h,0c1h	; 9ea6
	defb 01eh,0e1h	; 9ea8
	defb 03ch,0c3h	; 9eaa
	defb 026h,0c1h	; 9eac
	defb 027h,0c0h	; 9eae
	defb 039h,0c0h	; 9eb0
	defb 018h,0e0h	; 9eb2
	defb 004h,0f8h	; 9eb4
	defb 007h,0f8h	; 9eb6
	defb 003h,0fch	; 9eb8
	defb 001h,0feh	; 9eba
	defb 001h,0feh	; 9ebc
	defb 001h,0feh	; 9ebe
	defb 001h,0feh	; 9ec0
	defb 000h,0ffh	; 9ec2
	defb 000h,0ffh	; 9ec4
	defb 080h,07fh	; 9ec6
	defb 0c0h,03fh	; 9ec8
	defb 0e0h,01fh	; 9eca
	defb 0feh,001h	; 9ecc
	defb 032h,001h	; 9ece
	defb 01ah,001h	; 9ed0
	defb 08eh,001h	; 9ed2
	defb 046h,001h	; 9ed4
	defb 02eh,001h	; 9ed6
	defb 0f8h,007h	; 9ed8
	defb 000h,0ffh	; 9eda
	defb 000h,0ffh	; 9edc
	defb 001h,0feh	; 9ede
	defb 003h,0fch	; 9ee0
	defb 006h,0f8h	; 9ee2
	defb 07eh,080h	; 9ee4
	defb 049h,080h	; 9ee6
	defb 051h,080h	; 9ee8
	defb 063h,080h	; 9eea
	defb 046h,080h	; 9eec
	defb 06ch,080h	; 9eee
	defb 01fh,0e0h	; 9ef0
	defb 078h,087h	; 9ef2
	defb 0c8h,007h	; 9ef4
	defb 0c8h,007h	; 9ef6
	defb 038h,007h	; 9ef8
	defb 030h,00fh	; 9efa
	defb 060h,01fh	; 9efc
	defb 0e0h,01fh	; 9efe
	defb 0c0h,03fh	; 9f00
	defb 080h,07fh	; 9f02
	defb 080h,07fh	; 9f04
	defb 080h,07fh	; 9f06
	defb 080h,07fh	; 9f08
	defb 003h,0fch	; 9f0a
	defb 002h,0fch	; 9f0c
	defb 00fh,0f0h	; 9f0e
	defb 01ah,0e0h	; 9f10
	defb 034h,0c0h	; 9f12
	defb 03eh,0c0h	; 9f14
	defb 02ch,0c0h	; 9f16
	defb 03eh,0c0h	; 9f18
	defb 015h,0e0h	; 9f1a
	defb 01ah,0e0h	; 9f1c
	defb 00fh,0f0h	; 9f1e
	defb 00fh,0f0h	; 9f20
	defb 004h,0f8h	; 9f22
	defb 007h,0f8h	; 9f24
	defb 00ch,0f0h	; 9f26
	defb 01ah,0e0h	; 9f28
	defb 036h,0c0h	; 9f2a
	defb 02ah,0c0h	; 9f2c
	defb 036h,0c0h	; 9f2e
	defb 02ah,0c0h	; 9f30
	defb 036h,0c0h	; 9f32
	defb 02ah,0c0h	; 9f34
	defb 01fh,0e0h	; 9f36
	defb 080h,07fh	; 9f38
	defb 080h,07fh	; 9f3a
	defb 0e0h,01fh	; 9f3c
	defb 030h,00fh	; 9f3e
	defb 010h,00fh	; 9f40
	defb 008h,007h	; 9f42
	defb 008h,007h	; 9f44
	defb 018h,007h	; 9f46
	defb 010h,00fh	; 9f48
	defb 030h,00fh	; 9f4a
	defb 020h,01fh	; 9f4c
	defb 0e0h,01fh	; 9f4e
	defb 040h,03fh	; 9f50
	defb 0c0h,03fh	; 9f52
	defb 060h,01fh	; 9f54
	defb 0b0h,00fh	; 9f56
	defb 098h,007h	; 9f58
	defb 088h,007h	; 9f5a
	defb 088h,007h	; 9f5c
	defb 088h,007h	; 9f5e
	defb 088h,007h	; 9f60
	defb 088h,007h	; 9f62
	defb 0f0h,00fh	; 9f64

; ----------------------------------------------------------------------
; DATOS hueco_figuras: Ceros
;   0x9f66..0x9f7e  (24 bytes)
DATA_hueco_figuras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 9f76  ........

; ----------------------------------------------------------------------
; DATOS tabla_bloques: Los 27 bloques del fondo, de 256 puntos cada uno.
;   Distancias desde aqui
;   0x9f7e..0x9fb4  (54 bytes)
DATA_tabla_bloques:
	defw 00064h,00065h,0008dh,0010fh,00179h,00210h,0024dh,002b1h,00309h	; 9f7e
	defw 00385h,003fbh,00441h,0049ch,00518h,0055eh,005a1h,00647h,006aeh	; 9f90
	defw 006f4h,00716h,0073eh,00787h,007c4h,0083ah,008a1h,008fch,00948h	; 9fa2

; ----------------------------------------------------------------------
; DATOS resto_bloques: Codigo de otro programa ("call 0xDE30", "call
;   0xD957"...) que quedo detras de la tabla. Ningun mapa pide un bloque mayor
;   que el 26
;   0x9fb4..0x9fe2  (46 bytes)
DATA_resto_bloques:
	defb 0cdh,030h,0deh,0cdh,057h,0d9h,0cdh,067h,0d9h,021h,06dh,0d7h,0cdh,03ah,0d7h,030h	; 9fb4  .0..W..g.!m..:.0
	defb 0f5h,018h,0f0h,021h,07fh,0deh,0cdh,030h,0deh,0cdh,0b8h,0d8h,0cdh,057h,0d9h,0cdh	; 9fc4  ...!...0.....W..
	defb 067h,0d9h,021h,092h,0d7h,0cdh,03ah,0d7h,030h,0f5h,018h,0f0h,0e5h,0cdh	; 9fd4  g.!...:.0.....

; ----------------------------------------------------------------------
; DATOS bloques: Lo que lleva cada bloque: dibujo, x y altura; un 0 lo cierra
;   0x9fe2..0xa8fc  (2330 bytes)
DATA_bloques:
	defb 000h	; 9fe2
	defb 027h,000h,01eh	; 9fe3
	defb 027h,018h,01eh	; 9fe6
	defb 027h,030h,01eh	; 9fe9
	defb 027h,048h,01eh	; 9fec
	defb 026h,060h,01eh	; 9fef
	defb 027h,070h,01eh	; 9ff2
	defb 027h,088h,01eh	; 9ff5
	defb 027h,0a0h,01eh	; 9ff8
	defb 025h,0b8h,01eh	; 9ffb
	defb 027h,0d8h,01eh	; 9ffe
	defb 027h,0d8h,01eh	; a001
	defb 027h,0e0h,01eh	; a004
	defb 027h,0e8h,01eh	; a007
	defb 000h,019h,000h	; a00a
	defb 019h,01bh,008h	; a00d
	defb 019h,01bh,010h	; a010
	defb 019h,01bh,018h	; a013
	defb 019h,01bh,020h	; a016
	defb 019h,01bh,028h	; a019
	defb 019h,021h,028h	; a01c
	defb 036h,021h,028h	; a01f
	defb 03dh,020h,028h	; a022
	defb 045h,020h,028h	; a025
	defb 04ch,01fh,028h	; a028
	defb 053h,01bh,030h	; a02b
	defb 019h,01ah,038h	; a02e
	defb 019h,019h,040h	; a031
	defb 019h,01ah,048h	; a034
	defb 019h,019h,050h	; a037
	defb 019h,01ah,058h	; a03a
	defb 019h,019h,060h	; a03d
	defb 019h,01ah,068h	; a040
	defb 019h,019h,070h	; a043
	defb 019h,01ah,078h	; a046
	defb 019h,019h,080h	; a049
	defb 019h,01ah,088h	; a04c
	defb 019h,024h,088h	; a04f
	defb 037h,024h,088h	; a052
	defb 03fh,023h,088h	; a055
	defb 047h,022h,088h	; a058
	defb 04eh,022h,088h	; a05b
	defb 051h,022h,088h	; a05e
	defb 054h,019h,090h	; a061
	defb 019h,01ah,098h	; a064
	defb 019h,019h,0a0h	; a067
	defb 019h,01ah,0a8h	; a06a
	defb 019h,019h,0b0h	; a06d
	defb 019h,01ah,0b8h	; a070
	defb 019h,019h,0c0h	; a073
	defb 019h,01ah,0c8h	; a076
	defb 019h,019h,0d0h	; a079
	defb 019h,01bh,0d8h	; a07c
	defb 019h,01bh,0e0h	; a07f
	defb 019h,01bh,0e8h	; a082
	defb 019h,01bh,0f0h	; a085
	defb 019h,01ah,0f8h	; a088
	defb 019h,000h,012h	; a08b
	defb 000h,019h,01dh	; a08e
	defb 000h,026h,012h	; a091
	defb 010h,019h,01dh	; a094
	defb 010h,026h,012h	; a097
	defb 020h,019h,01dh	; a09a
	defb 020h,026h,012h	; a09d
	defb 030h,019h,01dh	; a0a0
	defb 030h,026h,012h	; a0a3
	defb 040h,019h,01dh	; a0a6
	defb 040h,026h,012h	; a0a9
	defb 050h,019h,01dh	; a0ac
	defb 050h,026h,012h	; a0af
	defb 060h,019h,01dh	; a0b2
	defb 060h,026h,024h	; a0b5
	defb 068h,036h,024h	; a0b8
	defb 068h,03eh,024h	; a0bb
	defb 068h,04bh,024h	; a0be
	defb 068h,046h,024h	; a0c1
	defb 068h,03ch,023h	; a0c4
	defb 068h,051h,022h	; a0c7
	defb 068h,059h,012h	; a0ca
	defb 070h,019h,01dh	; a0cd
	defb 070h,026h,012h	; a0d0
	defb 080h,019h,01dh	; a0d3
	defb 080h,026h,012h	; a0d6
	defb 090h,019h,01dh	; a0d9
	defb 090h,026h,012h	; a0dc
	defb 0a0h,019h,01dh	; a0df
	defb 0a0h,026h,012h	; a0e2
	defb 0b0h,019h,01dh	; a0e5
	defb 0b0h,026h,019h	; a0e8
	defb 0c0h,019h,027h	; a0eb
	defb 0c8h,01eh,027h	; a0ee
	defb 0e0h,01eh,027h	; a0f1
	defb 0e8h,01eh,000h	; a0f4
	defb 026h,000h,01eh	; a0f7
	defb 01ah,010h,019h	; a0fa
	defb 028h,018h,019h	; a0fd
	defb 032h,018h,038h	; a100
	defb 032h,020h,039h	; a103
	defb 030h,020h,040h	; a106
	defb 029h,028h,019h	; a109
	defb 029h,030h,019h	; a10c
	defb 032h,030h,039h	; a10f
	defb 030h,030h,03fh	; a112
	defb 029h,038h,019h	; a115
	defb 02ah,040h,019h	; a118
	defb 032h,040h,039h	; a11b
	defb 030h,040h,03eh	; a11e
	defb 02bh,048h,019h	; a121
	defb 02bh,050h,019h	; a124
	defb 03fh,050h,039h	; a127
	defb 02bh,058h,019h	; a12a
	defb 03fh,058h,039h	; a12d
	defb 02bh,060h,019h	; a130
	defb 03fh,060h,039h	; a133
	defb 02ch,068h,019h	; a136
	defb 03fh,068h,039h	; a139
	defb 029h,070h,019h	; a13c
	defb 033h,070h,039h	; a13f
	defb 033h,070h,041h	; a142
	defb 033h,070h,047h	; a145
	defb 031h,070h,04eh	; a148
	defb 02ah,078h,019h	; a14b
	defb 02bh,080h,019h	; a14e
	defb 02bh,088h,019h	; a151
	defb 02ch,090h,019h	; a154
	defb 023h,090h,038h	; a157
	defb 023h,090h,039h	; a15a
	defb 023h,090h,03fh	; a15d
	defb 023h,090h,047h	; a160
	defb 022h,090h,04fh	; a163
	defb 02dh,098h,019h	; a166
	defb 02eh,0a8h,019h	; a169
	defb 02eh,0b0h,019h	; a16c
	defb 02eh,0b8h,019h	; a16f
	defb 02eh,0c0h,019h	; a172
	defb 02eh,0c8h,019h	; a175
	defb 02eh,0d0h,019h	; a178
	defb 046h,0d0h,039h	; a17b
	defb 02eh,0d8h,019h	; a17e
	defb 02eh,0e0h,019h	; a181
	defb 02eh,0e8h,019h	; a184
	defb 02eh,0f0h,019h	; a187
	defb 01ah,0f8h,019h	; a18a
	defb 000h,01ch,000h	; a18d
	defb 019h,00fh,000h	; a190
	defb 028h,01dh,008h	; a193
	defb 018h,00fh,010h	; a196
	defb 028h,01dh,018h	; a199
	defb 018h,00fh,020h	; a19c
	defb 028h,01dh,028h	; a19f
	defb 018h,01dh,038h	; a1a2
	defb 018h,00fh,038h	; a1a5
	defb 028h,01dh,048h	; a1a8
	defb 018h,00fh,050h	; a1ab
	defb 028h,01dh,058h	; a1ae
	defb 018h,01dh,068h	; a1b1
	defb 018h,01ah,078h	; a1b4
	defb 019h,025h,080h	; a1b7
	defb 01eh,027h,098h	; a1ba
	defb 01eh,027h,0b0h	; a1bd
	defb 01eh,027h,0c8h	; a1c0
	defb 01eh,026h,0e0h	; a1c3
	defb 01eh,027h,0e8h	; a1c6
	defb 01eh,000h,012h	; a1c9
	defb 000h,019h,039h	; a1cc
	defb 008h,028h,039h	; a1cf
	defb 008h,02fh,037h	; a1d2
	defb 008h,037h,012h	; a1d5
	defb 010h,019h,035h	; a1d8
	defb 010h,03eh,012h	; a1db
	defb 020h,019h,012h	; a1de
	defb 030h,019h,012h	; a1e1
	defb 040h,019h,024h	; a1e4
	defb 040h,028h,024h	; a1e7
	defb 040h,030h,024h	; a1ea
	defb 040h,037h,023h	; a1ed
	defb 040h,03eh,023h	; a1f0
	defb 040h,046h,023h	; a1f3
	defb 040h,04dh,022h	; a1f6
	defb 040h,053h,012h	; a1f9
	defb 050h,019h,012h	; a1fc
	defb 060h,019h,012h	; a1ff
	defb 070h,019h,012h	; a202
	defb 080h,019h,01fh	; a205
	defb 080h,04bh,021h	; a208
	defb 080h,044h,021h	; a20b
	defb 080h,03ch,021h	; a20e
	defb 080h,035h,020h	; a211
	defb 080h,02eh,021h	; a214
	defb 080h,027h,012h	; a217
	defb 090h,019h,012h	; a21a
	defb 0a0h,019h,012h	; a21d
	defb 0b0h,019h,012h	; a220
	defb 0c0h,019h,012h	; a223
	defb 0d0h,019h,012h	; a226
	defb 0e0h,019h,012h	; a229
	defb 0f0h,019h,000h	; a22c
	defb 03ah,000h,01ch	; a22f
	defb 03ah,010h,01ch	; a232
	defb 03ah,020h,01ch	; a235
	defb 03ah,030h,01ch	; a238
	defb 02fh,040h,01ch	; a23b
	defb 02fh,050h,01ch	; a23e
	defb 02fh,068h,01ch	; a241
	defb 03ah,078h,01ch	; a244
	defb 019h,090h,019h	; a247
	defb 02dh,098h,019h	; a24a
	defb 02ah,0a8h,019h	; a24d
	defb 02bh,0b0h,019h	; a250
	defb 024h,0b0h,041h	; a253
	defb 024h,0b0h,049h	; a256
	defb 022h,0b0h,051h	; a259
	defb 024h,0b0h,039h	; a25c
	defb 02bh,0b8h,019h	; a25f
	defb 02bh,0c0h,019h	; a262
	defb 02bh,0c8h,019h	; a265
	defb 02bh,0d0h,019h	; a268
	defb 02bh,0d8h,019h	; a26b
	defb 02bh,0e0h,019h	; a26e
	defb 02bh,0e8h,019h	; a271
	defb 02bh,0f0h,019h	; a274
	defb 033h,0f0h,039h	; a277
	defb 031h,0f0h,040h	; a27a
	defb 02bh,0f8h,019h	; a27d
	defb 033h,0f8h,039h	; a280
	defb 031h,0f8h,040h	; a283
	defb 000h,02bh,000h	; a286
	defb 019h,033h,000h	; a289
	defb 039h,031h,000h	; a28c
	defb 040h,02bh,008h	; a28f
	defb 019h,033h,008h	; a292
	defb 039h,031h,008h	; a295
	defb 040h,02bh,010h	; a298
	defb 019h,033h,010h	; a29b
	defb 039h,031h,010h	; a29e
	defb 03fh,02ch,018h	; a2a1
	defb 019h,033h,018h	; a2a4
	defb 039h,031h,018h	; a2a7
	defb 040h,02dh,020h	; a2aa
	defb 019h,031h,020h	; a2ad
	defb 040h,033h,020h	; a2b0
	defb 039h,031h,028h	; a2b3
	defb 043h,033h,028h	; a2b6
	defb 039h,033h,028h	; a2b9
	defb 03eh,02eh,030h	; a2bc
	defb 019h,031h,030h	; a2bf
	defb 045h,033h,030h	; a2c2
	defb 03dh,033h,030h	; a2c5
	defb 039h,02eh,038h	; a2c8
	defb 019h,02eh,038h	; a2cb
	defb 019h,032h,038h	; a2ce
	defb 039h,030h,038h	; a2d1
	defb 041h,02eh,040h	; a2d4
	defb 019h,02eh,048h	; a2d7
	defb 019h,02eh,050h	; a2da
	defb 019h,02eh,058h	; a2dd
	defb 019h,02eh,060h	; a2e0
	defb 019h,02eh,068h	; a2e3
	defb 019h,028h,070h	; a2e6
	defb 019h,01ah,080h	; a2e9
	defb 019h,03ah,088h	; a2ec
	defb 01dh,03ah,098h	; a2ef
	defb 01dh,03ah,0a8h	; a2f2
	defb 01dh,03ah,0b8h	; a2f5
	defb 01dh,03ah,0c8h	; a2f8
	defb 01dh,03ah,0d8h	; a2fb
	defb 01dh,03ah,0e8h	; a2fe
	defb 01dh,000h,01ah	; a301
	defb 000h,019h,01dh	; a304
	defb 008h,018h,01dh	; a307
	defb 008h,026h,03dh	; a30a
	defb 010h,038h,029h	; a30d
	defb 018h,019h,02ah	; a310
	defb 020h,019h,02bh	; a313
	defb 028h,019h,02bh	; a316
	defb 030h,019h,043h	; a319
	defb 030h,038h,02ch	; a31c
	defb 038h,019h,02dh	; a31f
	defb 040h,019h,03dh	; a322
	defb 048h,038h,028h	; a325
	defb 050h,01ah,028h	; a328
	defb 050h,019h,029h	; a32b
	defb 060h,019h,02ah	; a32e
	defb 068h,01ah,043h	; a331
	defb 068h,039h,02ah	; a334
	defb 068h,019h,02bh	; a337
	defb 070h,019h,02bh	; a33a
	defb 078h,019h,02bh	; a33d
	defb 080h,019h,02ch	; a340
	defb 088h,019h,021h	; a343
	defb 088h,038h,021h	; a346
	defb 088h,039h,021h	; a349
	defb 088h,03fh,020h	; a34c
	defb 088h,044h,020h	; a34f
	defb 088h,04ah,020h	; a352
	defb 088h,050h,01fh	; a355
	defb 088h,056h,02dh	; a358
	defb 090h,019h,045h	; a35b
	defb 0a0h,01ah,02eh	; a35e
	defb 0b8h,019h,02eh	; a361
	defb 0c0h,019h,02dh	; a364
	defb 0c8h,019h,02ah	; a367
	defb 0d8h,019h,02bh	; a36a
	defb 0e0h,019h,02bh	; a36d
	defb 0e8h,019h,02bh	; a370
	defb 0f0h,019h,02bh	; a373
	defb 0f8h,019h,000h	; a376
	defb 02ch,000h,019h	; a379
	defb 02dh,008h,019h	; a37c
	defb 02eh,018h,019h	; a37f
	defb 03bh,020h,019h	; a382
	defb 03ah,030h,020h	; a385
	defb 03ah,040h,020h	; a388
	defb 03ah,050h,020h	; a38b
	defb 03ah,060h,020h	; a38e
	defb 03ah,070h,020h	; a391
	defb 03ah,080h,020h	; a394
	defb 03ch,098h,019h	; a397
	defb 02dh,0a8h,019h	; a39a
	defb 03dh,0a8h,038h	; a39d
	defb 02eh,0b8h,019h	; a3a0
	defb 02eh,0c0h,019h	; a3a3
	defb 02eh,0c8h,019h	; a3a6
	defb 02eh,0d0h,019h	; a3a9
	defb 043h,0d0h,039h	; a3ac
	defb 02ah,0d8h,019h	; a3af
	defb 02bh,0e0h,019h	; a3b2
	defb 02bh,0e8h,019h	; a3b5
	defb 02ch,0f0h,019h	; a3b8
	defb 02eh,0f8h,019h	; a3bb
	defb 000h,019h,000h	; a3be
	defb 019h,01ah,008h	; a3c1
	defb 019h,046h,008h	; a3c4
	defb 037h,01ah,010h	; a3c7
	defb 019h,01ah,018h	; a3ca
	defb 019h,01ah,020h	; a3cd
	defb 019h,01ah,028h	; a3d0
	defb 019h,038h,028h	; a3d3
	defb 037h,036h,028h	; a3d6
	defb 03fh,01ah,030h	; a3d9
	defb 019h,034h,030h	; a3dc
	defb 047h,01ah,038h	; a3df
	defb 019h,03bh,040h	; a3e2
	defb 019h,03fh,050h	; a3e5
	defb 020h,041h,058h	; a3e8
	defb 020h,041h,070h	; a3eb
	defb 020h,041h,088h	; a3ee
	defb 020h,041h,0a0h	; a3f1
	defb 020h,03fh,0b8h	; a3f4
	defb 020h,03fh,0c0h	; a3f7
	defb 020h,03fh,0c8h	; a3fa
	defb 020h,03ch,0d0h	; a3fd
	defb 019h,039h,0d8h	; a400
	defb 039h,037h,0d8h	; a403
	defb 040h,039h,0d8h	; a406
	defb 037h,035h,0e0h	; a409
	defb 048h,02eh,0e0h	; a40c
	defb 019h,02eh,0e8h	; a40f
	defb 019h,02eh,0f0h	; a412
	defb 019h,02eh,0f8h	; a415
	defb 019h,000h,02ah	; a418
	defb 000h,019h,02bh	; a41b
	defb 008h,019h,02bh	; a41e
	defb 010h,019h,020h	; a421
	defb 010h,039h,020h	; a424
	defb 010h,03eh,020h	; a427
	defb 010h,043h,020h	; a42a
	defb 010h,049h,020h	; a42d
	defb 010h,04dh,01fh	; a430
	defb 010h,053h,020h	; a433
	defb 010h,037h,02ch	; a436
	defb 018h,019h,029h	; a439
	defb 020h,019h,02ah	; a43c
	defb 028h,01ah,02bh	; a43f
	defb 028h,019h,02bh	; a442
	defb 030h,019h,02ch	; a445
	defb 038h,019h,02dh	; a448
	defb 040h,019h,02eh	; a44b
	defb 050h,019h,03bh	; a44e
	defb 058h,019h,040h	; a451
	defb 068h,020h,040h	; a454
	defb 068h,027h,040h	; a457
	defb 068h,02eh,033h	; a45a
	defb 078h,020h,033h	; a45d
	defb 078h,026h,031h	; a460
	defb 078h,02eh,030h	; a463
	defb 078h,036h,041h	; a466
	defb 080h,020h,03fh	; a469
	defb 098h,021h,040h	; a46c
	defb 098h,031h,03fh	; a46f
	defb 0a0h,021h,03fh	; a472
	defb 0a8h,021h,041h	; a475
	defb 0a8h,021h,032h	; a478
	defb 0c0h,022h,032h	; a47b
	defb 0c0h,02ah,032h	; a47e
	defb 0c0h,032h,030h	; a481
	defb 0c0h,03ah,03ch	; a484
	defb 0d0h,019h,02eh	; a487
	defb 0e0h,019h,02eh	; a48a
	defb 0e8h,019h,02eh	; a48d
	defb 0f0h,019h,02eh	; a490
	defb 0f8h,019h,000h	; a493
	defb 01eh,000h,015h	; a496
	defb 01eh,010h,015h	; a499
	defb 01eh,020h,015h	; a49c
	defb 021h,020h,039h	; a49f
	defb 021h,020h,03fh	; a4a2
	defb 020h,020h,046h	; a4a5
	defb 01fh,020h,04eh	; a4a8
	defb 01eh,030h,015h	; a4ab
	defb 01eh,040h,015h	; a4ae
	defb 01eh,050h,015h	; a4b1
	defb 01eh,060h,015h	; a4b4
	defb 01eh,070h,015h	; a4b7
	defb 01eh,080h,015h	; a4ba
	defb 01eh,090h,015h	; a4bd
	defb 01dh,0a0h,019h	; a4c0
	defb 01dh,0b0h,019h	; a4c3
	defb 01dh,0c0h,019h	; a4c6
	defb 038h,0c0h,029h	; a4c9
	defb 038h,0c0h,030h	; a4cc
	defb 036h,0c0h,037h	; a4cf
	defb 034h,0c8h,03fh	; a4d2
	defb 01dh,0d0h,019h	; a4d5
	defb 025h,0e0h,01eh	; a4d8
	defb 000h,027h,000h	; a4db
	defb 01eh,026h,018h	; a4de
	defb 01eh,01dh,028h	; a4e1
	defb 019h,039h,030h	; a4e4
	defb 029h,039h,030h	; a4e7
	defb 030h,037h,030h	; a4ea
	defb 038h,01dh,038h	; a4ed
	defb 019h,035h,038h	; a4f0
	defb 03fh,01dh,048h	; a4f3
	defb 019h,01eh,058h	; a4f6
	defb 015h,01eh,068h	; a4f9
	defb 015h,01eh,078h	; a4fc
	defb 015h,01eh,088h	; a4ff
	defb 015h,01ch,098h	; a502
	defb 019h,00fh,098h	; a505
	defb 027h,012h,0a0h	; a508
	defb 019h,012h,0b0h	; a50b
	defb 019h,00fh,0b0h	; a50e
	defb 026h,012h,0c0h	; a511
	defb 019h,01eh,0d0h	; a514
	defb 015h,01eh,0e0h	; a517
	defb 015h,01eh,0f0h	; a51a
	defb 015h,000h,01eh	; a51d
	defb 000h,015h,024h	; a520
	defb 008h,038h,024h	; a523
	defb 008h,03fh,023h	; a526
	defb 008h,045h,023h	; a529
	defb 008h,04dh,023h	; a52c
	defb 008h,054h,022h	; a52f
	defb 008h,05ah,01eh	; a532
	defb 010h,015h,01eh	; a535
	defb 020h,015h,01eh	; a538
	defb 030h,015h,01eh	; a53b
	defb 040h,015h,01eh	; a53e
	defb 050h,015h,041h	; a541
	defb 060h,019h,032h	; a544
	defb 060h,02fh,030h	; a547
	defb 060h,037h,033h	; a54a
	defb 070h,02fh,031h	; a54d
	defb 070h,034h,041h	; a550
	defb 078h,019h,032h	; a553
	defb 078h,02fh,030h	; a556
	defb 078h,037h,031h	; a559
	defb 088h,02fh,041h	; a55c
	defb 090h,019h,032h	; a55f
	defb 090h,02fh,031h	; a562
	defb 0a0h,030h,033h	; a565
	defb 0a8h,019h,033h	; a568
	defb 0a8h,020h,033h	; a56b
	defb 0a8h,028h,033h	; a56e
	defb 0a8h,02dh,031h	; a571
	defb 0a8h,030h,031h	; a574
	defb 0b0h,030h,030h	; a577
	defb 0b0h,02fh,032h	; a57a
	defb 0b0h,029h,032h	; a57d
	defb 0b0h,024h,040h	; a580
	defb 0b0h,01dh,040h	; a583
	defb 0b0h,019h,040h	; a586
	defb 0b0h,01dh,040h	; a589
	defb 0c0h,01dh,040h	; a58c
	defb 0c0h,019h,040h	; a58f
	defb 0c0h,01dh,03eh	; a592
	defb 0c0h,024h,031h	; a595
	defb 0c0h,029h,033h	; a598
	defb 0d0h,021h,033h	; a59b
	defb 0d0h,027h,031h	; a59e
	defb 0d0h,02dh,033h	; a5a1
	defb 0d8h,021h,033h	; a5a4
	defb 0d8h,028h,031h	; a5a7
	defb 0d8h,02eh,033h	; a5aa
	defb 0e0h,021h,033h	; a5ad
	defb 0e0h,027h,031h	; a5b0
	defb 0e0h,02ah,033h	; a5b3
	defb 0e8h,020h,033h	; a5b6
	defb 0e8h,027h,033h	; a5b9
	defb 0e8h,02dh,031h	; a5bc
	defb 0e8h,031h,03ch	; a5bf
	defb 0f0h,019h,000h	; a5c2
	defb 02ah,000h,019h	; a5c5
	defb 02bh,008h,019h	; a5c8
	defb 046h,008h,039h	; a5cb
	defb 02bh,010h,019h	; a5ce
	defb 02bh,018h,019h	; a5d1
	defb 02bh,020h,019h	; a5d4
	defb 02ch,028h,019h	; a5d7
	defb 02dh,030h,019h	; a5da
	defb 043h,030h,039h	; a5dd
	defb 046h,038h,038h	; a5e0
	defb 02eh,040h,019h	; a5e3
	defb 02eh,048h,019h	; a5e6
	defb 02eh,050h,019h	; a5e9
	defb 02eh,058h,019h	; a5ec
	defb 046h,058h,039h	; a5ef
	defb 02ah,060h,019h	; a5f2
	defb 02bh,068h,019h	; a5f5
	defb 02bh,070h,019h	; a5f8
	defb 02ch,078h,019h	; a5fb
	defb 045h,080h,019h	; a5fe
	defb 043h,080h,039h	; a601
	defb 046h,088h,039h	; a604
	defb 02eh,098h,019h	; a607
	defb 045h,0a0h,019h	; a60a
	defb 046h,0a8h,039h	; a60d
	defb 02eh,0b8h,019h	; a610
	defb 045h,0c0h,019h	; a613
	defb 043h,0d0h,039h	; a616
	defb 02eh,0d8h,019h	; a619
	defb 02eh,0e0h,019h	; a61c
	defb 046h,0e0h,038h	; a61f
	defb 02eh,0e8h,019h	; a622
	defb 02eh,0f0h,019h	; a625
	defb 02eh,0f8h,019h	; a628
	defb 000h,01eh,000h	; a62b
	defb 015h,01eh,010h	; a62e
	defb 015h,01eh,020h	; a631
	defb 015h,046h,020h	; a634
	defb 039h,01eh,030h	; a637
	defb 015h,045h,040h	; a63a
	defb 019h,043h,040h	; a63d
	defb 039h,045h,058h	; a640
	defb 019h,046h,058h	; a643
	defb 039h,029h,070h	; a646
	defb 019h,045h,078h	; a649
	defb 019h,043h,078h	; a64c
	defb 039h,046h,090h	; a64f
	defb 039h,029h,090h	; a652
	defb 019h,045h,098h	; a655
	defb 019h,029h,0b0h	; a658
	defb 019h,045h,0b8h	; a65b
	defb 019h,043h,0c8h	; a65e
	defb 039h,046h,0d0h	; a661
	defb 039h,029h,0d0h	; a664
	defb 019h,045h,0d8h	; a667
	defb 019h,029h,0f0h	; a66a
	defb 019h,029h,0f8h	; a66d
	defb 019h,000h,045h	; a670
	defb 000h,019h,046h	; a673
	defb 010h,039h,045h	; a676
	defb 018h,019h,045h	; a679
	defb 030h,019h,047h	; a67c
	defb 040h,012h,048h	; a67f
	defb 060h,012h,03ah	; a682
	defb 080h,01ch,047h	; a685
	defb 088h,012h,048h	; a688
	defb 0b8h,012h,03ah	; a68b
	defb 0d8h,01ch,03ah	; a68e
	defb 0e8h,01ch,000h	; a691
	defb 03ah,000h,01ch	; a694
	defb 03ah,010h,01ch	; a697
	defb 047h,028h,012h	; a69a
	defb 048h,050h,012h	; a69d
	defb 03ah,070h,01ch	; a6a0
	defb 047h,078h,012h	; a6a3
	defb 048h,090h,012h	; a6a6
	defb 03ah,0b0h,01ch	; a6a9
	defb 01dh,0c8h,019h	; a6ac
	defb 01dh,0d0h,019h	; a6af
	defb 01dh,0e0h,019h	; a6b2
	defb 01bh,0f0h,019h	; a6b5
	defb 01bh,0f8h,019h	; a6b8
	defb 000h,02ah,000h	; a6bb
	defb 019h,02bh,008h	; a6be
	defb 019h,046h,008h	; a6c1
	defb 039h,02bh,010h	; a6c4
	defb 019h,02bh,018h	; a6c7
	defb 019h,02ch,020h	; a6ca
	defb 019h,02eh,028h	; a6cd
	defb 019h,046h,028h	; a6d0
	defb 039h,045h,030h	; a6d3
	defb 019h,046h,048h	; a6d6
	defb 039h,02eh,048h	; a6d9
	defb 019h,045h,050h	; a6dc
	defb 019h,03bh,068h	; a6df
	defb 019h,03ah,078h	; a6e2
	defb 01fh,03ah,090h	; a6e5
	defb 01fh,03ch,0a8h	; a6e8
	defb 019h,028h,0b8h	; a6eb
	defb 019h,046h,0b8h	; a6ee
	defb 039h,02ah,0c8h	; a6f1
	defb 019h,02bh,0d0h	; a6f4
	defb 019h,02ch,0d8h	; a6f7
	defb 019h,02eh,0e0h	; a6fa
	defb 019h,046h,0e0h	; a6fd
	defb 039h,045h,0e8h	; a700
	defb 019h,000h,027h	; a703
	defb 000h,01eh,027h	; a706
	defb 018h,01eh,027h	; a709
	defb 030h,01eh,03ah	; a70c
	defb 048h,01eh,039h	; a70f
	defb 060h,01dh,039h	; a712
	defb 060h,023h,039h	; a715
	defb 060h,029h,037h	; a718
	defb 060h,030h,035h	; a71b
	defb 068h,036h,03ch	; a71e
	defb 080h,016h,001h	; a721
	defb 088h,012h,002h	; a724
	defb 090h,009h,003h	; a727
	defb 0a0h,008h,004h	; a72a
	defb 0a8h,008h,005h	; a72d
	defb 0b8h,008h,006h	; a730
	defb 0d0h,008h,007h	; a733
	defb 0e0h,008h,008h	; a736
	defb 0e8h,009h,009h	; a739
	defb 0f0h,009h,00ah	; a73c
	defb 0f8h,009h,000h	; a73f
	defb 00dh,000h,01bh	; a742
	defb 011h,008h,01eh	; a745
	defb 010h,018h,01eh	; a748
	defb 00eh,028h,01fh	; a74b
	defb 00fh,028h,026h	; a74e
	defb 00eh,030h,01fh	; a751
	defb 00eh,038h,01fh	; a754
	defb 00eh,040h,01fh	; a757
	defb 00fh,040h,026h	; a75a
	defb 00eh,048h,01fh	; a75d
	defb 00eh,050h,01fh	; a760
	defb 00eh,058h,01fh	; a763
	defb 00eh,060h,01fh	; a766
	defb 00eh,068h,01fh	; a769
	defb 00eh,070h,01fh	; a76c
	defb 00eh,078h,01fh	; a76f
	defb 021h,078h,026h	; a772
	defb 021h,078h,02eh	; a775
	defb 021h,078h,035h	; a778
	defb 021h,078h,03ch	; a77b
	defb 01fh,078h,043h	; a77e
	defb 00eh,080h,01fh	; a781
	defb 00eh,088h,01fh	; a784
	defb 00eh,090h,01fh	; a787
	defb 00eh,098h,01fh	; a78a
	defb 00eh,0a0h,01fh	; a78d
	defb 00eh,0a8h,01fh	; a790
	defb 00eh,0b0h,01fh	; a793
	defb 00eh,0b8h,01fh	; a796
	defb 00eh,0c0h,01fh	; a799
	defb 00eh,0c8h,01fh	; a79c
	defb 039h,0c8h,026h	; a79f
	defb 039h,0c8h,02ch	; a7a2
	defb 037h,0c8h,033h	; a7a5
	defb 035h,0d0h,03bh	; a7a8
	defb 001h,0d0h,014h	; a7ab
	defb 002h,0d8h,00bh	; a7ae
	defb 003h,0e8h,008h	; a7b1
	defb 004h,0f0h,008h	; a7b4
	defb 000h,005h,000h	; a7b7
	defb 008h,00bh,018h	; a7ba
	defb 008h,006h,030h	; a7bd
	defb 008h,007h,040h	; a7c0
	defb 008h,008h,048h	; a7c3
	defb 008h,023h,048h	; a7c6
	defb 038h,023h,048h	; a7c9
	defb 03fh,023h,048h	; a7cc
	defb 045h,023h,048h	; a7cf
	defb 04bh,022h,048h	; a7d2
	defb 059h,023h,048h	; a7d5
	defb 051h,023h,048h	; a7d8
	defb 057h,022h,048h	; a7db
	defb 05dh,009h,050h	; a7de
	defb 008h,00ah,058h	; a7e1
	defb 009h,03bh,060h	; a7e4
	defb 019h,010h,070h	; a7e7
	defb 01eh,00dh,080h	; a7ea
	defb 021h,023h,080h	; a7ed
	defb 034h,023h,080h	; a7f0
	defb 03bh,022h,080h	; a7f3
	defb 043h,023h,080h	; a7f6
	defb 02ch,01dh,080h	; a7f9
	defb 01eh,01dh,090h	; a7fc
	defb 01eh,01dh,0a0h	; a7ff
	defb 01eh,00fh,0a8h	; a802
	defb 02dh,01dh,0b0h	; a805
	defb 01eh,00fh,0c0h	; a808
	defb 02ch,01dh,0c0h	; a80b
	defb 01eh,01dh,0d0h	; a80e
	defb 01eh,00fh,0d0h	; a811
	defb 02ch,01dh,0e0h	; a814
	defb 01eh,00fh,0e8h	; a817
	defb 02ch,01dh,0f0h	; a81a
	defb 01eh,000h,01dh	; a81d
	defb 000h,01eh,011h	; a820
	defb 010h,01dh,011h	; a823
	defb 020h,01dh,002h	; a826
	defb 028h,015h,001h	; a829
	defb 028h,018h,021h	; a82c
	defb 036h,043h,01fh	; a82f
	defb 036h,048h,021h	; a832
	defb 036h,03ah,021h	; a835
	defb 036h,03dh,002h	; a838
	defb 038h,00ch,003h	; a83b
	defb 048h,008h,006h	; a83e
	defb 050h,008h,00bh	; a841
	defb 060h,008h,006h	; a844
	defb 078h,008h,007h	; a847
	defb 088h,008h,008h	; a84a
	defb 090h,009h,009h	; a84d
	defb 098h,008h,00ah	; a850
	defb 0a0h,009h,010h	; a853
	defb 0a6h,019h,00dh	; a856
	defb 0b6h,019h,00eh	; a859
	defb 0beh,01eh,00eh	; a85c
	defb 0c0h,01eh,00fh	; a85f
	defb 0c0h,025h,00eh	; a862
	defb 0c8h,01eh,00eh	; a865
	defb 0d0h,01eh,00fh	; a868
	defb 0d0h,025h,00eh	; a86b
	defb 0d8h,01eh,00eh	; a86e
	defb 0d8h,01eh,00eh	; a871
	defb 0e0h,01eh,027h	; a874
	defb 0e8h,01eh,000h	; a877
	defb 027h,000h,01eh	; a87a
	defb 027h,010h,01eh	; a87d
	defb 027h,028h,01eh	; a880
	defb 026h,040h,01eh	; a883
	defb 039h,050h,019h	; a886
	defb 039h,050h,020h	; a889
	defb 039h,050h,025h	; a88c
	defb 039h,050h,029h	; a88f
	defb 039h,050h,02fh	; a892
	defb 039h,050h,034h	; a895
	defb 037h,050h,03bh	; a898
	defb 035h,058h,043h	; a89b
	defb 001h,068h,013h	; a89e
	defb 002h,071h,00ah	; a8a1
	defb 004h,079h,008h	; a8a4
	defb 003h,079h,008h	; a8a7
	defb 006h,081h,008h	; a8aa
	defb 004h,091h,008h	; a8ad
	defb 005h,0a1h,008h	; a8b0
	defb 006h,0b9h,008h	; a8b3
	defb 005h,0c1h,008h	; a8b6
	defb 006h,0d9h,008h	; a8b9
	defb 007h,0e9h,008h	; a8bc
	defb 008h,0f1h,009h	; a8bf
	defb 009h,0f9h,009h	; a8c2
	defb 000h,00ah,001h	; a8c5
	defb 009h,010h,009h	; a8c8
	defb 01ah,00dh,019h	; a8cb
	defb 019h,01dh,021h	; a8ce
	defb 01dh,038h,028h	; a8d1
	defb 02dh,038h,028h	; a8d4
	defb 035h,036h,028h	; a8d7
	defb 03ch,034h,030h	; a8da
	defb 041h,01dh,031h	; a8dd
	defb 01dh,01dh,041h	; a8e0
	defb 01dh,025h,051h	; a8e3
	defb 01eh,027h,071h	; a8e6
	defb 01eh,027h,089h	; a8e9
	defb 01eh,027h,0a1h	; a8ec
	defb 01eh,027h,0b9h	; a8ef
	defb 01eh,027h,0d1h	; a8f2
	defb 01eh,026h,0e8h	; a8f5
	defb 01eh,026h,0f0h	; a8f8
	defb 01eh	; a8fb

; ----------------------------------------------------------------------
; DATOS hueco_bloques: Ceros
;   0xa8fc..0xa906  (10 bytes)
DATA_hueco_bloques:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8fc  ..........

; ======================================================================
; CODIGO 0xa906..0xa909  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL ARRANQUE Y LAS VARIABLES =====
; ----------------------------------------------------------------------
arranque:
	jp empieza		;a906

; ----------------------------------------------------------------------
; DATOS impulso: Lo que cambia la velocidad del coche
;   0xa909..0xa90a  (1 bytes)
DATA_impulso:
	defb 000h	; a909

; ----------------------------------------------------------------------
; DATOS var_1: No se ha visto que nadie lo use
;   0xa90a..0xa90c  (2 bytes)
DATA_var_1:
	defb 000h,000h	; a90a

; ----------------------------------------------------------------------
; DATOS cursor: La fila (0 a 10) y la columna donde se escribe
;   0xa90c..0xa90e  (2 bytes)
DATA_cursor:
	defb 000h,000h	; a90c

; ----------------------------------------------------------------------
; DATOS prueba_impresion: "PRUEBA DE IMPRESION", un texto que no escribe nadie
;   0xa90e..0xa922  (20 bytes)
DATA_prueba_impresion:
	defb 050h,052h,055h,045h,042h,041h,020h,044h,045h,020h,049h,04dh,050h,052h,045h,053h	; a90e  PRUEBA DE IMPRES
	defb 049h,04fh,04eh,000h	; a91e

; ----------------------------------------------------------------------
; DATOS var_int: Los cuadros y si la interrupcion atiende avisos y luces
;   0xa922..0xa924  (2 bytes)
DATA_var_int:
	defb 000h,000h	; a922

; ----------------------------------------------------------------------
; DATOS var_partida: Las variables de la partida
;   0xa924..0xa949  (37 bytes)
DATA_var_partida:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a924  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a934  ................
	defb 000h,001h,008h,000h,000h	; a944

; ----------------------------------------------------------------------
; DATOS cajas: Las dos cajas del choque que se esta mirando: abajo, izquierda,
;   arriba y derecha
;   0xa949..0xa955  (12 bytes)
DATA_cajas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a949  ............

; ----------------------------------------------------------------------
; DATOS tiro_dado: La figura del ultimo tiro que ha dado
;   0xa955..0xa956  (1 bytes)
DATA_tiro_dado:
	defb 000h	; a955

; ----------------------------------------------------------------------
; DATOS ficha_coche: Las seis fichas del jugador, de 7 bytes: coche, rueda de
;   detras, rueda de delante, carroceria, torreta y su asiento
;   0xa956..0xa980  (42 bytes)
DATA_ficha_coche:
	defb 000h,05ah,000h,000h,000h,000h,000h	; a956
	defb 000h,000h,000h,000h,000h,000h,000h	; a95d
	defb 000h,000h,000h,000h,000h,000h,000h	; a964
	defb 000h,000h,000h,000h,000h,000h,000h	; a96b
	defb 000h,000h,000h,000h,000h,000h,000h	; a972
	defb 000h,000h,000h,000h,000h,000h,000h	; a979

; ----------------------------------------------------------------------
; DATOS direcciones: Las ocho direcciones en que apunta la torreta
;   0xa980..0xa988  (8 bytes)
DATA_direcciones:
	defb 001h,002h,003h,004h,005h,006h,007h,008h	; a980  ........

; ----------------------------------------------------------------------
; DATOS cosas: Las fichas de lo que hay en pantalla: 20 de 14 bytes
;   0xa988..0xaaa0  (280 bytes)
DATA_cosas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a988  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a996  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9a4  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9b2  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9c0  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ce  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9dc  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ea  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9f8  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa06  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa14  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa22  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa30  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa3e  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa4c  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa5a  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa68  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa76  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa84  ..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa92  ..............

; ----------------------------------------------------------------------
; DATOS destruidos: Lo destruido de cada tipo, para el repaso del final de la
;   fase
;   0xaaa0..0xaac8  (40 bytes)
DATA_destruidos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaa0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aab0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aac0  ........

; ----------------------------------------------------------------------
; DATOS tipo_figura: De que tipo es cada figura; 0, no se cuenta
;   0xaac8..0xab27  (95 bytes)
DATA_tipo_figura:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aac8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,009h	; aad8  ................
	defb 009h,009h,009h,002h,003h,004h,00ah,005h,005h,000h,000h,000h,000h,000h,001h,000h	; aae8  ................
	defb 000h,000h,000h,000h,000h,000h,006h,006h,006h,006h,006h,006h,000h,000h,000h,000h	; aaf8  ................
	defb 000h,000h,007h,00bh,000h,000h,000h,00ch,00ch,00ch,00ch,00ch,00ch,008h,006h,005h	; ab08  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab18  ...............

; ----------------------------------------------------------------------
; DATOS hojas: Las once hojas del repaso: figura (o la direccion de una
;   lista), x, altura, texto y puntos, de diez en diez
;   0xab27..0xab74  (77 bytes)
DATA_hojas:
	defb 02eh,014h,000h,01eh,01ch,0f4h,001h	; ab27
	defb 023h,014h,000h,01eh,015h,064h,000h	; ab2e
	defb 025h,014h,000h,01eh,016h,0c8h,000h	; ab35
	defb 04eh,014h,000h,01eh,017h,0fah,000h	; ab3c
	defb 04fh,014h,000h,01eh,018h,0f4h,001h	; ab43
	defb 042h,014h,000h,01eh,019h,058h,002h	; ab4a
	defb 000h,07bh,0abh,000h,01ah,090h,001h	; ab51
	defb 04dh,014h,000h,01eh,01bh,0e8h,003h	; ab58
	defb 000h,088h,0abh,000h,01dh,010h,027h	; ab5f
	defb 000h,09dh,0abh,000h,01eh,058h,01bh	; ab66
	defb 043h,014h,000h,01eh,014h,010h,027h	; ab6d

; ----------------------------------------------------------------------
; DATOS lista_flip: La figura de FLIP-FLIP, en tres piezas: figura, x y altura
;   0xab74..0xab89  (21 bytes)
DATA_lista_flip:
	defb 000h,0b2h,0abh,000h	; ab74
	defb 01fh,064h,000h,039h	; ab78
	defb 021h,000h,024h,03bh	; ab7c
	defb 024h,000h,02ch,036h	; ab80
	defb 01eh,000h,032h,000h	; ab84
	defb 029h	; ab88

; ----------------------------------------------------------------------
; DATOS lista_tr54: La del tanque TR54: el fuego, el tanque y las tres ruedas
;   0xab89..0xab9e  (21 bytes)
DATA_lista_tr54:
	defb 008h,000h,00ch,01eh	; ab89
	defb 036h,000h,01ch,00ch	; ab8d
	defb 01ch,000h,000h,00ch	; ab91
	defb 035h,000h,000h,00ch	; ab95
	defb 04eh,000h,000h,000h	; ab99
	defb 026h	; ab9d

; ----------------------------------------------------------------------
; DATOS lista_tanque: La del tanque lanzacohetes
;   0xab9e..0xabb3  (21 bytes)
DATA_lista_tanque:
	defb 008h,000h,018h,029h	; ab9e
	defb 008h,000h,00ch,00ch	; aba2
	defb 01ch,000h,000h,00ch	; aba6
	defb 035h,000h,000h,00ch	; abaa
	defb 04eh,000h,000h,000h	; abae
	defb 000h	; abb2

; ----------------------------------------------------------------------
; DATOS tiros: Los tiros: 8 de 7 bytes
;   0xabb3..0xabeb  (56 bytes)
DATA_tiros:
	defb 000h,000h,000h,000h,000h,000h,000h	; abb3
	defb 000h,000h,000h,000h,000h,000h,000h	; abba
	defb 000h,000h,000h,000h,000h,000h,000h	; abc1
	defb 000h,000h,000h,000h,000h,000h,000h	; abc8
	defb 000h,000h,000h,000h,000h,000h,000h	; abcf
	defb 000h,000h,000h,000h,000h,000h,000h	; abd6
	defb 000h,000h,000h,000h,000h,000h,000h	; abdd
	defb 000h,000h,000h,000h,000h,000h,000h	; abe4

; ======================================================================
; CODIGO 0xabeb..0xac52  (103 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS LETRAS =====
; ----------------------------------------------------------------------
empieza:
	jp programa		;abeb   ; prepara la interrupcion y va al menu
escribe:		; Escribe los textos de HL hasta un 0. 0x16: detras van la fila y la columna
	ld a,(hl)			;abee   ; la letra
	inc hl			;abef
	and a			;abf0   ; un 0 cierra el texto
	ret z			;abf1
	cp 016h		;abf2   ; el codigo de cambio de sitio
	jr z,escribe_sitio		;abf4
	call pon_letra		;abf6   ; al lienzo
	call avanza_cursor		;abf9   ; pasa a la columna siguiente, y a la otra fila si se acaba
	jr escribe		;abfc
escribe_sitio:
	ld c,(hl)			;abfe   ; la fila
	inc hl			;abff
	ld b,(hl)			;ac00   ; la columna
	inc hl			;ac01
	ld (0a90ch),bc		;ac02   ; guarda la fila donde se escribe (0 a 10); en 0xA90D, la columna
	jr escribe		;ac06
avanza_cursor:		; Pasa a la columna siguiente, y a la otra fila si se acaba
	ld de,(0a90ch)		;ac08   ; la fila donde se escribe (0 a 10); en 0xA90D, la columna
	ld a,d			;ac0c   ; la columna siguiente
	inc a			;ac0d
	ld d,a			;ac0e
	cp 020h		;ac0f   ; 32 columnas
	jr c,avanza_cursor_1		;ac11
	ld d,000h		;ac13   ; vuelve a la primera
	ld a,e			;ac15   ; y baja una fila
	inc a			;ac16
	cp 00bh		;ac17   ; en la 10 se queda
	jr nc,avanza_cursor_1		;ac19
	ld e,a			;ac1b
avanza_cursor_1:
	ld (0a90ch),de		;ac1c   ; guarda la fila donde se escribe (0 a 10); en 0xA90D, la columna
	ret			;ac20
barra_energia:		; Pinta la barra de energia en la pantalla del salpicadero
	ld a,(0c6bbh)		;ac21   ; 1: hay un aviso pasando
	or a			;ac24   ; si hay un aviso pasando, no: van en el mismo sitio
	jr nz,barra_casilla_5		;ac25
	ld a,(0a939h)		;ac27   ; la energia: 0 a 255
	ld hl,01494h		;ac2a   ; fila 20, columna 18, linea 4
	srl a		;ac2d   ; de 0 a 63
	srl a		;ac2f
	ld b,008h		;ac31   ; ocho casillas
barra_casilla:
	and a			;ac33
	jr z,barra_casilla_3		;ac34   ; vacia
	sub 008h		;ac36   ; quedan ocho o mas?
	jr c,barra_casilla_1		;ac38
	ld c,0ffh		;ac3a   ; llena
	jr barra_casilla_4		;ac3c
barra_casilla_1:
	add a,008h		;ac3e   ; los que quedan
	ld c,000h		;ac40
barra_casilla_2:
	scf			;ac42   ; un punto mas, desde la izquierda
	rr c		;ac43
	dec a			;ac45
	jr nz,barra_casilla_2		;ac46
	jr barra_casilla_4		;ac48
barra_casilla_3:
	ld c,000h		;ac4a   ; ninguno
barra_casilla_4:
	call pinta_casilla		;ac4c   ; llena una casilla de la VRAM con el byte C
	djnz barra_casilla		;ac4f
barra_casilla_5:
	ret			;ac51

; ----------------------------------------------------------------------
; DATOS letra_barra: Los ocho bytes de una casilla de la barra
;   0xac52..0xac5a  (8 bytes)
DATA_letra_barra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac52  ........

; ======================================================================
; CODIGO 0xac5a..0xac84  (42 bytes)
; ======================================================================


pinta_casilla:		; Llena una casilla de la VRAM con el byte C
	push af			;ac5a
	push bc			;ac5b
	push hl			;ac5c
	ld hl,0ac52h		;ac5d   ; ocho lineas iguales
	push hl			;ac60
	ld a,c			;ac61   ; el byte
	ld b,008h		;ac62
pinta_casilla_1:
	ld (hl),a			;ac64
	inc hl			;ac65
	djnz pinta_casilla_1		;ac66
	pop de			;ac68   ; DE, la letra
	pop hl			;ac69   ; HL, la casilla
	call a_casilla		;ac6a   ; y pasa a la siguiente
	pop bc			;ac6d
	pop af			;ac6e
	ret			;ac6f
escribe_y_ensena:		; Escribe los textos de HL y ensena el lienzo
	call escribe		;ac70   ; escribe los textos de HL hasta un 0
	call ensena_lienzo		;ac73   ; al televisor
	ret			;ac76
pantalla_negra:		; La ventana en negro y el lienzo vacio
	call nada_2		;ac77   ; un ret
	call ventana_blanca_brillo		;ac7a   ; los colores de la ventana
	call borra_lienzo		;ac7d   ; deja el lienzo en blanco
	call ensena_lienzo		;ac80   ; lleva el lienzo a la ventana
	ret			;ac83

; ----------------------------------------------------------------------
; DATOS t_ready: Texto: GET  READY. Lo que se ensena al empezar es otro, el
;   aviso 0x0C
;   0xac84..0xac92  (14 bytes)
DATA_t_ready:
	defb 016h,005h,00bh,047h,045h,054h,020h,020h,052h,045h,041h,044h,059h,000h	; ac84  ...GET  READY.

; ----------------------------------------------------------------------
; DATOS t_zona: Texto: ZONA
;   0xac92..0xac9c  (10 bytes)
DATA_t_zona:
	defb 016h,006h,00ch,05ah,04fh,04eh,041h,020h,020h,000h	; ac92  ...ZONA  .

; ----------------------------------------------------------------------
; DATOS t_fase: Texto: FASE
;   0xac9c..0xaca6  (10 bytes)
DATA_t_fase:
	defb 016h,003h,00ch,046h,041h,053h,045h,020h,020h,000h	; ac9c  ...FASE  .

; ----------------------------------------------------------------------
; DATOS t_completa: Texto: COMPLETA
;   0xaca6..0xacb2  (12 bytes)
DATA_t_completa:
	defb 016h,006h,00ch,043h,04fh,04dh,050h,04ch,045h,054h,041h,000h	; aca6  ...COMPLETA.

; ----------------------------------------------------------------------
; DATOS t_vidas: Texto: VIDAS
;   0xacb2..0xacbc  (10 bytes)
DATA_t_vidas:
	defb 016h,009h,00ch,056h,049h,044h,041h,053h,020h,000h	; acb2  ...VIDAS .

; ----------------------------------------------------------------------
; DATOS cifra: La cifra que se escribe detras
;   0xacbc..0xacbe  (2 bytes)
DATA_cifra:
	defb 030h,000h	; acbc

; ----------------------------------------------------------------------
; DATOS t_bonus: Texto: BONUS. No lo escribe nadie
;   0xacbe..0xacca  (12 bytes)
DATA_t_bonus:
	defb 016h,007h,009h,042h,04fh,04eh,055h,053h,03ah,020h,020h,000h	; acbe  ...BONUS:  .

; ----------------------------------------------------------------------
; DATOS t_game_over: Texto: GAME OVER y la firma, (C) DINAMIC - IRON BYTE 1990
;   0xacca..0xacf7  (45 bytes)
DATA_t_game_over:
	defb 016h,005h,00bh,047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h,016h,009h,002h	; acca  ...GAME  OVER...
	defb 028h,043h,029h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,02dh,020h,049h,052h	; acda  (C) DINAMIC - IR
	defb 04fh,04eh,020h,042h,059h,054h,045h,020h,031h,039h,039h,030h,000h	; acea  ON BYTE 1990.

; ----------------------------------------------------------------------
; DATOS t_parcial: Texto: PARCIAL
;   0xacf7..0xad04  (13 bytes)
DATA_t_parcial:
	defb 016h,000h,001h,050h,041h,052h,043h,049h,041h,04ch,03ah,020h,000h	; acf7  ...PARCIAL: .

; ----------------------------------------------------------------------
; DATOS t_total: Texto: TOTAL
;   0xad04..0xad11  (13 bytes)
DATA_t_total:
	defb 016h,001h,001h,054h,04fh,054h,041h,04ch,03ah,020h,020h,020h,000h	; ad04  ...TOTAL:   .

; ----------------------------------------------------------------------
; DATOS t_vida_extra: Aviso: VIDA EXTRA, dos segundos y limpiar
;   0xad11..0xad1f  (14 bytes)
DATA_t_vida_extra:
	defb 056h,049h,044h,041h,020h,045h,058h,054h,052h,041h,003h,002h,00ch,000h	; ad11  VIDA EXTRA....

; ----------------------------------------------------------------------
; DATOS cifras: Las cinco cifras de un numero y el 0 que lleva siempre detras
;   0xad1f..0xad26  (7 bytes)
DATA_cifras:
	defb 030h,030h,030h,030h,030h,030h,000h	; ad1f

; ======================================================================
; CODIGO 0xad26..0xad66  (64 bytes)
; ======================================================================


escribe_numero:		; Escribe HL en cinco cifras y un 0 detras
	call a_cifras		;ad26   ; pasa HL a cinco cifras en 0xAD1F
	ld hl,0ad1fh		;ad29   ; las cinco cifras de un numero
	call escribe		;ad2c   ; con el 0 de detras
	ret			;ad2f
a_cifras:		; Pasa HL a cinco cifras en 0xAD1F
	push bc			;ad30
	push de			;ad31
	ld bc,0ad1fh		;ad32   ; las cinco cifras de un numero
	ld de,02710h		;ad35   ; 10.000
	call una_cifra		;ad38   ; las veces que cabe DE en HL
	ld de,003e8h		;ad3b   ; 1.000
	call una_cifra		;ad3e   ; las veces que cabe DE en HL
	ld de,00064h		;ad41   ; 100
	call una_cifra		;ad44   ; las veces que cabe DE en HL
	ld de,0000ah		;ad47   ; 10
	call una_cifra		;ad4a   ; las veces que cabe DE en HL
	ld a,l			;ad4d   ; las unidades
	add a,030h		;ad4e   ; a letra
	ld (bc),a			;ad50
	inc bc			;ad51
	ld a,030h		;ad52   ; y otro cero: los puntos se guardan entre diez
	ld (bc),a			;ad54
	pop de			;ad55
	pop bc			;ad56
	ret			;ad57
una_cifra:		; Las veces que cabe DE en HL
	xor a			;ad58   ; la cifra
una_cifra_1:
	sbc hl,de		;ad59   ; una resta mas
	jr c,una_cifra_2		;ad5b   ; ya no cabe
	inc a			;ad5d
	jr una_cifra_1		;ad5e
una_cifra_2:
	add hl,de			;ad60   ; devuelve lo que sobra
	add a,030h		;ad61   ; a letra
	ld (bc),a			;ad63
	inc bc			;ad64
	ret			;ad65

; ----------------------------------------------------------------------
; DATOS letras_aviso: Las letras de los avisos: el espacio y la A a la Z, de
;   14 lineas. No hay cifras ni signos: salen en blanco
;   0xad66..0xaede  (376 bytes)
DATA_letras_aviso:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad66  ..............
	defb 000h,01ch,022h,022h,022h,022h,01ch,022h,022h,022h,022h,022h,022h,000h	; ad74  ..""""."""""".
	defb 000h,03ch,022h,022h,022h,022h,03ch,022h,022h,022h,022h,022h,03ch,000h	; ad82  .<""""<"""""<.
	defb 000h,01ch,022h,022h,022h,020h,000h,020h,020h,022h,022h,022h,01ch,000h	; ad90  ..""" .  """..
	defb 000h,03ch,022h,022h,022h,022h,000h,022h,022h,022h,022h,022h,03ch,000h	; ad9e  .<""""."""""<.
	defb 000h,01eh,020h,020h,020h,020h,01ch,020h,020h,020h,020h,020h,01eh,000h	; adac  ..    .     ..
	defb 000h,01eh,020h,020h,020h,020h,01ch,020h,020h,020h,020h,020h,020h,000h	; adba  ..    .      .
	defb 000h,01eh,020h,020h,020h,020h,000h,022h,022h,022h,022h,022h,01ch,000h	; adc8  ..    ."""""..
	defb 000h,022h,022h,022h,022h,022h,01ch,022h,022h,022h,022h,022h,022h,000h	; add6  ."""""."""""".
	defb 000h,008h,008h,008h,008h,008h,000h,008h,008h,008h,008h,008h,008h,000h	; ade4  ..............
	defb 000h,002h,002h,002h,002h,002h,000h,002h,002h,022h,022h,022h,01ch,000h	; adf2  ........."""..
	defb 000h,044h,044h,048h,048h,040h,000h,048h,048h,044h,044h,042h,042h,000h	; ae00  .DDHH@.HHDDBB.
	defb 000h,020h,020h,020h,020h,020h,000h,020h,020h,020h,020h,020h,01eh,000h	; ae0e  .     .     ..
	defb 000h,042h,042h,06ah,052h,052h,000h,042h,042h,042h,042h,042h,042h,000h	; ae1c  .BBjRR.BBBBBB.
	defb 000h,022h,022h,022h,032h,032h,008h,02ah,022h,022h,022h,022h,022h,000h	; ae2a  ."""22.*""""".
	defb 000h,01ch,022h,022h,022h,022h,000h,022h,022h,022h,022h,022h,01ch,000h	; ae38  ..""""."""""..
	defb 000h,03ch,022h,022h,022h,022h,01ch,020h,020h,020h,020h,020h,020h,000h	; ae46  .<"""".      .
	defb 000h,01ch,022h,022h,022h,022h,000h,022h,022h,022h,02ah,024h,012h,000h	; ae54  ..""""."""*$..
	defb 000h,078h,044h,044h,044h,044h,038h,048h,048h,044h,044h,042h,042h,000h	; ae62  .xDDDD8HHDDBB.
	defb 000h,01eh,020h,020h,020h,020h,01ch,002h,002h,002h,002h,002h,03ch,000h	; ae70  ..    ......<.
	defb 000h,036h,008h,008h,008h,008h,000h,008h,008h,008h,008h,008h,008h,000h	; ae7e  .6............
	defb 000h,022h,022h,022h,022h,022h,000h,022h,022h,022h,022h,022h,01ch,000h	; ae8c  ."""""."""""..
	defb 000h,022h,022h,022h,022h,022h,000h,022h,022h,014h,014h,008h,008h,000h	; ae9a  ."""""."".....
	defb 000h,042h,042h,042h,042h,042h,000h,042h,052h,06ah,042h,046h,002h,000h	; aea8  .BBBBB.BRjBF..
	defb 000h,022h,022h,022h,014h,014h,000h,008h,014h,014h,022h,022h,022h,000h	; aeb6  ."""......""".
	defb 000h,022h,022h,022h,022h,014h,014h,008h,008h,008h,008h,008h,008h,000h	; aec4  ."""".........
	defb 000h,07eh,006h,004h,004h,008h,000h,010h,010h,020h,020h,020h	; aed2  .~.......   

; ----------------------------------------------------------------------
; DATOS letras: Las letras de la ventana, de 8 lineas, desde el espacio. En
;   0xADE0 empezaria el caracter 0
;   0xaede..0xb0b8  (474 bytes)
DATA_letras:
	defb 03eh,000h	; aede
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aee0  ........
	defb 000h,008h,008h,008h,008h,000h,008h,000h	; aee8  ........
	defb 000h,012h,012h,024h,000h,000h,000h,000h	; aef0  ...$....
	defb 000h,000h,014h,03eh,014h,03eh,014h,000h	; aef8  ...>.>..
	defb 000h,01eh,028h,01ch,00ah,03ch,008h,000h	; af00  ..(..<..
	defb 000h,012h,034h,008h,012h,026h,000h,000h	; af08  ..4..&..
	defb 000h,018h,034h,018h,03ah,034h,01ah,000h	; af10  ..4.:4..
	defb 000h,004h,004h,008h,000h,000h,000h,000h	; af18  ........
	defb 000h,008h,010h,010h,010h,010h,008h,000h	; af20  ........
	defb 000h,008h,004h,004h,004h,004h,008h,000h	; af28  ........
	defb 000h,024h,018h,03ch,018h,024h,000h,000h	; af30  .$.<.$..
	defb 000h,008h,008h,03eh,008h,008h,000h,000h	; af38  ...>....
	defb 000h,000h,000h,000h,004h,004h,008h,000h	; af40  ........
	defb 000h,000h,000h,01ch,000h,000h,000h,000h	; af48  ........
	defb 000h,000h,000h,000h,008h,018h,000h,000h	; af50  ........
	defb 000h,002h,004h,008h,010h,020h,000h,000h	; af58  ..... ..
	defb 01ch,022h,022h,042h,042h,044h,038h,000h	; af60  .""BBD8.
	defb 018h,008h,008h,008h,010h,010h,010h,000h	; af68  ........
	defb 03ch,002h,002h,00ch,030h,040h,07eh,000h	; af70  <...0@~.
	defb 03eh,002h,004h,00ch,002h,0c2h,03ch,000h	; af78  >.....<.
	defb 022h,022h,042h,042h,07ch,004h,004h,000h	; af80  ""BB|...
	defb 03eh,020h,040h,07ch,002h,042h,03ch,000h	; af88  > @|.B<.
	defb 01ch,022h,020h,07ch,042h,042h,03ch,000h	; af90  ." |BB<.
	defb 03eh,002h,002h,004h,008h,010h,010h,000h	; af98  >.......
	defb 01ch,022h,022h,03ch,042h,042h,03ch,000h	; afa0  .""<BB<.
	defb 01ch,022h,022h,01ch,004h,044h,038h,000h	; afa8  .""..D8.
	defb 000h,008h,018h,000h,008h,018h,000h,000h	; afb0  ........
	defb 000h,008h,018h,000h,008h,008h,010h,000h	; afb8  ........
	defb 000h,004h,008h,010h,008h,004h,000h,000h	; afc0  ........
	defb 000h,000h,03ch,000h,03ch,000h,000h,000h	; afc8  ..<.<...
	defb 000h,000h,010h,008h,004h,008h,010h,000h	; afd0  ........
	defb 000h,038h,044h,008h,008h,000h,008h,000h	; afd8  .8D.....
	defb 000h,038h,044h,05ch,058h,040h,03ch,000h	; afe0  .8D\X@<.
	defb 03ch,042h,042h,04eh,042h,042h,042h,000h	; afe8  <BBNBBB.
	defb 07ch,002h,002h,07ch,002h,002h,07ch,000h	; aff0  |..|..|.
	defb 03eh,040h,040h,040h,040h,040h,03eh,000h	; aff8  >@@@@@>.
	defb 078h,004h,002h,002h,002h,002h,07ch,000h	; b000  x.....|.
	defb 078h,040h,040h,07ch,040h,040h,03eh,000h	; b008  x@@|@@>.
	defb 07ch,040h,040h,07eh,040h,040h,040h,000h	; b010  |@@~@@@.
	defb 03eh,040h,040h,044h,042h,042h,03eh,000h	; b018  >@@DBB>.
	defb 042h,042h,042h,07eh,042h,042h,042h,000h	; b020  BBB~BBB.
	defb 008h,008h,008h,000h,008h,008h,008h,000h	; b028  ........
	defb 03eh,002h,002h,002h,002h,042h,07ch,000h	; b030  >....B|.
	defb 046h,048h,050h,070h,048h,044h,042h,000h	; b038  FHPpHDB.
	defb 040h,040h,040h,040h,040h,044h,07eh,000h	; b040  @@@@@D~.
	defb 066h,05ah,04ah,04ah,042h,042h,042h,000h	; b048  fZJJBBB.
	defb 078h,044h,042h,042h,042h,042h,042h,000h	; b050  xDBBBBB.
	defb 03ch,042h,042h,066h,042h,042h,03ch,000h	; b058  <BBfBB<.
	defb 07ch,002h,002h,002h,07ch,040h,040h,000h	; b060  |...|@@.
	defb 03ch,042h,042h,042h,04ah,046h,03ch,000h	; b068  <BBBJF<.
	defb 07ch,002h,002h,002h,07ch,044h,042h,000h	; b070  |...|DB.
	defb 03eh,040h,040h,03ch,002h,002h,07ch,000h	; b078  >@@<..|.
	defb 03eh,008h,008h,008h,000h,008h,008h,000h	; b080  >.......
	defb 042h,042h,042h,042h,066h,042h,03ch,000h	; b088  BBBBfB<.
	defb 042h,042h,042h,042h,024h,024h,018h,000h	; b090  BBBB$$..
	defb 042h,042h,042h,042h,05ah,066h,024h,000h	; b098  BBBBZf$.
	defb 042h,042h,024h,018h,024h,042h,042h,000h	; b0a0  BB$.$BB.
	defb 042h,042h,042h,042h,024h,018h,03ch,000h	; b0a8  BBBB$.<.
	defb 07eh,004h,008h,010h,020h,040h,07eh,000h	; b0b0  ~... @~.

; ----------------------------------------------------------------------
; DATOS iconos_municion: Los dos dibujos de la municion: balas y bolas, de 3 x
;   8 casillas
;   0xb0b8..0xb0e8  (48 bytes)
DATA_iconos_municion:
	defb 000h,000h,000h	; b0b8
	defb 02fh,0ffh,0d8h	; b0bb
	defb 05fh,0ffh,0beh	; b0be
	defb 0bfh,0ffh,0bfh	; b0c1
	defb 0bfh,0ffh,0bbh	; b0c4
	defb 00ah,020h,00eh	; b0c7
	defb 05fh,0ffh,0d8h	; b0ca
	defb 000h,000h,000h	; b0cd
	defb 007h,081h,0e0h	; b0d0
	defb 00fh,043h,0d0h	; b0d3
	defb 01fh,0a7h,0e8h	; b0d6
	defb 01fh,0a7h,0e8h	; b0d9
	defb 016h,005h,080h	; b0dc
	defb 008h,042h,010h	; b0df
	defb 007h,001h,0c0h	; b0e2
	defb 000h,000h,000h	; b0e5

; ----------------------------------------------------------------------
; DATOS deposito: El deposito del salpicadero: la parte llena, el borde y la
;   vacia; se pinta desde mas arriba o mas abajo
;   0xb0e8..0xb136  (78 bytes)
DATA_deposito:
	defb 01fh,0feh	; b0e8
	defb 01fh,0feh	; b0ea
	defb 01fh,0feh	; b0ec
	defb 01fh,0feh	; b0ee
	defb 01fh,0feh	; b0f0
	defb 01fh,0feh	; b0f2
	defb 01fh,0feh	; b0f4
	defb 01fh,0feh	; b0f6
	defb 01fh,0feh	; b0f8
	defb 01fh,0feh	; b0fa
	defb 01fh,0feh	; b0fc
	defb 01fh,0feh	; b0fe
	defb 01fh,0feh	; b100
	defb 01fh,0feh	; b102
	defb 01fh,0feh	; b104
	defb 01fh,0feh	; b106
	defb 01fh,0feh	; b108
	defb 000h,000h	; b10a
	defb 06fh,0fbh	; b10c
	defb 06fh,0fbh	; b10e
	defb 000h,000h	; b110
	defb 015h,054h	; b112
	defb 00ah,0aah	; b114
	defb 015h,054h	; b116
	defb 00ah,0aah	; b118
	defb 015h,054h	; b11a
	defb 00ah,0aah	; b11c
	defb 015h,054h	; b11e
	defb 00ah,0aah	; b120
	defb 015h,054h	; b122
	defb 00ah,0aah	; b124
	defb 015h,054h	; b126
	defb 00ah,0aah	; b128
	defb 015h,054h	; b12a
	defb 00ah,0aah	; b12c
	defb 015h,054h	; b12e
	defb 00ah,0aah	; b130
	defb 015h,054h	; b132
	defb 00ah,0aah	; b134

; ======================================================================
; CODIGO 0xb136..0xb1fd  (199 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL REPASO DE LO DESTRUIDO =====
; Al acabar una fase salen once hojas, una por tipo de enemigo, con su dibujo, su texto y los puntos. Es el unico momento en que se puntua por
; destruir: durante el juego solo se cuentan.
; ----------------------------------------------------------------------
repaso:		; Ensena las once hojas y suma los puntos
	ld b,00bh		;b136   ; once hojas
	ld ix,0ab27h		;b138   ; las once hojas del repaso
	ld hl,0aaa1h		;b13c   ; los del tipo 0 no puntuan
repaso_hoja:
	push hl			;b13f
	push bc			;b140
	push ix		;b141
	ld a,(hl)			;b143   ; cuantos ha destruido
	or a			;b144
	ld b,a			;b145
	call hoja		;b146   ; una hoja
	pop ix		;b149
	pop bc			;b14b
	pop hl			;b14c
	ld de,00007h		;b14d   ; la hoja siguiente
	add ix,de		;b150
	inc hl			;b152   ; el tipo siguiente
	djnz repaso_hoja		;b153
	ret			;b155
hoja:		; Una hoja: el dibujo, el texto y los puntos de uno en uno
	push bc			;b156
	push ix		;b157
	call pantalla_negra		;b159   ; la ventana en negro y el lienzo vacio
	call ventana_clara		;b15c   ; negro sobre blanco
	pop ix		;b15f
	push ix		;b161
	ld a,(ix+000h)		;b163   ; la figura; 0, lleva una lista
	or a			;b166   ; 0: el dibujo son varias figuras
	jr nz,hoja_figura		;b167
	push ix		;b169
	ld l,(ix+001h)		;b16b   ; donde esta su lista
	ld h,(ix+002h)		;b16e   ; y byte alto
	push hl			;b171
	pop ix		;b172
	call hoja_lista		;b174   ; pinta las figuras de una lista
	pop ix		;b177
	jr hoja_texto		;b179
hoja_figura:
	call pinta_ficha_aqui		;b17b   ; pinta la figura de IX en su sitio
hoja_texto:
	ld a,(ix+004h)		;b17e   ; su texto
	call busca_aviso		;b181   ; HL = el aviso A
	call escribe		;b184   ; escribe los textos de HL hasta un 0
	pop ix		;b187
	pop bc			;b189
	ld e,(ix+005h)		;b18a   ; los puntos de cada uno
	ld d,(ix+006h)		;b18d   ; y byte alto
	ld hl,00000h		;b190   ; PARCIAL empieza en 0
	ld (0a934h),hl		;b193   ; guarda los puntos de lo que se esta repasando
	dec b			;b196   ; ha destruido alguno?
	inc b			;b197
	jr nz,hoja_suma		;b198   ; suma de uno en uno
	call escribe_parcial		;b19a   ; con 0, solo los dos rotulos
	call escribe_total		;b19d   ; escribe TOTAL y los puntos
	jr hoja_espera		;b1a0
hoja_suma:		; Suma de uno en uno
	push de			;b1a2
	push bc			;b1a3
	ld hl,(0a934h)		;b1a4   ; los puntos de lo que se esta repasando
	add hl,de			;b1a7   ; uno mas
	ld (0a934h),hl		;b1a8   ; guarda los puntos de lo que se esta repasando
	call suma_puntos		;b1ab   ; y al total
	call escribe_parcial		;b1ae   ; escribe PARCIAL y lo que se lleva sumado
	call escribe_total		;b1b1   ; escribe TOTAL y los puntos
	call ensena_lienzo		;b1b4   ; se ve subir
	pop bc			;b1b7
	pop de			;b1b8
	djnz hoja_suma		;b1b9
hoja_espera:
	call ensena_lienzo		;b1bb   ; lleva el lienzo a la ventana
	call espera_segundo		;b1be   ; espera 50 cuadros
	call espera_tecla		;b1c1   ; y una tecla
	ret			;b1c4
hoja_lista:		; Pinta las figuras de una lista
	ld a,(ix+000h)		;b1c5   ; la figura; 0, el final
	or a			;b1c8
	jr z,hoja_lista_1		;b1c9   ; un 0: el final
	call pinta_ficha_aqui		;b1cb   ; pinta la figura de IX en su sitio
	inc ix		;b1ce   ; la figura siguiente, a cuatro bytes
	inc ix		;b1d0
	inc ix		;b1d2
	inc ix		;b1d4
	jr hoja_lista		;b1d6
hoja_lista_1:
	ret			;b1d8
escribe_parcial:		; Escribe PARCIAL y lo que se lleva sumado
	ld hl,0acf7h		;b1d9
	call escribe		;b1dc   ; escribe los textos de HL hasta un 0
	ld hl,(0a934h)		;b1df   ; los puntos de lo que se esta repasando
	call escribe_numero		;b1e2   ; escribe HL en cinco cifras y un 0 detras
	ld a,002h		;b1e5   ; el sonido 2
	call suena		;b1e7   ; pide el efecto A
	ret			;b1ea
escribe_total:		; Escribe TOTAL y los puntos
	ld hl,0ad04h		;b1eb
	call escribe		;b1ee   ; escribe los textos de HL hasta un 0
	ld hl,(0a930h)		;b1f1   ; los puntos, de diez en diez
	call escribe_numero		;b1f4   ; escribe HL en cinco cifras y un 0 detras
	ld a,001h		;b1f7   ; el sonido 1
	call suena		;b1f9   ; pide el efecto A
	ret			;b1fc

; ----------------------------------------------------------------------
; DATOS tabla_efectos: Donde empieza cada efecto, del 0 al 29
;   0xb1fd..0xb239  (60 bytes)
DATA_tabla_efectos:
	defw 0b239h,0b24ah,0b267h,0b276h,0b297h,0b2a4h,0b2b1h,0b2c6h,0b30fh,0b33ah	; b1fd
	defw 0b349h,0b36ah,0b36fh,0b374h,0b389h,0b39eh,0b3abh,0b3d6h,0b3f7h,0b40ch	; b211
	defw 0b419h,0b42ah,0b433h,0b44ch,0b45dh,0b474h,0b487h,0b492h,0b4d3h,0b516h	; b225

; ----------------------------------------------------------------------
; DATOS efectos: Los 30 efectos: los pasos (bit 7: es un tono; sin el, ruido)
;   y dos bytes por paso
;   0xb239..0xb527  (750 bytes)
DATA_efectos:
	defb 088h,0f4h,0f1h,0f4h,0d1h,0f4h,0c1h,0f4h,0b1h,093h,0a0h,093h,090h,093h,080h,093h	; b239  ................
	defb 070h,00eh,080h,06fh,080h,06fh,080h,06fh,080h,06fh,080h,06dh,080h,06dh,080h,06bh	; b249  p..o.o.o.o.m.m.k
	defb 080h,06bh,080h,06ah,080h,06ah,080h,069h,080h,069h,080h,068h,080h,067h,087h,039h	; b259  .k.j.j.i.i.h.g.9
	defb 0d0h,039h,0b0h,039h,090h,039h,080h,039h,070h,039h,060h,039h,060h,090h,064h,0b0h	; b269  .9.9.9.9p9`9`.d.
	defb 0c8h,0c0h,050h,0d0h,0a0h,0f0h,064h,0e0h,0c8h,0d0h,050h,0c0h,0a0h,0b0h,064h,0a0h	; b279  ..P...d...P...d.
	defb 0c8h,0a0h,050h,090h,0a0h,090h,064h,080h,0c8h,080h,050h,070h,0a0h,070h,086h,0a4h	; b289  ..P...d...Pp.p..
	defb 0e1h,090h,0d1h,07ch,0c1h,068h,0b1h,054h,0a1h,040h,091h,006h,04ah,0d6h,04bh,0e7h	; b299  ...|.h.T.@..J.K.
	defb 04ch,0f8h,06dh,009h,06eh,01ah,06fh,02bh,08ah,050h,0f0h,028h,0e0h,064h,0d0h,032h	; b2a9  L.m.n.o+.P.(.d.2
	defb 0c0h,078h,0b0h,03ch,0a0h,064h,090h,032h,080h,050h,070h,028h,060h,0a4h,01dh,0f2h	; b2b9  .x.<.d.2.Pp(`...
	defb 01dh,0f2h,01eh,0c2h,01eh,0c2h,01eh,0c2h,01fh,0b2h,01fh,0b2h,01fh,0b2h,020h,0a2h	; b2c9  .............. .
	defb 020h,0a2h,020h,0a2h,020h,092h,021h,092h,021h,092h,021h,092h,00eh,0f1h,00eh,0c1h	; b2d9   . . .!.!.!.....
	defb 00eh,0c1h,00fh,0b1h,00fh,0b1h,00fh,0a1h,010h,0a1h,010h,091h,010h,091h,010h,091h	; b2e9  ................
	defb 011h,081h,011h,081h,011h,081h,011h,071h,011h,071h,012h,071h,012h,071h,012h,061h	; b2f9  .......q.q.q.q.a
	defb 012h,061h,012h,061h,012h,061h,015h,0ffh,0f6h,0ffh,0f6h,0ffh,0f7h,0ffh,0f7h,0ffh	; b309  .a.a.a..........
	defb 0f8h,0ffh,0f8h,0ffh,0f9h,0ffh,0f9h,0ffh,0fah,0ffh,0fah,0ffh,0fah,0ffh,0fbh,0ffh	; b319  ................
	defb 0fbh,0ffh,0fbh,0ffh,0ffh,0ffh,0fdh,0ffh,0fch,0ffh,0fbh,0ffh,0fah,0ffh,0f8h,0ffh	; b329  ................
	defb 0f6h,087h,016h,0f0h,016h,0e0h,017h,0d0h,017h,0c0h,017h,0a0h,018h,080h,018h,060h	; b339  ...............`
	defb 010h,0ffh,0ffh,0f5h,0fdh,0feh,0fdh,0f4h,0fdh,0fdh,0fch,0f3h,0fch,0fch,0fbh,0f2h	; b349  ................
	defb 0fbh,0fbh,0f9h,0f1h,0f9h,0fah,0f8h,0f0h,0f8h,0f9h,0f7h,0efh,0f7h,0f8h,0f6h,0eeh	; b359  ................
	defb 0f6h,002h,09fh,089h,09fh,076h,002h,0f8h,0f9h,0fbh,0f6h,08ah,06bh,0f3h,0beh,0f3h	; b369  .....v......k...
	defb 083h,0f4h,0e5h,0f4h,061h,0f5h,0bdh,0f5h,053h,0f6h,0dch,0e6h,018h,0d7h,0b0h,0c7h	; b379  ....a...S.......
	defb 08ah,020h,0f3h,090h,0f1h,0bch,0f2h,05eh,0f1h,026h,0f2h,013h,0f1h,090h,0f1h,0c8h	; b389  . .....^.&......
	defb 0f0h,0c8h,0f0h,064h,0f0h,006h,040h,02fh,040h,00fh,020h,0efh,020h,0cfh,020h,0afh	; b399  ...d..@/@. . . .
	defb 020h,08fh,015h,0e0h,0fdh,0e4h,0fch,0e7h,0fch,0eah,0fbh,0efh,0fbh,0f4h,0fbh,0fah	; b3a9   ...............
	defb 0fah,0ffh,0fah,0fah,0fah,0f4h,0f9h,0efh,0f9h,0efh,0f9h,0eah,0f8h,0eah,0f8h,0eah	; b3b9  ................
	defb 0f8h,0e7h,0f7h,0e7h,0f7h,0e7h,0f7h,0e4h,0f6h,0e4h,0f6h,0e4h,0f6h,010h,01fh,0afh	; b3c9  ................
	defb 01eh,0afh,01dh,0afh,01ch,0afh,01bh,0beh,01ah,0beh,019h,0beh,018h,0beh,017h,0cdh	; b3d9  ................
	defb 016h,0cdh,015h,0cdh,014h,0cdh,013h,0dch,012h,0dch,011h,0dch,010h,0dch,00ah,03fh	; b3e9  ...............?
	defb 046h,03ch,037h,038h,028h,034h,019h,030h,02ah,02ch,03bh,028h,04ch,024h,05dh,020h	; b3f9  F<78(4.0*,;(L$] 
	defb 04eh,020h,03fh,086h,090h,0f1h,0c8h,0e0h,00eh,0c1h,087h,0a0h,064h,080h,032h,060h	; b409  N ?.........d.2`
	defb 008h,0e6h,0fdh,008h,00ch,0e4h,0fbh,0e6h,0fah,002h,009h,0e4h,0f8h,0e0h,0f7h,002h	; b419  ................
	defb 006h,004h,057h,0cfh,04fh,0deh,069h,00ch,064h,039h,00ch,05fh,0cch,05eh,0ddh,05dh	; b429  ..W.O.i.d9._.^.]
	defb 0feh,07bh,01fh,079h,03dh,076h,06ch,079h,03bh,07bh,01ah,05dh,0f9h,05eh,0d8h,05fh	; b439  .{.y=vly;{.].^._
	defb 0b7h,05fh,056h,008h,029h,0efh,025h,0deh,02bh,0cdh,031h,0cch,02bh,0bbh,025h,0bah	; b449  ._V.).%.+.1.+.%.
	defb 038h,0a8h,02bh,0a6h,08bh,086h,0f9h,086h,0f9h,086h,0f9h,086h,0f9h,086h,0f9h,086h	; b459  8.+.............
	defb 0f9h,086h,0f9h,086h,0f9h,086h,0f9h,086h,0f9h,086h,0f9h,009h,01fh,0cfh,01eh,0cfh	; b469  ................
	defb 01dh,0cfh,01ch,0efh,03bh,03eh,05ah,00eh,059h,0feh,078h,09eh,097h,05dh,005h,09fh	; b479  ....;>Z.Y.x..]..
	defb 069h,0ffh,0f9h,0ffh,0f8h,0ffh,0f7h,0ffh,0f6h,0a0h,020h,0d0h,020h,0e0h,021h,0f0h	; b489  i......... . .!.
	defb 021h,0f0h,022h,0f0h,022h,0f0h,023h,0f0h,023h,0e0h,024h,0e0h,024h,0e0h,025h,0e0h	; b499  !.".".#.#.$.$.%.
	defb 025h,0d0h,026h,0d0h,026h,0d0h,027h,0d0h,027h,0c0h,028h,0c0h,028h,0c0h,029h,0c0h	; b4a9  %.&.&.'.'.(.(.).
	defb 029h,0b0h,02ah,0b0h,02ah,0b0h,02bh,0b0h,02bh,0a0h,02ch,0a0h,02ch,0a0h,02dh,090h	; b4b9  ).*.*.+.+.,.,.-.
	defb 02dh,090h,02eh,090h,02eh,080h,02fh,080h,02fh,080h,021h,0e1h,0ffh,0e1h,0ffh,0e4h	; b4c9  -....././.!.....
	defb 0ffh,0e7h,0ffh,0eah,0feh,0edh,0feh,0f0h,0feh,0edh,0feh,0eah,0fdh,0e7h,0fdh,0e4h	; b4d9  ................
	defb 0fdh,0e3h,0fch,0e1h,0fch,0e3h,0fbh,0e7h,0fbh,0eah,0fah,0edh,0fah,0f0h,0f9h,0edh	; b4e9  ................
	defb 0f9h,0eah,0f8h,0e7h,0f8h,0e4h,0f8h,0e1h,0f8h,0e4h,0f7h,0e7h,0f7h,0eah,0f7h,0edh	; b4f9  ................
	defb 0f7h,0f0h,0f6h,0edh,0f6h,0eah,0f6h,0e7h,0f6h,0e4h,0f5h,0e1h,0f5h,008h,0e0h,0feh	; b509  ................
	defb 0e0h,0feh,0e0h,0fch,0e0h,0f9h,0e0h,0f7h,0e0h,0f5h,0e0h,0f6h,0e0h,0f5h	; b519  ..............

; ======================================================================
; CODIGO 0xb527..0xb5f7  (208 bytes)
; ======================================================================


toca:		; Lo que toca cada interrupcion: prepara los registros del PSG y los escribe
	ld hl,0b657h		;b527   ; los registros del PSG preparados
	ld de,0b658h		;b52a
	ld bc,0000dh		;b52d
	ld (hl),000h		;b530   ; los catorce, a cero
	ldir		;b532   ; copia 13 bytes
	ld a,038h		;b534   ; los tonos abiertos y el ruido cerrado
	ld (0b65eh),a		;b536   ; guarda el mezclador del PSG
	call efectos_vivos		;b539   ; repasa los ocho sitios de efectos
	ld hl,0b664h		;b53c   ; el ultimo registro preparado
	ld b,00eh		;b53f   ; del 13 al 0
toca_registro:
	push bc			;b541
	ld a,b			;b542   ; el numero del registro
	dec a			;b543
	ld e,(hl)			;b544
	dec hl			;b545
	call psg_escribe		;b546   ; escribe E en el registro A del PSG
	pop bc			;b549
	djnz toca_registro		;b54a
	ret			;b54c
efectos_vivos:		; Repasa los ocho sitios de efectos
	ld ix,0b667h		;b54d   ; los efectos que estan sonando: 8 parejas de numero y paso
	ld b,008h		;b551   ; ocho sitios
efectos_vivos_1:
	push bc			;b553
	call efecto		;b554   ; un paso de un efecto
	inc ix		;b557   ; el sitio siguiente
	inc ix		;b559
	pop bc			;b55b
	djnz efectos_vivos_1		;b55c
	ret			;b55e
efecto:		; Un paso de un efecto
	ld a,(ix+000h)		;b55f   ; el numero del efecto; 0xFF, hueco libre
	inc a			;b562
	ret z			;b563   ; libre
	ld e,(ix+001h)		;b564   ; por que paso va
	ld hl,0b1fbh		;b567   ; dos bytes antes de la lista: el numero lleva uno de mas, del inc a
	call lee_palabra		;b56a   ; HL = la palabra A de la tabla HL
	ld a,(hl)			;b56d   ; los pasos que tiene; el bit 7, que es un tono
	ld d,000h		;b56e
	add hl,de			;b570   ; dos bytes por paso
	add hl,de			;b571
	inc hl			;b572
	ld d,a			;b573
	and 07fh		;b574   ; sin el bit 7
	inc e			;b576   ; el paso siguiente
	cp e			;b577   ; era el ultimo?
	jr nz,efecto_paso		;b578
	ld (ix+000h),0ffh		;b57a   ; libera el sitio
efecto_paso:
	ld (ix+001h),e		;b57e   ; se guarda el paso
	call lee_puntero		;b581   ; los dos bytes del paso
	rl d		;b584   ; el bit 7, al acarreo
	ex de,hl			;b586
	ld hl,0b661h		;b587   ; el volumen del canal C
	jr nc,efecto_ruido		;b58a   ; sin el, es un ruido
	ld a,d			;b58c   ; el volumen va en la mitad alta
	rrca			;b58d
	rrca			;b58e
	rrca			;b58f
	rrca			;b590
	and 00fh		;b591
	cp (hl)			;b593   ; ya hay otro mas fuerte en el canal C?
	ret c			;b594
	ld (hl),a			;b595   ; se queda el canal
	ld (0b65bh),de		;b596   ; la nota, en el canal C
	ret			;b59a
efecto_ruido:
	ld a,d			;b59b
	and 00fh		;b59c   ; el volumen va en la mitad baja
	dec hl			;b59e   ; el del canal B
	cp (hl)			;b59f
	ret c			;b5a0   ; ya hay otro mas fuerte
	ld (hl),a			;b5a1
	ld a,e			;b5a2
	ld (0b65dh),a		;b5a3   ; el tono del ruido, y la nota
	rrca			;b5a6
	and 070h		;b5a7   ; la nota: la mitad alta de los dos bytes
	ld e,a			;b5a9
	ld a,d			;b5aa
	rrca			;b5ab
	rrca			;b5ac
	rrca			;b5ad
	rrca			;b5ae
	and 00fh		;b5af
	or e			;b5b1
	ld e,a			;b5b2
	call busca_nota		;b5b3   ; los dos bytes que da el PSG para la nota A
	ld (0b659h),hl		;b5b6   ; en el canal B
	ld a,e			;b5b9
	cp 07fh		;b5ba   ; 0x7F: solo ruido
	ld a,02ah		;b5bc   ; abiertos los tonos A y C, y el ruido B
	jr z,efecto_mezcla		;b5be
	ld a,028h		;b5c0   ; y tambien el tono B
efecto_mezcla:
	ld (0b65eh),a		;b5c2   ; guarda el mezclador del PSG
	ret			;b5c5
busca_nota:		; Los dos bytes que da el PSG para la nota A
	ld hl,busca_nota+1		;b5c6   ; 48 bytes antes de la tabla: las notas empiezan en la 24
lee_palabra:		; HL = la palabra A de la tabla HL
	call mas_dos_a		;b5c9   ; HL = HL + 2 x A
lee_puntero:		; HL = lo que hay en HL
	ld a,(hl)			;b5cc
	inc hl			;b5cd
	ld h,(hl)			;b5ce
	ld l,a			;b5cf
	ret			;b5d0
mas_dos_a:		; HL = HL + 2 x A
	add a,a			;b5d1   ; A por dos
	add a,l			;b5d2   ; mas HL
	ld l,a			;b5d3
	adc a,h			;b5d4
	sub l			;b5d5
	ld h,a			;b5d6
	ret			;b5d7
pide_sonido:		; Pide el efecto A: entra el primero y corre a los demas
	ld (0b665h),a		;b5d8   ; guarda el efecto que se pide
	ld a,0ffh		;b5db   ; el octavo se pierde
	ld (0b677h),a		;b5dd   ; guarda el hueco del ultimo efecto
	ld hl,0b667h		;b5e0   ; los efectos que estan sonando: 8 parejas de numero y paso
	ld bc,00002h		;b5e3   ; el que entra son dos bytes
pide_busca:		; Busca el primer sitio libre
	ld a,(hl)			;b5e6
	inc a			;b5e7   ; 0xFF: el primer sitio libre
	jr z,pide_corre		;b5e8
	inc hl			;b5ea   ; el siguiente
	inc hl			;b5eb
	inc c			;b5ec   ; dos bytes mas que correr
	inc c			;b5ed
	jr pide_busca		;b5ee
pide_corre:
	ld d,h			;b5f0   ; dos mas alla
	ld e,l			;b5f1
	inc de			;b5f2
	dec hl			;b5f3
	lddr		;b5f4   ; corre los de delante; el nuevo queda el primero
	ret			;b5f6

; ----------------------------------------------------------------------
; DATOS notas: Lo que hay que dar al PSG para cada nota: cuatro octavas
;   0xb5f7..0xb657  (96 bytes)
DATA_notas:
	defw 0034fh,00320h,002f3h,002c9h,002a1h,0027bh,00257h,00236h,00216h,001f8h,001dch,001c1h	; b5f7
	defw 001a8h,00190h,00179h,00164h,00150h,0013dh,0012ch,0011bh,0010bh,000fch,000eeh,000e0h	; b60f
	defw 000d4h,000c8h,000bdh,000b2h,000a8h,0009fh,00096h,0008dh,00085h,0007eh,00077h,00070h	; b627
	defw 0006ah,00064h,0005eh,00059h,00054h,0004fh,0004bh,00047h,00043h,0003fh,0003bh,00038h	; b63f

; ----------------------------------------------------------------------
; DATOS registros_psg: Los catorce registros del PSG, preparados
;   0xb657..0xb665  (14 bytes)
DATA_registros_psg:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b657  ..............

; ----------------------------------------------------------------------
; DATOS sitios_efectos: El efecto que entra y los ocho sitios: numero y paso
;   0xb665..0xb679  (20 bytes)
DATA_sitios_efectos:
	defb 000h,000h	; b665
	defb 0ffh,0ffh	; b667
	defb 0ffh,0ffh	; b669
	defb 0ffh,0ffh	; b66b
	defb 0ffh,0ffh	; b66d
	defb 0ffh,0ffh	; b66f
	defb 0ffh,0ffh	; b671
	defb 0ffh,0ffh	; b673
	defb 0ffh,0ffh	; b675
	defb 0ffh,000h	; b677

; ======================================================================
; CODIGO 0xb679..0xb8bb  (578 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; ----------------------------------------------------------------------
programa:		; Prepara la interrupcion y va al menu
	call prepara_interrupcion		;b679   ; y la pila en 0x5EEC
menu_nueva:
	call partida_nueva		;b67c   ; pone la partida a cero y prepara la pantalla
menu:
	call menu_principal		;b67f   ; con 1 vuelve sin acarreo
	jr c,empieza_vida		;b682   ; con acarreo, CONTINUAR: sigue lo que hubiera
	call partida_nueva		;b684   ; pone la partida a cero y prepara la pantalla
empieza_vida:
	ld a,00ch		;b687   ; GET READY
	call busca_aviso		;b689   ; HL = el aviso A
	call pon_aviso		;b68c   ; pone el aviso HL, si no hay otro
	call rotulo_empieza		;b68f   ; FASE, ZONA y VIDAS, y espera una tecla
	ei			;b692
vuelta:		; La vuelta del juego
	ld a,001h		;b693
	ld (0a923h),a		;b695   ; guarda 1: la interrupcion atiende los avisos y las luces
	call saca_grupo		;b698   ; lo que sale en este tramo
	call mueve_tiros		;b69b   ; los tiros
	call manda		;b69e   ; el mando
	call mueve_cosas		;b6a1   ; las cosas y sus choques
	call borra_lienzo		;b6a4   ; deja el lienzo en blanco
	call pinta_fondo_zona		;b6a7   ; y ahora se pinta todo: el fondo
	call pinta_detras		;b6aa   ; las cosas de detras
	call pinta_coche		;b6ad   ; el jugador
	call pinta_tiros		;b6b0   ; los tiros
	call pinta_delante		;b6b3   ; las cosas de delante
	call ensena_lienzo		;b6b6   ; al televisor
	call suena_pendiente		;b6b9   ; pide el sonido que haya apuntado la vuelta
	call barra_energia		;b6bc   ; pinta la barra de energia en la pantalla del salpicadero
	call pinta_balas		;b6bf   ; el deposito de las balas
	call pinta_combustible		;b6c2   ; el del combustible
	call mira_esc		;b6c5   ; sin acarreo si se pulsa ESC
	jr nc,menu		;b6c8   ; ESC: al menu, con la partida como esta
	call pausa		;b6ca   ; STOP para el juego hasta otra tecla
	ld a,(0a948h)		;b6cd   ; 1: el jugador ha muerto
	or a			;b6d0
	jr nz,vuelta_muerto		;b6d1
	call mira_muerte		;b6d3   ; mira si se ha acabado la energia o el combustible
	jr vuelta		;b6d6
vuelta_muerto:
	ld ix,0a956h		;b6d8   ; la ficha del coche
	ld a,(ix+004h)		;b6dc
	or a			;b6df   ; aun esta explotando
	jr nz,vuelta		;b6e0
	ld hl,0a938h		;b6e2   ; las vidas
	dec (hl)			;b6e5   ; una vida menos
	jr z,fin_partida		;b6e6   ; era la ultima
	call prepara_vida		;b6e8   ; desde el ultimo punto de salida
	jp empieza_vida		;b6eb
fin_partida:
	xor a			;b6ee
	ld (0a923h),a		;b6ef   ; la interrupcion, solo con el sonido
	call game_over		;b6f2   ; ensena GAME OVER y espera una tecla
	call game_over_nada		;b6f5   ; nada
	jp menu_nueva		;b6f8
game_over:		; Ensena GAME OVER y espera una tecla
	call nada_2		;b6fb   ; un ret
	call pantalla_negra		;b6fe   ; la ventana en negro y el lienzo vacio
	ld hl,0accah		;b701
	call escribe_y_ensena		;b704   ; escribe los textos de HL y ensena el lienzo
	call espera_segundo		;b707   ; espera 50 cuadros
	call espera_tecla		;b70a   ; y una tecla
	ret			;b70d
mira_muerte:		; Mira si se ha acabado la energia o el combustible
	call gasta		;b70e   ; gasta un punto de combustible cada 32 vueltas
	ld a,(0a93ah)		;b711   ; el combustible: 0 a 63
	or a			;b714
	jr z,muere		;b715   ; sin combustible
	ld a,(0a939h)		;b717   ; la energia: 0 a 255
	or a			;b71a
	jr nz,muere_1		;b71b   ; le queda energia
muere:
	ld a,001h		;b71d   ; muerto
	ld (0a948h),a		;b71f   ; guarda 1: el jugador ha muerto
	ld a,04fh		;b722   ; la explosion, 0x4F
	call guion_coche		;b724   ; pone el guion A al coche
	ld a,00dh		;b727   ; ESTAS MUERTO
	call busca_aviso		;b729   ; HL = el aviso A
	call pon_aviso		;b72c   ; pone el aviso HL, si no hay otro
muere_1:
	ret			;b72f
gasta:		; Gasta un punto de combustible cada 32 vueltas
	ld a,(0a93bh)		;b730   ; vueltas para gastar un punto de combustible
	inc a			;b733
	ld (0a93bh),a		;b734   ; guarda vueltas para gastar un punto de combustible
	and 020h		;b737   ; 32 vueltas?
	jr z,gasta_1		;b739
	ld a,000h		;b73b
	ld (0a93bh),a		;b73d   ; guarda vueltas para gastar un punto de combustible
	ld a,(0a93ah)		;b740   ; el combustible: 0 a 63
	dec a			;b743   ; un punto menos
	ld (0a93ah),a		;b744   ; guarda el combustible: 0 a 63
	cp 014h		;b747   ; quedan 20?
	jr nz,gasta_1		;b749
	ld a,007h		;b74b   ; FUEL ESCASO
	call busca_aviso		;b74d   ; HL = el aviso A
	call pon_aviso		;b750   ; pone el aviso HL, si no hay otro
gasta_1:
	ret			;b753
partida_nueva:		; Pone la partida a cero y prepara la pantalla
	call pon_a_cero		;b754   ; los puntos, la fase y las vidas
	call pinta_salpicadero		;b757   ; pinta la municion, la energia, las balas y el combustible
	ret			;b75a
pon_a_cero:
	ld hl,00000h		;b75b
	ld (0a930h),hl		;b75e   ; guarda los puntos, de diez en diez
	ld (0a932h),hl		;b761   ; guarda los puntos que cuentan para la vida extra
	ld a,000h		;b764   ; la primera fase
	ld (0a928h),a		;b766   ; guarda la fase: 0, 1 o 2
	ld a,000h		;b769   ; la primera zona
	ld (0a929h),a		;b76b   ; guarda la zona: 0 o 1
	ld hl,00000h		;b76e
	ld (0a92ah),hl		;b771   ; el principio del recorrido
	ld a,003h		;b774   ; tres vidas
	ld (0a938h),a		;b776   ; guarda las vidas
prepara_vida:		; Llena los depositos y vuelve al ultimo punto de salida
	xor a			;b779
	ld (0a923h),a		;b77a   ; guarda 1: la interrupcion atiende los avisos y las luces
	ld (0a93fh),a		;b77d   ; ninguna
	ld a,03fh		;b780   ; lleno
	ld (0a93ah),a		;b782   ; guarda el combustible: 0 a 63
	ld a,0ffh		;b785   ; llena
	ld (0a939h),a		;b787   ; guarda la energia: 0 a 255
	ld a,07fh		;b78a   ; llenas
	ld (0a941h),a		;b78c   ; guarda las balas: 0 a 127
prepara_fase:		; Olvida lo destruido y prepara la zona
	call olvida_destruidos		;b78f   ; pone a cero la cuenta de lo destruido
prepara_zona:		; Vacia las fichas y coloca el coche en el punto de salida
	xor a			;b792
	ld (0a923h),a		;b793   ; guarda 1: la interrupcion atiende los avisos y las luces
	call nada_2		;b796   ; un ret
	call calla_avisos		;b799   ; deja los avisos y las flechas en su sitio
	call busca_zona		;b79c   ; donde estan el fondo y la lista de la zona
	call borra_tiros		;b79f   ; vacia los ocho tiros
	call borra_cosas		;b7a2   ; vacia las veinte fichas
	call lista_limpia		;b7a5   ; marca como pendiente todo lo que sale en la zona
	xor a			;b7a8
	ld (0a947h),a		;b7a9   ; guarda 1: la torreta va suelta
	ld (0a948h),a		;b7ac   ; guarda 1: el jugador ha muerto
	ld (0a940h),a		;b7af   ; balas
	ld hl,(0a92ah)		;b7b2   ; el punto del recorrido donde se empieza
	ld (0a943h),hl		;b7b5   ; guarda por donde va el recorrido, en puntos
	ld a,002h		;b7b8   ; empieza a 2
	ld (0a945h),a		;b7ba   ; guarda la velocidad del coche: 1 a 8
	ld hl,00028h		;b7bd   ; en la x 40
	ld (0a957h),hl		;b7c0   ; guarda la x del coche
	ld a,000h		;b7c3   ; en el suelo
	ld (0a959h),a		;b7c5   ; guarda la altura del coche
	ld a,001h		;b7c8   ; el guion 1: quieto en el suelo
	call guion_coche		;b7ca   ; pone el guion A al coche
	call mueve_coche		;b7cd   ; coloca las piezas
	call pinta_salpicadero		;b7d0   ; pinta la municion, la energia, las balas y el combustible
	ret			;b7d3
pinta_salpicadero:		; Pinta la municion, la energia, las balas y el combustible
	call pinta_municion		;b7d4   ; pinta en el salpicadero la municion que lleva la torreta
	call barra_energia		;b7d7   ; pinta la barra de energia en la pantalla del salpicadero
	call pinta_balas		;b7da   ; el deposito de las balas
	call pinta_combustible		;b7dd   ; el del combustible
	ret			;b7e0
busca_zona:		; Donde estan el fondo y la lista de la zona
	ld a,(0a928h)		;b7e1   ; la fase: 0, 1 o 2
	add a,a			;b7e4   ; dos zonas por fase
	ld e,a			;b7e5
	ld a,(0a929h)		;b7e6   ; la zona: 0 o 1
	add a,e			;b7e9
	add a,a			;b7ea   ; dos bytes por zona
	ld e,a			;b7eb
	ld d,000h		;b7ec
	ld hl,0d20dh		;b7ee   ; la tabla de los fondos
	add hl,de			;b7f1
	ld a,(hl)			;b7f2   ; la direccion del fondo
	inc hl			;b7f3
	ld h,(hl)			;b7f4
	ld l,a			;b7f5
	ld (0a92ch),hl		;b7f6   ; guarda donde empieza el fondo de la zona
	ld hl,0d21bh		;b7f9   ; la tabla de las listas
	add hl,de			;b7fc
	ld a,(hl)			;b7fd
	inc hl			;b7fe
	ld h,(hl)			;b7ff
	ld l,a			;b800
	ld (0a92eh),hl		;b801   ; guarda donde empieza la lista de lo que sale en la zona
	ret			;b804
lista_limpia:		; Marca como pendiente todo lo que sale en la zona
	ld hl,(0a92eh)		;b805   ; donde empieza la lista de lo que sale en la zona
lista_uno:
	ld a,(hl)			;b808
	cp 0ffh		;b809   ; el final
	jr z,lista_uno_1		;b80b
	and 07fh		;b80d   ; sin la marca de que ya salio
	ld (hl),a			;b80f
	inc hl			;b810
	jp lista_uno		;b811
lista_uno_1:
	ret			;b814
olvida_destruidos:		; Pone a cero la cuenta de lo destruido
	ld hl,0aaa0h		;b815   ; lo destruido de cada tipo
	ld b,028h		;b818   ; cuarenta tipos
olvida_destruidos_1:
	ld (hl),000h		;b81a
	inc hl			;b81c
	djnz olvida_destruidos_1		;b81d
	ret			;b81f
pon_balas:		; La torreta vuelve a las balas
	xor a			;b820   ; 0: balas
	jr pon_bolas_1		;b821
pon_bolas:		; La torreta dispara bolas
	ld a,001h		;b823   ; 1: bolas
pon_bolas_1:
	ld (0a940h),a		;b825   ; guarda la municion de la torreta: 0, balas; 1, bolas que hacen el doble de dano
	call pinta_municion		;b828   ; pinta en el salpicadero la municion que lleva la torreta
	ret			;b82b
ret_suelto:		; Un ret al que no llega nadie
	ret			;b82c

; ----------------------------------------------------------------------
; ===== EL MANDO =====
; Con la torreta en el coche, cada direccion hace dos cosas: la primera pulsacion la apunta hacia alli y, si ya apuntaba, manda al coche. Las de abajo
; no valen. Con la torreta suelta, las direcciones la llevan por el aire.
; ----------------------------------------------------------------------
manda:		; Lee el mando y hace lo que diga
	ld e,000h		;b82d
	ld a,(0a948h)		;b82f   ; muerto, no hay mando
	or a			;b832
	jr nz,manda_1		;b833
	call lee_mandos		;b835   ; los seis, un bit por accion
manda_1:
	call traduce_mando		;b838   ; de un bit por tecla a una direccion, 1 a 8
	ld (0a925h),a		;b83b   ; guarda el mando, ya traducido: direccion y disparos
	and 00fh		;b83e
	jr z,manda_sigue		;b840   ; sin direccion
	dec a			;b842   ; desde 0
	call gira_torreta		;b843   ; apunta la torreta a la direccion A
	jr nz,manda_sigue		;b846   ; la torreta acaba de girar: nada mas
	ld hl,0b8cbh		;b848   ; los mandos de la torreta suelta
	ld a,(0a947h)		;b84b   ; 1: la torreta va suelta
	or a			;b84e
	jr nz,manda_salta		;b84f
	ld a,(0a95ah)		;b851   ; los cuadros que le quedan al movimiento del coche
	or a			;b854
	jr nz,manda_sigue		;b855   ; en pleno salto, el coche no obedece
	ld hl,0b8bbh		;b857   ; los mandos del coche
manda_salta:
	ld a,(0a925h)		;b85a   ; el mando, ya traducido: direccion y disparos
	and 00fh		;b85d
	dec a			;b85f   ; desde 0
	ld e,a			;b860
	ld d,000h		;b861
	ex de,hl			;b863
	add hl,hl			;b864   ; por dos
	ex de,hl			;b865
	add hl,de			;b866
	call salta_tabla		;b867   ; a la rutina de esa direccion
manda_sigue:		; Avanza el coche y mira los disparos
	call mueve_coche		;b86a   ; un paso del coche y de sus piezas
	ld hl,(0a943h)		;b86d   ; por donde va el recorrido, en puntos
	ld de,(0a945h)		;b870   ; la velocidad del coche: 1 a 8
	ld d,000h		;b874
	add hl,de			;b876   ; lo que avanza en esta vuelta
	ld (0a943h),hl		;b877   ; guarda por donde va el recorrido, en puntos
	ld a,(0a925h)		;b87a   ; el mando, ya traducido: direccion y disparos
	and 010h		;b87d   ; el disparo 1
	jr z,manda_disparo2		;b87f
	ld de,(0a926h)		;b881   ; el disparo 1 de la vuelta anterior
	ld d,a			;b885
	and e			;b886
	ld a,d			;b887
	jr nz,manda_disparo2		;b888   ; ya estaba apretado
	push af			;b88a
	call dispara		;b88b   ; una bala
	pop af			;b88e
manda_disparo2:
	ld (0a926h),a		;b88f   ; guarda el disparo 1 de la vuelta anterior
	ld a,(0a925h)		;b892   ; el mando, ya traducido: direccion y disparos
	and 020h		;b895   ; el disparo 2
	jr z,manda_fin		;b897
	ld de,(0a927h)		;b899   ; el disparo 2 de la vuelta anterior
	ld d,a			;b89d
	and e			;b89e
	ld a,d			;b89f
	jr nz,manda_fin		;b8a0   ; ya estaba apretado
	ld de,(0a947h)		;b8a2   ; 1: la torreta va suelta
	inc e			;b8a6
	dec e			;b8a7
	jr nz,manda_granada		;b8a8   ; suelta
	push af			;b8aa
	call suelta		;b8ab   ; en el coche: la suelta
	pop af			;b8ae
	jp manda_fin		;b8af
manda_granada:
	push af			;b8b2
	call tira_granada		;b8b3   ; suelta: el coche tira una granada
	pop af			;b8b6
manda_fin:
	ld (0a927h),a		;b8b7   ; guarda el disparo 2 de la vuelta anterior
	ret			;b8ba

; ----------------------------------------------------------------------
; DATOS mando_coche: Con la torreta en el coche: derecha, arriba y derecha,
;   arriba, arriba e izquierda, izquierda, y las tres de abajo
;   0xb8bb..0xb8cb  (16 bytes)
DATA_mando_coche:
	defw 0b9b2h,0b9fah,0ba08h,0b8dbh,0b9c5h,0b8dbh,0b8dbh,0b8dbh	; b8bb

; ----------------------------------------------------------------------
; DATOS mando_suelta: Con la torreta suelta, en el mismo orden
;   0xb8cb..0xb8db  (16 bytes)
DATA_mando_suelta:
	defw 0b8f9h,0b8e1h,0b8f0h,0b8dch,0b8fch,0b8e6h,0b8f6h,0b8ebh	; b8cb

; ======================================================================
; CODIGO 0xb8db..0xbd41  (1126 bytes)
; ======================================================================


nada:		; No hace nada
	ret			;b8db
vuela_izq_arr:		; La torreta, arriba y a la izquierda
	call vuela_izquierda		;b8dc   ; la torreta, a la izquierda
	jr vuela_arriba		;b8df   ; la torreta, arriba
vuela_der_arr:		; La torreta, arriba y a la derecha
	call vuela_derecha		;b8e1   ; la torreta, a la derecha
	jr vuela_arriba		;b8e4   ; la torreta, arriba
vuela_izq_aba:		; La torreta, abajo y a la izquierda
	call vuela_izquierda		;b8e6   ; la torreta, a la izquierda
	jr vuela_abajo		;b8e9   ; la torreta, abajo
vuela_der_aba:		; La torreta, abajo y a la derecha
	call vuela_derecha		;b8eb   ; la torreta, a la derecha
	jr vuela_abajo		;b8ee   ; la torreta, abajo
vuela_arriba:		; La torreta, arriba
	call posa		;b8f0   ; si la torreta esta a menos de 8 puntos de su asiento, se vuelve a acoplar
	or a			;b8f3   ; sin acarreo: sube
	jr vuela_y		;b8f4   ; cambia la altura, entre 6 y 60
vuela_abajo:		; La torreta, abajo
	scf			;b8f6   ; con acarreo: baja
	jr vuela_y		;b8f7   ; cambia la altura, entre 6 y 60
vuela_derecha:		; La torreta, a la derecha
	or a			;b8f9   ; sin acarreo: a la derecha
	jr vuela_x		;b8fa   ; cambia la x, entre 20 y 200
vuela_izquierda:		; La torreta, a la izquierda
	scf			;b8fc   ; con acarreo: a la izquierda
	jr vuela_x		;b8fd   ; cambia la x, entre 20 y 200
vuela_y:		; Cambia la altura, entre 6 y 60
	call paso_vuelo		;b8ff   ; mira si se posa, y da el paso
vuela_y_a:		; Suma A a la altura de la torreta
	ld de,(0a975h)		;b902   ; la altura de la torreta
	ld c,006h		;b906   ; entre 6
	ld b,03ch		;b908   ; y 60
	call suma_limitada_8		;b90a   ; E + A, sin salir de C a B
	ld a,e			;b90d
	ld (0a975h),a		;b90e   ; guarda la altura de la torreta
	ret			;b911
vuela_x:		; Cambia la x, entre 20 y 200
	call paso_vuelo		;b912   ; mira si se posa, y da el paso
vuela_x_a:		; Suma A a la x de la torreta
	ld de,(0a973h)		;b915   ; la x de la torreta
	ld hl,00014h		;b919   ; entre 20
	ld bc,000c8h		;b91c   ; y 200
	call suma_limitada		;b91f   ; DE + A, sin salir de HL a BC
	ld (0a973h),de		;b922   ; guarda la x de la torreta
	ret			;b926
paso_vuelo:		; Mira si se posa, y da el paso: ocho puntos, o menos ocho
	push af			;b927
	call posa		;b928   ; si la torreta esta a menos de 8 puntos de su asiento, se vuelve a acoplar
	pop af			;b92b   ; el acarreo dice hacia donde
	ld a,(0a946h)		;b92c   ; 8 puntos; no lo cambia nadie
	jr nc,paso_vuelo_1		;b92f
	neg		;b931   ; al otro lado
paso_vuelo_1:
	ret			;b933
posa:		; Si la torreta esta a menos de 8 puntos de su asiento, se vuelve a acoplar
	ld a,(0a97ah)		;b934   ; la x del asiento de la torreta
	ld e,a			;b937
	ld a,(0a97ch)		;b938   ; la altura del asiento de la torreta
	ld d,a			;b93b
	ld a,(0a957h)		;b93c   ; la x del coche
	ld c,a			;b93f
	ld a,(0a959h)		;b940   ; la altura del coche
	ld b,a			;b943
	ld a,(0a973h)		;b944   ; la x de la torreta
	sub c			;b947   ; su x, contada desde el coche
	jr c,posa_1		;b948   ; el coche la ha adelantado
	sub 008h		;b94a   ; ocho puntos a un lado
	cp e			;b94c
	jr nc,posa_1		;b94d
	add a,010h		;b94f   ; y ocho al otro
	cp e			;b951
	jr c,posa_1		;b952
	ld a,(0a975h)		;b954   ; la altura de la torreta
	sub b			;b957   ; la altura, igual
	jr c,posa_1		;b958
	sub 008h		;b95a
	cp d			;b95c
	jr nc,posa_1		;b95d
	add a,010h		;b95f
	cp d			;b961
	jr c,posa_1		;b962
	xor a			;b964
	ld (0a947h),a		;b965   ; se acopla
	ld a,002h		;b968   ; el coche acusa el golpe: guion 2
	call guion_coche		;b96a   ; pone el guion A al coche
	ld a,011h		;b96d   ; la carroceria, guion 0x11
	ld ix,0a96bh		;b96f   ; la ficha de la carroceria
	call pon_guion		;b973   ; pone el guion A a la ficha IX
	ld a,013h		;b976   ; y la torreta, guion 0x13: a la derecha
	call guion_torreta		;b978   ; pone el guion A a la torreta
	ld a,01dh		;b97b   ; el sonido 0x1D
	call suena		;b97d   ; pide el efecto A
posa_1:
	ret			;b980
suelta:		; La torreta sale del coche
	ld ix,0a972h		;b981   ; la figura de la torreta: la direccion en que apunta
	ld a,(0a957h)		;b985   ; su x deja de contarse desde el coche
	add a,(ix+001h)		;b988   ; su x, byte bajo
	ld (ix+001h),a		;b98b   ; su x, byte bajo
	ld a,000h		;b98e
	adc a,(ix+002h)		;b990   ; su x, byte alto
	ld (ix+002h),a		;b993   ; su x, byte alto
	ld a,(0a959h)		;b996   ; y su altura tambien
	add a,(ix+003h)		;b999   ; su altura
	ld (ix+003h),a		;b99c   ; su altura
	call marcha		;b99f   ; segun la velocidad
	add a,00ch		;b9a2   ; 0x0C, 0x0D o 0x0E
	call pon_guion		;b9a4   ; el salto de salida
	ld a,001h		;b9a7
	ld (0a947h),a		;b9a9   ; guarda 1: la torreta va suelta
	ld a,01ch		;b9ac   ; el sonido 0x1C
	call suena		;b9ae   ; pide el efecto A
	ret			;b9b1
acelera:		; Un punto mas de velocidad, hasta 8
	ld a,001h		;b9b2   ; un punto adelante
	ld (0a909h),a		;b9b4   ; guarda lo que cambia la velocidad del coche: +1 o -4
	ld e,000h		;b9b7   ; sin guion
	ld a,(0a945h)		;b9b9   ; la velocidad del coche: 1 a 8
	cp 008h		;b9bc
	jr nc,empuja_coche		;b9be   ; ya va a la maxima
	inc a			;b9c0   ; un punto mas
	ld e,00ah		;b9c1   ; el guion 0x0A
	jr cambia_velocidad		;b9c3
frena:		; Un punto menos, hasta 2
	ld a,0fch		;b9c5   ; cuatro puntos atras
	ld (0a909h),a		;b9c7   ; guarda lo que cambia la velocidad del coche: +1 o -4
	ld e,000h		;b9ca
	ld a,(0a945h)		;b9cc   ; la velocidad del coche: 1 a 8
	cp 003h		;b9cf   ; por debajo de 3 no se frena
	jr c,empuja_coche		;b9d1   ; el coche se adelanta o se retrasa en la pantalla
	dec a			;b9d3   ; un punto menos
	ld e,00bh		;b9d4   ; el guion 0x0B
cambia_velocidad:
	ld (0a945h),a		;b9d6   ; guarda la velocidad del coche: 1 a 8
empuja_coche:		; El coche se adelanta o se retrasa en la pantalla
	ld ix,0a956h		;b9d9   ; la ficha del coche
	ld a,e			;b9dd
	call pon_guion		;b9de   ; pone el guion A a la ficha IX
	ld e,(ix+001h)		;b9e1
	ld d,(ix+002h)		;b9e4
	ld bc,00064h		;b9e7   ; la x del coche en la pantalla, de 40
	ld hl,00028h		;b9ea   ; a 100
	ld a,(0a909h)		;b9ed   ; lo que cambia la velocidad del coche: +1 o -4
	call suma_limitada		;b9f0   ; DE + A, sin salir de HL a BC
	ld (ix+001h),e		;b9f3
	ld (ix+002h),d		;b9f6
	ret			;b9f9
salta_adelante:		; Salta hacia delante; cuanto mas corre, mas lejos
	call marcha		;b9fa   ; la velocidad, de tres maneras
	add a,004h		;b9fd   ; 0x04, 0x05 o 0x06
	call guion_coche		;b9ff   ; pone el guion A al coche
	ld a,016h		;ba02   ; el sonido 0x16
	call suena		;ba04   ; pide el efecto A
	ret			;ba07
salta_arriba:		; Salta en el sitio
	ld a,003h		;ba08   ; el guion 3: en el sitio
	call guion_coche		;ba0a   ; pone el guion A al coche
	ld a,016h		;ba0d
	call suena		;ba0f   ; pide el efecto A
	ret			;ba12
marcha:		; La velocidad, de tres maneras: 0, 1 o 2
	ld a,(0a945h)		;ba13   ; la velocidad del coche: 1 a 8
	add a,002h		;ba16   ; 1 da 0; de 2 a 5, 1; de 6 a 8, 2
	srl a		;ba18   ; entre cuatro
	srl a		;ba1a
	ret			;ba1c
gira_torreta:		; Apunta la torreta a la direccion A. Vuelve con Z si ya estaba o no se puede
	and 007h		;ba1d
	ld hl,0a980h		;ba1f   ; la direccion de cada mando
	call hl_mas_a		;ba22   ; HL = HL + A
	ld a,(0a972h)		;ba25   ; la figura de la torreta: la direccion en que apunta
	cp (hl)			;ba28
	jr z,gira_fin		;ba29   ; ya apuntaba alli: Z
	ld a,(0a947h)		;ba2b   ; 1: la torreta va suelta
	or a			;ba2e
	ld a,(hl)			;ba2f
	jr nz,gira_pone		;ba30   ; suelta, a cualquier lado
	cp 006h		;ba32   ; en el coche, hacia abajo no
	jr c,gira_pone		;ba34
	xor a			;ba36   ; Z: como si ya apuntara
	jr gira_fin		;ba37
gira_pone:
	ld (0a972h),a		;ba39   ; guarda la figura de la torreta: la direccion en que apunta
	or a			;ba3c   ; NZ: ha girado
gira_fin:
	ret			;ba3d

; ----------------------------------------------------------------------
; ----- cuentas -----
; ----------------------------------------------------------------------
suma_limitada:		; DE + A, sin salir de HL a BC; en HL, lo que se ha pasado
	push ix		;ba3e
	push de			;ba40
	ld e,a			;ba41   ; A, con signo
	call con_signo		;ba42   ; DE = E con su signo
	push de			;ba45
	pop ix		;ba46
	pop de			;ba48
	call ix_mas_de		;ba49   ; IX = DE + A
	jp m,suma_bajo		;ba4c   ; negativo: por debajo
	push ix		;ba4f
	call ix_menos_de		;ba51   ; lo compara con DE, lo de antes
	pop ix		;ba54
	push ix		;ba56
	pop de			;ba58
	jr z,suma_justa		;ba59   ; igual
	jr nc,suma_alto		;ba5b   ; mas: mira el maximo
	ex de,hl			;ba5d
	call ix_menos_de		;ba5e   ; menos: mira el minimo
	ex de,hl			;ba61
	jr nc,suma_justa		;ba62
	jp suma_minimo		;ba64
suma_bajo:
	ex de,hl			;ba67
	call ix_menos_de		;ba68   ; lo que se ha pasado
	ex de,hl			;ba6b
suma_minimo:
	ld d,h			;ba6c   ; se queda en el minimo
	ld e,l			;ba6d
	jp suma_fin		;ba6e
suma_alto:
	call ix_menos_bc		;ba71   ; lo que se pasa del maximo
	jr c,suma_justa		;ba74
	ld d,b			;ba76   ; se queda en el maximo
	ld e,c			;ba77
	jp suma_fin		;ba78
suma_justa:
	ld ix,00000h		;ba7b   ; no se ha pasado
suma_fin:
	push ix		;ba7f   ; en HL, lo que sobra
	pop hl			;ba81
	pop ix		;ba82
	ret			;ba84
ix_mas_de:		; IX = IX + DE
	push hl			;ba85
	push ix		;ba86   ; IX, a HL
	pop hl			;ba88
	and a			;ba89
	adc hl,de		;ba8a   ; con adc, para que ponga el signo
	push hl			;ba8c
	pop ix		;ba8d   ; y vuelta a IX
	pop hl			;ba8f
	ret			;ba90
ix_menos_de:		; IX = IX - DE
	push hl			;ba91
	push ix		;ba92   ; IX, a HL
	pop hl			;ba94
	and a			;ba95
	sbc hl,de		;ba96   ; la resta
	push hl			;ba98
	pop ix		;ba99   ; y vuelta a IX
	pop hl			;ba9b
	ret			;ba9c
ix_menos_bc:		; IX = IX - BC
	push hl			;ba9d
	push ix		;ba9e   ; IX, a HL
	pop hl			;baa0
	and a			;baa1
	sbc hl,bc		;baa2   ; la resta
	push hl			;baa4
	pop ix		;baa5   ; y vuelta a IX
	pop hl			;baa7
	ret			;baa8
suma_limitada_8:		; E + A, sin salir de C a B
	add a,e			;baa9
	jp m,suma8_minimo		;baaa   ; negativo: al minimo
	cp e			;baad   ; ha subido o ha bajado?
	ld e,a			;baae
	jr z,suma8_alto_1		;baaf
	jr nc,suma8_alto		;bab1
	cp c			;bab3   ; menos que C?
	jr nc,suma8_alto_1		;bab4
suma8_minimo:
	ld e,c			;bab6   ; el minimo
	jp suma8_alto_1		;bab7
suma8_alto:
	cp b			;baba   ; mas que B?
	jr c,suma8_alto_1		;babb
	ld e,b			;babd   ; el maximo
suma8_alto_1:
	ret			;babe

; ----------------------------------------------------------------------
; ----- los tiros -----
; ----------------------------------------------------------------------
tira_granada:		; Una granada desde el coche, con la torreta suelta
	ld a,(0a93fh)		;babf   ; las granadas
	or a			;bac2
	jr z,tira_granada_1		;bac3   ; no quedan
	call busca_tiro		;bac5   ; busca una ficha de tiro libre
	jr c,tira_granada_1		;bac8   ; ya hay ocho tiros
	push hl			;baca
	pop ix		;bacb
	ld (ix+000h),033h		;bacd   ; la bola
	ld hl,(0a957h)		;bad1   ; la x del coche
	ld de,(0a943h)		;bad4   ; por donde va el recorrido, en puntos
	add hl,de			;bad8   ; desde el coche
	ld (ix+001h),l		;bad9   ; su x, byte bajo
	ld (ix+002h),h		;badc   ; su x, byte alto
	ld a,(0a959h)		;badf   ; la altura del coche
	add a,014h		;bae2   ; a 20 de altura
	ld (ix+003h),a		;bae4   ; su altura
	ld a,04bh		;bae7   ; el guion 0x4B: sube y cae
	call pon_guion		;bae9   ; pone el guion A a la ficha IX
	ld a,(0a93fh)		;baec   ; las granadas
	dec a			;baef   ; una menos
	ld (0a93fh),a		;baf0   ; guarda las granadas
	ld a,01bh		;baf3   ; el sonido 0x1B
	ld (0a942h),a		;baf5   ; guarda el sonido que toca al acabar la vuelta
tira_granada_1:
	ret			;baf8
dispara:		; Una bala desde la torreta
	ld a,(0a941h)		;baf9   ; las balas: 0 a 127
	or a			;bafc
	jr z,dispara_1		;bafd   ; no quedan
	call busca_tiro		;baff   ; busca una ficha de tiro libre
	jr c,dispara_1		;bb02   ; ya hay ocho tiros
	ld a,(0a972h)		;bb04   ; la figura de la torreta: la direccion en que apunta
	or a			;bb07
	jr z,dispara_1		;bb08   ; sin direccion
	call en_bocas		;bb0a   ; los datos de esa direccion
	push hl			;bb0d   ; cambia HL por IX
	push ix		;bb0e
	pop hl			;bb10
	pop ix		;bb11
	call dispara_ficha		;bb13   ; prepara el tiro con los cuatro datos de HL
	ld a,(0a941h)		;bb16   ; las balas: 0 a 127
	dec a			;bb19   ; una menos
	ld (0a941h),a		;bb1a   ; guarda las balas: 0 a 127
	ld a,00ah		;bb1d   ; el sonido 0x0A
	ld (0a942h),a		;bb1f   ; guarda el sonido que toca al acabar la vuelta
dispara_1:
	ret			;bb22
dispara_ficha:		; Prepara el tiro con los cuatro datos de HL
	ld a,(0a940h)		;bb23   ; la municion de la torreta: 0, balas; 1, bolas que hacen el doble de dano
	or a			;bb26
	ld a,033h		;bb27   ; la bola, que hace el doble de dano
	jr nz,dispara_sitio		;bb29
	ld a,(hl)			;bb2b   ; la bala de esa direccion
dispara_sitio:
	inc hl			;bb2c
	ld (ix+000h),a		;bb2d   ; su figura; 0, hueco libre
	ld a,(0a973h)		;bb30   ; la x de la torreta
	add a,(hl)			;bb33   ; la torreta mas la boca
	inc hl			;bb34
	ld c,a			;bb35
	ld a,(0a975h)		;bb36   ; la altura de la torreta
	add a,(hl)			;bb39   ; y lo mismo la altura
	inc hl			;bb3a
	ld b,a			;bb3b
	ld a,(0a947h)		;bb3c   ; 1: la torreta va suelta
	or a			;bb3f
	jr nz,dispara_guion		;bb40   ; suelta, ya esta en la pantalla
	ld a,(0a957h)		;bb42   ; si no, mas el coche
	add a,c			;bb45
	ld c,a			;bb46
	ld a,(0a959h)		;bb47   ; la altura del coche
	add a,b			;bb4a
	ld b,a			;bb4b
dispara_guion:
	ld (ix+003h),b		;bb4c   ; su altura
	ex de,hl			;bb4f
	ld b,000h		;bb50
	ld hl,(0a943h)		;bb52   ; por donde va el recorrido, en puntos
	add hl,bc			;bb55   ; se cuenta en el recorrido
	ex de,hl			;bb56
	ld (ix+001h),e		;bb57   ; su x, byte bajo
	ld (ix+002h),d		;bb5a   ; su x, byte alto
	ld a,(hl)			;bb5d   ; su guion
	call pon_guion		;bb5e   ; pone el guion A a la ficha IX
	ret			;bb61
mueve_tiros:		; Mueve los tiros; se acaban al salir de la pantalla
	ld ix,0abb3h		;bb62   ; los tiros: 8 de 7 bytes
	ld de,00007h		;bb66
	ld b,008h		;bb69   ; ocho tiros
mueve_tiro:
	push bc			;bb6b
	push de			;bb6c
	ld a,(ix+000h)		;bb6d   ; su figura; 0, hueco libre
	or a			;bb70
	jr z,mueve_tiro_fin		;bb71   ; libre
	call un_paso		;bb73   ; un paso de su guion
	ld a,(0a945h)		;bb76   ; la velocidad del coche: 1 a 8
	dec a			;bb79   ; mas lo que corre el coche, menos uno
	ld e,a			;bb7a
	call con_signo		;bb7b   ; DE = E con su signo
	ld l,(ix+001h)		;bb7e   ; su x, byte bajo
	ld h,(ix+002h)		;bb81   ; su x, byte alto
	add hl,de			;bb84   ; la x, en el recorrido
	ld (ix+001h),l		;bb85   ; su x, byte bajo
	ld (ix+002h),h		;bb88   ; su x, byte alto
	ld de,(0a943h)		;bb8b   ; por donde va el recorrido, en puntos
	or a			;bb8f
	sbc hl,de		;bb90   ; menos por donde va
	dec h			;bb92
	inc h			;bb93
	jr nz,borra_tiro		;bb94   ; fuera de los 256 puntos de la ventana
	ld a,(ix+003h)		;bb96   ; su altura
	cp 058h		;bb99   ; por encima de la linea 88
	jr c,mueve_tiro_fin		;bb9b
borra_tiro:
	ld (ix+000h),000h		;bb9d   ; libre
mueve_tiro_fin:
	pop de			;bba1
	pop bc			;bba2
	add ix,de		;bba3   ; el siguiente
	djnz mueve_tiro		;bba5
	ret			;bba7

; ----------------------------------------------------------------------
; ===== LO QUE SALE =====
; La lista de la zona trae un grupo para cada tramo de 256 puntos. Cuando el recorrido entra en un tramo, salen las formaciones del grupo, cada una un
; tramo por delante, o por detras, y se marca con el bit 7 para no repetirla.
; ----------------------------------------------------------------------
saca_grupo:		; Al entrar en un tramo, saca lo que le toca
	ld de,(0a943h)		;bba8   ; por donde va el recorrido, en puntos
	ld a,e			;bbac
	and 0f0h		;bbad   ; los 16 primeros puntos de un tramo
	ld e,a			;bbaf
	jr nz,saca_sitio_1		;bbb0   ; ya ha pasado
	ld h,000h		;bbb2
	ld l,d			;bbb4   ; el tramo: el byte alto
	push bc			;bbb5
	ld bc,(0a92eh)		;bbb6   ; donde empieza la lista de lo que sale en la zona
	add hl,bc			;bbba   ; el grupo de ese tramo
	pop bc			;bbbb
	bit 7,(hl)		;bbbc   ; ya ha salido
	jr nz,saca_sitio_1		;bbbe
	ld a,(hl)			;bbc0
	set 7,(hl)		;bbc1   ; se marca
	call busca_grupo		;bbc3   ; HL = el grupo A
saca_formacion:
	inc (hl)			;bbc6   ; es un 0?
	dec (hl)			;bbc7
	jr z,saca_sitio_1		;bbc8   ; no hay mas
	push hl			;bbca
	push de			;bbcb
	inc d			;bbcc   ; un tramo por delante
	bit 7,(hl)		;bbcd   ; bit 7: por detras
	jr z,saca_sitio		;bbcf
	dec d			;bbd1   ; un tramo por detras
	dec d			;bbd2
saca_sitio:
	ld a,(hl)			;bbd3
	and 07fh		;bbd4   ; la formacion
	inc hl			;bbd6
	ld e,(hl)			;bbd7   ; en que punto del tramo
	ld bc,00000h		;bbd8   ; en el suelo
	call pon_formacion		;bbdb   ; una formacion entera
	pop de			;bbde
	pop hl			;bbdf
	inc hl			;bbe0   ; la siguiente
	inc hl			;bbe1
	jp saca_formacion		;bbe2
saca_sitio_1:
	ret			;bbe5
pon_formacion:		; Crea las cosas de la formacion A, en DE y a la altura C
	push iy		;bbe6
	push hl			;bbe8
	push ix		;bbe9
	call busca_formacion		;bbeb   ; HL = la formacion A
	push hl			;bbee
	pop iy		;bbef
pon_cosa:
	call busca_cosa		;bbf1   ; busca una ficha de cosa libre
	jr c,pon_cosa_2		;bbf4   ; ya hay veinte
	push hl			;bbf6
	pop ix		;bbf7
	push af			;bbf9
	push bc			;bbfa
	push de			;bbfb
	ld (ix+00dh),a		;bbfc   ; para saber con quien vino
	ld (ix+000h),01dh		;bbff   ; un hueco, hasta que su guion diga
	ld a,(iy+002h)		;bc03   ; su altura
	add a,c			;bc06   ; su altura mas la de la formacion
	ld (ix+003h),a		;bc07   ; su altura
	ld l,(iy+001h)		;bc0a   ; su x
	ld h,000h		;bc0d
	add hl,de			;bc0f   ; su x mas la de la formacion
	ld e,b			;bc10
	call con_signo		;bc11   ; DE = E con su signo
	add hl,de			;bc14
	ld (ix+001h),l		;bc15   ; su x, byte bajo
	ld (ix+002h),h		;bc18   ; su x, byte alto
	ld a,(iy+000h)		;bc1b   ; el guion
	push iy		;bc1e
	call pon_guion		;bc20   ; pone el guion A a la ficha IX
	pop iy		;bc23
	pop de			;bc25
	pop bc			;bc26
	pop af			;bc27
	bit 7,(iy+000h)		;bc28   ; bit 7: detras va otra
	jr z,pon_cosa_1		;bc2c
	push bc			;bc2e
	ld bc,00003h		;bc2f   ; a tres bytes
	add iy,bc		;bc32
	pop bc			;bc34
	jp pon_cosa		;bc35
pon_cosa_1:
	and a			;bc38   ; sin acarreo: han cabido todas
pon_cosa_2:
	pop ix		;bc39
	pop hl			;bc3b
	pop iy		;bc3c
	ret			;bc3e
mueve_cosas:		; Mueve las veinte cosas y hace lo que diga su conducta
	ld ix,0a988h		;bc3f   ; las fichas de las cosas: 20 de 14 bytes
	ld de,0000eh		;bc43
	ld b,014h		;bc46   ; veinte fichas
mueve_cosa:
	push bc			;bc48
	push de			;bc49
	ld a,(ix+000h)		;bc4a   ; su figura; 0, hueco libre
	or a			;bc4d
	jr z,mueve_cosa_fin		;bc4e   ; libre
	call un_paso		;bc50   ; un paso de su guion
	bit 7,a		;bc53   ; bit 7: el guion la convierte en otra cosa
	jr z,mueve_cosa_1		;bc55
	call pon_clase		;bc57   ; le pone los datos de esa clase
mueve_cosa_1:
	ld a,(0a948h)		;bc5a   ; 1: el jugador ha muerto
	or a			;bc5d
	jr nz,mueve_cosa_2		;bc5e   ; muerto el jugador, no hace nada
	ld a,(ix+00bh)		;bc60   ; su primera conducta
	call conducta		;bc63   ; lo que le pasa cuando la tocan
mueve_cosa_2:
	ld a,(ix+00ch)		;bc66   ; su segunda conducta
	call conducta		;bc69   ; lo que suelta o manda
	ld l,(ix+001h)		;bc6c   ; su x, byte bajo
	ld h,(ix+002h)		;bc6f   ; su x, byte alto
	ld de,(0a943h)		;bc72   ; por donde va el recorrido, en puntos
	or a			;bc76
	sbc hl,de		;bc77   ; lo que hay hasta la ventana
	ld a,h			;bc79
	cp 0feh		;bc7a   ; 512 puntos por detras
	jr z,borra_cosa		;bc7c
	cp 002h		;bc7e   ; o 512 por delante
	jr z,borra_cosa		;bc80
	ld a,(ix+003h)		;bc82   ; su altura
	cp 058h		;bc85   ; o por encima de la linea 88
	jr c,mueve_cosa_fin		;bc87
borra_cosa:
	ld (ix+000h),000h		;bc89   ; libre
mueve_cosa_fin:
	pop de			;bc8d
	pop bc			;bc8e
	add ix,de		;bc8f   ; la siguiente
	djnz mueve_cosa		;bc91
	ret			;bc93
pon_clase:		; Le pone los datos de la clase A
	push iy		;bc94
	push ix		;bc96
	res 7,a		;bc98   ; el numero de la clase
	call en_clases		;bc9a   ; IX = la clase A
	push ix		;bc9d
	pop iy		;bc9f
	pop ix		;bca1
	ld a,(iy+000h)		;bca3   ; la figura; bit 7, delante
	ld (ix+007h),000h		;bca6   ; detras del coche
	bit 7,a		;bcaa
	jr z,pon_clase_1		;bcac
	ld (ix+007h),001h		;bcae   ; delante
pon_clase_1:
	res 7,a		;bcb2
	ld (ix+000h),a		;bcb4   ; su figura; 0, hueco libre
	ld a,(iy+003h)		;bcb7   ; el guion de cuando la destruyen
	ld (ix+008h),a		;bcba   ; el guion de cuando la destruyen
	ld a,(iy+001h)		;bcbd   ; las dos conductas
	ld b,a			;bcc0
	and 00fh		;bcc1   ; la mitad baja: la primera conducta
	ld (ix+00bh),a		;bcc3   ; su primera conducta
	srl b		;bcc6   ; la mitad alta
	srl b		;bcc8
	srl b		;bcca
	srl b		;bccc
	ld a,b			;bcce
	add a,010h		;bccf   ; la segunda, desde 0x10
	ld (ix+00ch),a		;bcd1   ; su segunda conducta
	ld a,(iy+002h)		;bcd4   ; el aguante y el dano
	ld b,a			;bcd7
	and 00fh		;bcd8   ; la mitad baja: el aguante
	ld (ix+009h),a		;bcda   ; su aguante, o que premio es
	srl b		;bcdd   ; la mitad alta: el dano
	srl b		;bcdf
	srl b		;bce1
	srl b		;bce3
	ld (ix+00ah),b		;bce5   ; el dano que hace
	pop iy		;bce8
	ret			;bcea
busca_cosa:		; Busca una ficha de cosa libre; con acarreo, no hay
	push bc			;bceb
	push de			;bcec
	ld hl,0a988h		;bced   ; las fichas de las cosas: 20 de 14 bytes
	ld de,0000eh		;bcf0
	ld b,014h		;bcf3
	jr busca_ficha		;bcf5
busca_tiro:		; Busca una ficha de tiro libre; con acarreo, no hay
	push bc			;bcf7
	push de			;bcf8
	ld hl,0abb3h		;bcf9   ; los tiros: 8 de 7 bytes
	ld de,00007h		;bcfc
	ld b,008h		;bcff
busca_ficha:
	or a			;bd01
	inc (hl)			;bd02   ; libre?
	dec (hl)			;bd03
	jr z,busca_ficha_1		;bd04   ; si
	add hl,de			;bd06   ; la siguiente
	djnz busca_ficha		;bd07
	scf			;bd09   ; no queda ninguna
busca_ficha_1:
	pop de			;bd0a
	pop bc			;bd0b
	ret			;bd0c
borra_cosas:		; Vacia las veinte fichas
	ld hl,0a988h		;bd0d   ; las fichas de las cosas: 20 de 14 bytes
	ld bc,00117h		;bd10   ; menos uno, que lo pone a mano
	jr borra_fichas		;bd13
borra_tiros:		; Vacia los ocho tiros
	ld hl,0abb3h		;bd15   ; los tiros: 8 de 7 bytes
	ld bc,00037h		;bd18   ; menos uno
borra_fichas:
	push hl			;bd1b
	pop de			;bd1c
	inc de			;bd1d
	ld (hl),000h		;bd1e   ; ceros
	ldir		;bd20   ; hasta el final
	ret			;bd22
traduce_mando:		; De un bit por tecla a una direccion, 1 a 8; bits 4 y 5, los disparos
	ld a,e			;bd23
	and 03fh		;bd24   ; los seis mandos
	jr z,traduce_mando_3		;bd26   ; nada pulsado
	srl a		;bd28   ; las cuatro direcciones
	and 00fh		;bd2a
	ld hl,0bd41h		;bd2c
	call hl_mas_a		;bd2f   ; HL = HL + A
	ld a,(hl)			;bd32
	bit 5,e		;bd33   ; el disparo 2
	jr z,traduce_mando_1		;bd35
	or 020h		;bd37   ; al bit 5
traduce_mando_1:
	bit 0,e		;bd39   ; el disparo 1
	jr z,traduce_mando_2		;bd3b
	or 010h		;bd3d   ; al bit 4
traduce_mando_2:
	scf			;bd3f
traduce_mando_3:
	ret			;bd40

; ----------------------------------------------------------------------
; DATOS direccion_mando: La direccion de cada combinacion de arriba, abajo,
;   derecha e izquierda
;   0xbd41..0xbd51  (16 bytes)
DATA_direccion_mando:
	defb 000h,003h,007h,000h,001h,002h,008h,001h,005h,004h,006h,005h,000h,003h,007h,000h	; bd41  ................

; ======================================================================
; CODIGO 0xbd51..0xc211  (1216 bytes)
; ======================================================================


hl_mas_a:		; HL = HL + A
	push de			;bd51
	ld e,a			;bd52
	ld d,000h		;bd53
	add hl,de			;bd55
	pop de			;bd56
	ret			;bd57
salta_tabla:		; Salta a la direccion que hay en HL
	ld a,(hl)			;bd58
	inc hl			;bd59
	ld h,(hl)			;bd5a
	ld l,a			;bd5b
	jp (hl)			;bd5c
con_signo:		; DE = E con su signo
	bit 7,e		;bd5d   ; negativo?
	ld d,000h		;bd5f
	jr z,con_signo_1		;bd61
	ld d,0ffh		;bd63   ; el signo
con_signo_1:
	ret			;bd65
cambia_signo:		; DE = -DE
	push af			;bd66
	ld a,d			;bd67   ; el complemento
	cpl			;bd68
	ld d,a			;bd69
	ld a,e			;bd6a
	cpl			;bd6b
	ld e,a			;bd6c
	inc de			;bd6d   ; mas uno
	pop af			;bd6e
	ret			;bd6f
guion_coche:		; Pone el guion A al coche
	ld ix,0a956h		;bd70   ; la ficha del coche
	call pon_guion		;bd74   ; pone el guion A a la ficha IX
	ret			;bd77
guion_torreta:		; Pone el guion A a la torreta
	ld ix,0a972h		;bd78   ; la figura de la torreta: la direccion en que apunta
	call pon_guion		;bd7c   ; pone el guion A a la ficha IX
	ret			;bd7f

; ----------------------------------------------------------------------
; ===== EL COCHE Y LOS GUIONES =====
; Un guion son pasos de cuatro bytes: cuadros, figura, avance y subida. El bit 6 de los cuadros repite el paso hasta tocar el suelo y el bit 7 salta a otro
; guion. El coche usa la figura como numero de postura: de ella salen la carroceria, las ruedas y la torreta.
; ----------------------------------------------------------------------
mueve_coche:		; Un paso del coche y de sus piezas
	ld ix,0a956h		;bd80   ; la ficha del coche
	call avanza_guion		;bd84   ; gasta un cuadro del guion
	jr c,coche_postura		;bd87   ; tiene guion
	ld a,(0a959h)		;bd89   ; la altura del coche
	and a			;bd8c
	jr z,coche_piezas		;bd8d   ; en el suelo y sin guion: nada
	ld b,0fch		;bd8f   ; sin guion y en el aire: cae cuatro puntos
	ld c,000h		;bd91
	ld a,000h		;bd93
coche_postura:
	or a			;bd95
	jr z,coche_sitio		;bd96   ; la misma postura
	push bc			;bd98
	push ix		;bd99
	call pon_postura		;bd9b   ; una postura nueva
	pop ix		;bd9e
	pop bc			;bda0
coche_sitio:
	push bc			;bda1
	ld e,(ix+003h)		;bda2   ; su altura
	ld a,b			;bda5   ; lo que sube
	ld b,028h		;bda6   ; entre 0 y 40
	ld c,000h		;bda8
	call suma_limitada_8		;bdaa   ; E + A, sin salir de C a B
	ld (ix+003h),e		;bdad   ; su altura
	pop bc			;bdb0
	inc c			;bdb1
	dec c			;bdb2
	jp p,coche_x		;bdb3   ; no retrocede
	ld a,001h		;bdb6   ; retrocede: a la velocidad minima
	ld (0a945h),a		;bdb8   ; guarda la velocidad del coche: 1 a 8
coche_x:
	ld e,(ix+001h)		;bdbb   ; su x, byte bajo
	ld d,(ix+002h)		;bdbe   ; su x, byte alto
	ld a,c			;bdc1   ; lo que avanza
	ld bc,00064h		;bdc2   ; la x, entre 40
	ld hl,00028h		;bdc5   ; y 100
	call suma_limitada		;bdc8   ; DE + A, sin salir de HL a BC
	ld (ix+001h),e		;bdcb   ; su x, byte bajo
	ld (ix+002h),d		;bdce   ; su x, byte alto
	ex de,hl			;bdd1   ; lo que se ha pasado
	call con_signo		;bdd2   ; DE = E con su signo
	ld hl,(0a943h)		;bdd5   ; por donde va el recorrido, en puntos
	add hl,de			;bdd8   ; lo corre el fondo
	ld (0a943h),hl		;bdd9   ; guarda por donde va el recorrido, en puntos
coche_piezas:
	ld ix,0a95dh		;bddc   ; la ficha de la rueda de detras
	call un_paso		;bde0   ; un paso del guion de IX
	ld ix,0a964h		;bde3   ; la ficha de la rueda de delante
	call un_paso		;bde7   ; un paso del guion de IX
	ld ix,0a96bh		;bdea   ; la ficha de la carroceria
	call un_paso		;bdee   ; un paso del guion de IX
	ld ix,0a979h		;bdf1   ; la ficha del asiento de la torreta
	call un_paso		;bdf5   ; un paso del guion de IX
	ld ix,0a972h		;bdf8   ; la figura de la torreta: la direccion en que apunta
	ld a,(0a947h)		;bdfc   ; 1: la torreta va suelta
	or a			;bdff
	jr nz,torreta_suelta		;be00   ; suelta, va por su cuenta
	call un_paso		;be02   ; un paso del guion de IX
	jp torreta_suelta_mueve_1		;be05
torreta_suelta:
	call avanza_guion		;be08   ; gasta un cuadro del guion
	jr nc,torreta_suelta_mueve_1		;be0b   ; sin guion
	or a			;be0d
	jr z,torreta_suelta_mueve		;be0e   ; la misma figura
	bit 7,a		;be10   ; 0x80 o mas no es una direccion
	jr nz,torreta_suelta_mueve		;be12
	ld (ix+000h),a		;be14   ; su figura; 0, hueco libre
torreta_suelta_mueve:
	ld a,b			;be17
	push bc			;be18
	call vuela_y_a		;be19   ; lo que sube su guion
	pop bc			;be1c
	ld a,c			;be1d
	call vuela_x_a		;be1e   ; lo que avanza
torreta_suelta_mueve_1:
	ret			;be21
pon_postura:		; Coloca las piezas del coche en la postura A
	call en_posturas		;be22   ; los doce bytes de esa postura
	push ix		;be25
	pop hl			;be27
	ld ix,0a95dh		;be28   ; la rueda de detras
	call pon_pieza		;be2c   ; tres bytes
	ld ix,0a964h		;be2f   ; la de delante
	call pon_pieza		;be33   ; tres bytes
	ld ix,0a96bh		;be36   ; la carroceria
	call pon_pieza		;be3a   ; tres bytes
	ld ix,0a979h		;be3d   ; el asiento de la torreta
	call pon_pieza		;be41   ; tres bytes
	ld a,(0a947h)		;be44   ; 1: la torreta va suelta
	or a			;be47
	jr nz,pon_postura_1		;be48   ; suelta, no va con el coche
	dec hl			;be4a   ; al mismo sitio que su asiento
	dec hl			;be4b
	dec hl			;be4c
	ld ix,0a972h		;be4d   ; la figura de la torreta: la direccion en que apunta
	call pon_pieza		;be51   ; tres bytes
pon_postura_1:
	ret			;be54
pon_pieza:		; Tres bytes: figura o guion, x y altura
	ld a,(hl)			;be55
	inc hl			;be56
	or a			;be57   ; la misma figura
	jr z,pieza_sitio		;be58
	bit 7,a		;be5a   ; bit 7: es un guion
	jr z,pieza_figura		;be5c
	and 07fh		;be5e   ; sin el bit
	push hl			;be60
	call pon_guion		;be61   ; pone el guion A a la ficha IX
	pop hl			;be64
	jr pieza_sitio		;be65
pieza_figura:
	ld (ix+000h),a		;be67   ; su figura; 0, hueco libre
pieza_sitio:
	ld a,(hl)			;be6a   ; su x
	inc hl			;be6b
	ld (ix+001h),a		;be6c   ; su x, byte bajo
	ld (ix+002h),000h		;be6f   ; su x, byte alto
	ld a,(hl)			;be73   ; su altura
	inc hl			;be74
	ld (ix+003h),a		;be75   ; su altura
	ret			;be78
un_paso:		; Un paso del guion de IX: figura, x y altura
	call avanza_guion		;be79   ; gasta un cuadro del guion
	jr nc,paso_sitio_1		;be7c   ; no tiene guion
	or a			;be7e
	jr z,paso_sitio		;be7f   ; la misma figura
	cp 07fh		;be81   ; 0x7F: desaparece
	jr nz,paso_figura		;be83
	xor a			;be85
paso_figura:
	ld (ix+000h),a		;be86   ; su figura; 0, hueco libre
paso_sitio:
	push hl			;be89
	push de			;be8a
	ld l,(ix+001h)		;be8b   ; su x, byte bajo
	ld h,(ix+002h)		;be8e   ; su x, byte alto
	ld e,c			;be91   ; lo que avanza
	call con_signo		;be92   ; DE = E con su signo
	add hl,de			;be95
	ld (ix+001h),l		;be96   ; su x, byte bajo
	ld (ix+002h),h		;be99   ; su x, byte alto
	ld l,a			;be9c   ; guarda A
	ld a,(ix+003h)		;be9d   ; su altura
	add a,b			;bea0   ; lo que sube
	ld (ix+003h),a		;bea1   ; su altura
	ld a,l			;bea4
	pop de			;bea5
	pop hl			;bea6
	jp p,paso_sitio_1		;bea7   ; no ha bajado del suelo
	ld (ix+003h),000h		;beaa   ; se queda en el
paso_sitio_1:
	ret			;beae
pon_guion:		; Pone el guion A a la ficha IX
	push af			;beaf
	push hl			;beb0
	call lee_guion		;beb1
	pop hl			;beb4
	pop af			;beb5
	ret			;beb6
lee_guion:
	and 07fh		;beb7
	call busca_guion		;beb9   ; el guion A
lee_paso:		; Lee el paso de HL
	ld (ix+005h),l		;bebc   ; su guion, byte bajo
	ld (ix+006h),h		;bebf   ; su guion, byte alto
	ld a,(hl)			;bec2
	bit 7,a		;bec3   ; bit 7: sigue en ese otro
	jr nz,lee_guion		;bec5
	and 03fh		;bec7   ; los cuadros
	ld (ix+004h),a		;bec9   ; los cuadros que le quedan a este paso
	ld a,(ix+000h)		;becc   ; su figura; 0, hueco libre
	or a			;becf
	jr nz,lee_paso_1		;bed0   ; ya tiene figura
	ld (ix+000h),01dh		;bed2   ; un hueco: la figura 0x1D no pinta nada
lee_paso_1:
	ret			;bed6
avanza_guion:		; Gasta un cuadro del guion: B, la subida; C, el avance; A, la figura si estrena paso. Sin acarreo, no hay guion
	push iy		;bed7
	ld a,(ix+004h)		;bed9   ; los cuadros que le quedan a este paso
	or a			;bedc
	ld bc,00000h		;bedd   ; por si no hay guion
	ld a,000h		;bee0
	jr z,guion_fin		;bee2   ; no lo hay
	ld l,(ix+005h)		;bee4   ; su guion, byte bajo
	ld h,(ix+006h)		;bee7   ; su guion, byte alto
	push hl			;beea   ; IY, el paso
	pop iy		;beeb
	ld l,a			;beed
	ld c,(iy+002h)		;beee   ; lo que avanza
	ld b,(iy+003h)		;bef1   ; lo que sube
	ld a,(iy+000h)		;bef4   ; los cuadros que dura el paso
	and 03fh		;bef7   ; los cuadros del paso
	cp (ix+004h)		;bef9   ; es el primero?
	ld a,l			;befc
	jr nz,guion_gasta		;befd
	ld a,(iy+001h)		;beff   ; si: la figura nueva
guion_gasta:
	dec (ix+004h)		;bf02   ; los cuadros que le quedan a este paso
	jr nz,guion_si		;bf05   ; aun le quedan
	bit 7,(iy+000h)		;bf07   ; un salto a otro guion
	jr nz,guion_sigue		;bf0b
	bit 6,(iy+000h)		;bf0d   ; bit 6: hasta tocar el suelo
	jr z,guion_sigue		;bf11
	ld l,a			;bf13
	ld a,(ix+003h)		;bf14   ; su altura
	add a,b			;bf17   ; donde va a quedar
	ld a,l			;bf18
	jr z,guion_sigue		;bf19   ; en el suelo: acaba
	jp m,guion_sigue		;bf1b   ; por debajo: acaba
	inc (ix+004h)		;bf1e   ; si no, otra vez el mismo paso
	jp guion_si		;bf21
guion_sigue:
	push af			;bf24
	push bc			;bf25
	push iy		;bf26
	pop hl			;bf28
	ld bc,00004h		;bf29   ; el paso siguiente
	add hl,bc			;bf2c
	call lee_paso		;bf2d   ; lee el paso de HL
	pop bc			;bf30
	pop af			;bf31
guion_si:
	scf			;bf32   ; con acarreo: hay guion
guion_fin:
	pop iy		;bf33
	ret			;bf35

; ----------------------------------------------------------------------
; ----- lo que se pinta -----
; ----------------------------------------------------------------------
pinta_tiros:		; Pinta los tiros
	ld ix,0abb3h		;bf36   ; los tiros: 8 de 7 bytes
	ld de,(0a943h)		;bf3a   ; por donde va el recorrido, en puntos
	call cambia_signo		;bf3e   ; lo que hay que restarle a cada x
	ld l,000h		;bf41
	ld b,008h		;bf43   ; ocho tiros
pinta_tiros_1:
	ld a,(ix+000h)		;bf45   ; su figura; 0, hueco libre
	or a			;bf48
	jr z,pinta_tiros_2		;bf49   ; libre
	call pinta_ficha		;bf4b   ; pinta la figura de IX con la x DE y la altura L por delante
pinta_tiros_2:
	push bc			;bf4e
	ld bc,00007h		;bf4f   ; el siguiente
	add ix,bc		;bf52
	pop bc			;bf54
	djnz pinta_tiros_1		;bf55
	ret			;bf57
pinta_detras:		; Pinta las cosas que van detras del coche
	ld h,000h		;bf58   ; las que no llevan la marca
	jr pinta_cosas		;bf5a
pinta_delante:		; Pinta las que van delante
	ld h,001h		;bf5c   ; las que la llevan
	jr pinta_cosas		;bf5e
pinta_cosas:
	ld ix,0a988h		;bf60   ; las fichas de las cosas: 20 de 14 bytes
	ld de,(0a943h)		;bf64   ; por donde va el recorrido, en puntos
	call cambia_signo		;bf68   ; lo que hay que restarle a cada x
	ld l,000h		;bf6b
	ld b,014h		;bf6d   ; veinte cosas
pinta_cosa:
	ld a,(ix+000h)		;bf6f   ; su figura; 0, hueco libre
	or a			;bf72
	jr z,pinta_cosa_1		;bf73   ; libre
	ld a,(ix+007h)		;bf75
	cp h			;bf78
	jr nz,pinta_cosa_1		;bf79   ; le toca a la otra pasada
	call pinta_ficha		;bf7b   ; pinta la figura de IX con la x DE y la altura L por delante
pinta_cosa_1:
	push bc			;bf7e
	ld bc,0000eh		;bf7f   ; la siguiente
	add ix,bc		;bf82
	pop bc			;bf84
	djnz pinta_cosa		;bf85
	ret			;bf87
pinta_coche:		; Pinta la torreta, la carroceria y las ruedas
	ld de,(0a957h)		;bf88   ; la x del coche
	ld d,000h		;bf8c
	ld a,(0a959h)		;bf8e   ; la altura del coche
	ld l,a			;bf91
	ld a,(0a947h)		;bf92   ; 1: la torreta va suelta
	or a			;bf95
	jr nz,pinta_coche_1		;bf96   ; suelta, se pinta la ultima
	ld ix,0a972h		;bf98   ; acoplada: detras de la carroceria
	call pinta_ficha		;bf9c   ; pinta la figura de IX con la x DE y la altura L por delante
pinta_coche_1:
	ld ix,0a96bh		;bf9f   ; la carroceria
	call pinta_ficha		;bfa3   ; pinta la figura de IX con la x DE y la altura L por delante
	ld ix,0a95dh		;bfa6   ; la rueda de detras
	call pinta_ficha		;bfaa   ; pinta la figura de IX con la x DE y la altura L por delante
	ld ix,0a964h		;bfad   ; la de delante
	call pinta_ficha		;bfb1   ; pinta la figura de IX con la x DE y la altura L por delante
	ld a,(0a947h)		;bfb4   ; 1: la torreta va suelta
	or a			;bfb7
	jr z,pinta_coche_2		;bfb8
	ld ix,0a972h		;bfba   ; suelta: por delante de todo
	call pinta_ficha_aqui		;bfbe   ; pinta la figura de IX en su sitio
pinta_coche_2:
	ret			;bfc1
pinta_ficha:		; Pinta la figura de IX con la x DE y la altura L por delante
	push bc			;bfc2
	push hl			;bfc3
	push de			;bfc4
	ex de,hl			;bfc5
	ld c,(ix+001h)		;bfc6   ; su x, byte bajo
	ld b,(ix+002h)		;bfc9   ; su x, byte alto
	add hl,bc			;bfcc   ; la x de la pieza mas la que viene
	ex de,hl			;bfcd
	ld a,(ix+003h)		;bfce   ; su altura
	add a,l			;bfd1   ; y la altura
	ld l,a			;bfd2
	ld a,(ix+000h)		;bfd3   ; su figura; 0, hueco libre
	call pinta_figura		;bfd6   ; pinta la figura A en la x DE y la altura L
	pop de			;bfd9
	pop hl			;bfda
	pop bc			;bfdb
	ret			;bfdc
pinta_ficha_aqui:		; Pinta la figura de IX en su sitio
	push af			;bfdd
	push hl			;bfde
	push de			;bfdf
	ld a,(ix+000h)		;bfe0   ; su figura; 0, hueco libre
	ld e,(ix+001h)		;bfe3   ; su x, byte bajo
	ld d,(ix+002h)		;bfe6   ; su x, byte alto
	ld l,(ix+003h)		;bfe9   ; su altura
	call pinta_figura		;bfec   ; pinta la figura A en la x DE y la altura L
	pop de			;bfef
	pop hl			;bff0
	pop af			;bff1
	ret			;bff2
pinta_figura:		; Pinta la figura A en la x DE y la altura L
	or a			;bff3
	jr z,pinta_figura_1		;bff4   ; sin figura
	push af			;bff6
	push hl			;bff7
	push bc			;bff8
	push de			;bff9
	push ix		;bffa
	call busca_figura		;bffc   ; su dibujo
	ld h,b			;bfff   ; el alto
	call pinta_con_mascara		;c000   ; pinta una figura con su mascara
	pop ix		;c003
	pop de			;c005
	pop bc			;c006
	pop hl			;c007
	pop af			;c008
pinta_figura_1:
	ret			;c009
busca_caja:		; La caja de choque de la figura A
	push ix		;c00a
	call en_cajas		;c00c   ; la entrada de esa figura
	ld e,(ix+000h)		;c00f   ; la x
	ld d,000h		;c012
	ld a,(ix+001h)		;c014   ; la altura
	ld c,(ix+002h)		;c017   ; el ancho
	ld b,(ix+003h)		;c01a   ; el alto
	pop ix		;c01d
	ret			;c01f
busca_figura:		; Las medidas y el dibujo de la figura A: B, alto; C, columnas; IX, los bytes
	ld ix,0cf61h		;c020
	call lee_medidas		;c024   ; lee los cuatro bytes de la entrada A, que se cuentan desde la 1
	push de			;c027
	ld de,06d6ch		;c028   ; desde aqui se cuentan las figuras
	add ix,de		;c02b
	pop de			;c02d
	ret			;c02e
busca_fondo:		; Lo mismo para el dibujo A del fondo
	ld ix,0d0edh		;c02f
	call lee_medidas		;c033   ; lee los cuatro bytes de la entrada A, que se cuentan desde la 1
	push de			;c036
	ld de,05eech		;c037   ; y los dibujos del fondo desde aqui
	add ix,de		;c03a
	pop de			;c03c
	ret			;c03d
lee_medidas:		; Lee los cuatro bytes de la entrada A, que se cuentan desde la 1
	or a			;c03e
	jr z,lee_medidas_1		;c03f   ; los numeros empiezan en el 1
	dec a			;c041
lee_medidas_1:
	push hl			;c042
	ld l,a			;c043
	ld h,000h		;c044
	add hl,hl			;c046   ; cuatro bytes por entrada
	add hl,hl			;c047
	ex de,hl			;c048
	add ix,de		;c049
	ex de,hl			;c04b
	ld b,(ix+002h)		;c04c   ; el alto
	ld c,(ix+003h)		;c04f   ; las columnas
	ld l,(ix+000h)		;c052   ; donde empieza
	ld h,(ix+001h)		;c055
	push hl			;c058
	pop ix		;c059
	pop hl			;c05b
	ret			;c05c
busca_aviso:		; HL = el aviso A
	ld hl,0e412h		;c05d
	jr busca_en_tabla		;c060
busca_bloque:		; HL = la distancia del bloque A del fondo
	ld hl,09f7eh		;c062
	jr busca_en_tabla		;c065
busca_guion:		; HL = el guion A
	ld hl,0d8cdh		;c067
	jr busca_en_tabla		;c06a
busca_grupo:		; HL = el grupo A
	ld hl,0d2e0h		;c06c
	jr busca_en_tabla		;c06f
busca_formacion:		; HL = la formacion A
	ld hl,0d450h		;c071
	jr busca_en_tabla		;c074
busca_en_tabla:
	push de			;c076
	ld e,a			;c077
	ld d,000h		;c078
	ex de,hl			;c07a
	add hl,hl			;c07b   ; dos bytes por entrada
	ex de,hl			;c07c
	add hl,de			;c07d
	ld e,(hl)			;c07e   ; lo que hay en ella
	inc hl			;c07f
	ld d,(hl)			;c080
	ex de,hl			;c081
	pop de			;c082
	ret			;c083
en_cajas:		; IX = la caja A
	ld ix,0e284h		;c084
	jr en_registros		;c088   ; IX = el registro A de una tabla que empieza por lo que mide cada uno
en_clases:		; IX = la clase A
	ld ix,0d629h		;c08a
	jr en_registros		;c08e   ; IX = el registro A de una tabla que empieza por lo que mide cada uno
en_tiros:		; IX = el tiro A. No la llama nadie
	ld ix,0abb3h		;c090   ; los tiros: 8 de 7 bytes
	jr en_registros		;c094   ; IX = el registro A de una tabla que empieza por lo que mide cada uno
en_bocas:		; IX = de donde sale la bala con la direccion A
	ld ix,0e186h		;c096
	jr en_registros		;c09a   ; IX = el registro A de una tabla que empieza por lo que mide cada uno
en_posturas:		; IX = la postura A
	ld ix,0d76fh		;c09c
	jr en_registros		;c0a0   ; IX = el registro A de una tabla que empieza por lo que mide cada uno
en_registros:		; IX = el registro A de una tabla que empieza por lo que mide cada uno
	push af			;c0a2
	push de			;c0a3
	ld e,(ix+000h)		;c0a4   ; lo que mide cada registro
	ld d,(ix+001h)		;c0a7
	inc ix		;c0aa   ; el primero
	inc ix		;c0ac
	or a			;c0ae
	jr z,en_registros_suma_1		;c0af   ; el 0 y el 1 son el primero
	dec a			;c0b1
	jr z,en_registros_suma_1		;c0b2
en_registros_suma:
	add ix,de		;c0b4   ; uno mas alla
	dec a			;c0b6
	jr nz,en_registros_suma		;c0b7
en_registros_suma_1:
	pop de			;c0b9
	pop af			;c0ba
	ret			;c0bb

; ----------------------------------------------------------------------
; ===== LOS CHOQUES =====
; Cada figura tiene su caja (0xE284). La del que mira va a 0xA949 y la del otro a 0xA94F, y 0xC186 las compara.
; ----------------------------------------------------------------------
le_da_un_tiro:		; Mira si algun tiro toca la caja preparada; con acarreo, si. En 0xA955, que tiro
	push ix		;c0bc
	push de			;c0be
	ld ix,0abb3h		;c0bf   ; los tiros: 8 de 7 bytes
	xor a			;c0c3   ; ninguno
	ld (0a955h),a		;c0c4   ; guarda la figura del ultimo tiro que ha dado
	ld b,008h		;c0c7   ; ocho tiros
tiro_mira:
	push bc			;c0c9
	push ix		;c0ca
	ld a,(ix+000h)		;c0cc   ; su figura; 0, hueco libre
	or a			;c0cf
	jr z,tiro_sigue		;c0d0   ; libre
	cp 033h		;c0d2   ; la bola?
	jr z,tiro_mira_1		;c0d4
	cp 017h		;c0d6   ; de la 0x17 en adelante ya no son balas
	jr nc,tiro_sigue		;c0d8
tiro_mira_1:
	call busca_caja		;c0da   ; su caja
	call caja_del_otro		;c0dd   ; prepara la caja del otro
	call se_tocan		;c0e0   ; toca?
	jr nc,tiro_sigue		;c0e3
	ld a,(ix+000h)		;c0e5   ; su figura; 0, hueco libre
	ld e,a			;c0e8
	cp 033h		;c0e9   ; la bola manda sobre las balas
	jr z,tiro_apunta		;c0eb
	ld a,(0a955h)		;c0ed   ; la figura del ultimo tiro que ha dado
	cp 00fh		;c0f0   ; la bala que va a la derecha
	jr z,tiro_estalla		;c0f2
	cp 015h		;c0f4   ; la que va abajo
	jr z,tiro_estalla		;c0f6
	cp 016h		;c0f8   ; o abajo a la derecha: esas no se cambian por otra
	jr z,tiro_estalla		;c0fa
tiro_apunta:
	ld a,e			;c0fc
	ld (0a955h),a		;c0fd   ; guarda la figura del ultimo tiro que ha dado
tiro_estalla:
	ld a,01ch		;c100   ; el tiro se deshace
	call pon_guion		;c102   ; pone el guion A a la ficha IX
tiro_sigue:
	pop ix		;c105
	ld bc,00007h		;c107   ; el siguiente
	add ix,bc		;c10a
	pop bc			;c10c
	djnz tiro_mira		;c10d
	pop de			;c10f
	pop ix		;c110
	ld a,(0a955h)		;c112   ; la figura del ultimo tiro que ha dado
	or a			;c115   ; ha dado alguno?
	jr z,tiro_sigue_1		;c116
	scf			;c118   ; si: con acarreo
tiro_sigue_1:
	ret			;c119
toca_coche:		; Mira si el coche toca la caja preparada, pieza a pieza
	push iy		;c11a
	call toca_rueda_detras		;c11c   ; la rueda de detras
	jr c,toca_coche_1		;c11f
	call toca_rueda_delante		;c121   ; la de delante
	jr c,toca_coche_1		;c124
	call toca_carroceria		;c126   ; la carroceria
	jr c,toca_coche_1		;c129
	ld a,(0a947h)		;c12b   ; 1: la torreta va suelta
	or a			;c12e
	jr nz,toca_coche_1		;c12f   ; la torreta suelta no es del coche
	call toca_torreta		;c131   ; y la torreta
toca_coche_1:
	pop iy		;c134
	ret			;c136
toca_rueda_detras:		; La rueda de detras toca la caja?
	ld iy,0a95dh		;c137   ; la ficha de la rueda de detras
	jp toca_pieza		;c13b
toca_rueda_delante:		; La rueda de delante toca la caja?
	ld iy,0a964h		;c13e   ; la ficha de la rueda de delante
	jp toca_pieza		;c142
toca_carroceria:		; La carroceria toca la caja?
	ld iy,0a96bh		;c145   ; la ficha de la carroceria
	jp toca_pieza		;c149
toca_torreta:		; La torreta toca la caja?
	ld iy,0a972h		;c14c   ; la figura de la torreta: la direccion en que apunta
	ld a,(iy+000h)		;c150   ; su figura
	call busca_caja		;c153   ; la caja de choque de la figura A
	push hl			;c156
	ld l,a			;c157
	ld a,(0a947h)		;c158   ; 1: la torreta va suelta
	or a			;c15b
	ld a,l			;c15c
	pop hl			;c15d
	jr nz,toca_mira		;c15e   ; suelta, su x ya es la de la pantalla
	jr toca_con_coche		;c160
toca_pieza:
	ld a,(iy+000h)		;c162   ; su figura
	call busca_caja		;c165   ; la caja de choque de la figura A
toca_con_coche:
	ld hl,(0a957h)		;c168   ; la x del coche
	add hl,de			;c16b   ; mas el sitio del coche
	ex de,hl			;c16c
	ld l,a			;c16d
	ld a,(0a959h)		;c16e   ; la altura del coche
	add a,l			;c171   ; y su altura
toca_mira:
	push ix		;c172
	push iy		;c174
	pop ix		;c176
	ld hl,(0a943h)		;c178   ; por donde va el recorrido, en puntos
	add hl,de			;c17b   ; en el recorrido
	ex de,hl			;c17c
	call caja_del_otro		;c17d   ; prepara la caja del otro
	call se_tocan		;c180   ; con la caja del que mira
	pop ix		;c183
	ret			;c185
se_tocan:		; Compara las dos cajas; con acarreo, se tocan
	push iy		;c186
	ld iy,0a949h		;c188
	ld a,(iy+009h)		;c18c   ; la altura de arriba del primero
	sub (iy+000h)		;c18f   ; la altura de abajo del segundo
	jr c,se_tocan_fin		;c192   ; el otro esta por debajo
	ld a,(iy+003h)		;c194   ; la altura de arriba del segundo
	sub (iy+006h)		;c197   ; la altura de abajo del primero
	jr c,se_tocan_fin		;c19a   ; el otro esta por encima
	ld a,(iy+00ah)		;c19c   ; la derecha del primero
	sub (iy+001h)		;c19f   ; la izquierda del segundo
	ld a,(iy+00bh)		;c1a2   ; y byte alto
	sbc a,(iy+002h)		;c1a5   ; y byte alto
	jr c,se_tocan_fin		;c1a8   ; el otro esta a la izquierda
	ld a,(iy+004h)		;c1aa   ; la derecha del segundo
	sub (iy+007h)		;c1ad   ; la izquierda del primero
	ld a,(iy+005h)		;c1b0   ; y byte alto
	sbc a,(iy+008h)		;c1b3   ; y byte alto
	jr c,se_tocan_fin		;c1b6   ; el otro esta a la derecha
se_tocan_fin:
	ccf			;c1b8   ; con acarreo: se tocan
	pop iy		;c1b9
	ret			;c1bb
caja_del_que_mira:		; Prepara la caja del que mira
	push iy		;c1bc
	ld iy,0a949h		;c1be
	jr pon_caja		;c1c2   ; las cuatro orillas
caja_del_otro:		; Prepara la caja del otro
	push iy		;c1c4
	ld iy,0a94fh		;c1c6
	jr pon_caja		;c1ca   ; las cuatro orillas
pon_caja:		; Las cuatro orillas: la altura A y la x DE de la caja, mas el sitio de la ficha
	push hl			;c1cc
	add a,(ix+003h)		;c1cd   ; la altura de la caja mas la suya
	ld (iy+000h),a		;c1d0   ; la altura de abajo
	add a,b			;c1d3   ; mas el alto
	ld (iy+003h),a		;c1d4   ; la altura de arriba
	ld l,(ix+001h)		;c1d7   ; su x, byte bajo
	ld h,(ix+002h)		;c1da   ; su x, byte alto
	add hl,de			;c1dd   ; la x de la caja mas la suya
	ld (iy+001h),l		;c1de   ; la izquierda
	ld (iy+002h),h		;c1e1   ; y byte alto
	ld b,000h		;c1e4
	add hl,bc			;c1e6   ; mas el ancho
	ld (iy+004h),l		;c1e7   ; la derecha
	ld (iy+005h),h		;c1ea   ; y byte alto
	pop hl			;c1ed
	pop iy		;c1ee
	ret			;c1f0

; ----------------------------------------------------------------------
; ===== LAS CONDUCTAS =====
; Cada cosa lleva dos numeros. El primero dice que le pasa cuando la tocan; el segundo, que suelta o que manda. 0xC211 los lleva a su rutina.
; ----------------------------------------------------------------------
conducta:		; Hace la conducta A de la cosa IX
	push af			;c1f1
	cp 020h		;c1f2   ; hay 32
	jr nc,conducta_fin		;c1f4
	push bc			;c1f6
	push de			;c1f7
	push hl			;c1f8
	push ix		;c1f9
	push iy		;c1fb
	ld l,a			;c1fd
	ld h,000h		;c1fe
	add hl,hl			;c200   ; dos bytes por conducta
	ld de,0c211h		;c201
	add hl,de			;c204
	call salta_tabla		;c205   ; a la suya
	pop iy		;c208
	pop ix		;c20a
	pop hl			;c20c
	pop de			;c20d
	pop bc			;c20e
conducta_fin:
	pop af			;c20f
	ret			;c210

; ----------------------------------------------------------------------
; DATOS tabla_conductas: Las 32 conductas; las de "nada" estan libres
;   0xc211..0xc251  (64 bytes)
DATA_tabla_conductas:
	defw 0b8dbh,0c251h,0c251h,0c39ah,0c35fh,0c385h,0c3b9h,0c267h	; c211
	defw 0c2bch,0c2f5h,0c341h,0b8dbh,0b8dbh,0b8dbh,0b8dbh,0b8dbh	; c221
	defw 0b8dbh,0c3f1h,0c3f5h,0c3fbh,0c401h,0c407h,0c411h,0c417h	; c231
	defw 0c41dh,0c437h,0c462h,0c453h,0b8dbh,0b8dbh,0b8dbh,0b8dbh	; c241

; ======================================================================
; CODIGO 0xc251..0xc6b9  (1128 bytes)
; ======================================================================


es_bache:		; 1 y 2: el monton de tierra. Solo hace dano si lo pisa la rueda de delante
	call prepara_choque		;c251   ; prepara la caja de la cosa IX
	call toca_rueda_detras		;c254   ; lo mira, pero no hace nada con ello
	jr nc,bache_delante		;c257
bache_delante:
	call toca_rueda_delante		;c259   ; la rueda de delante toca la caja?
	jr nc,bache_delante_1		;c25c   ; no la pisa
	call quita_energia		;c25e   ; le quita al jugador el dano de la cosa
	ld a,004h		;c261   ; el guion 4: salta por los aires
	call guion_coche		;c263   ; pone el guion A al coche
bache_delante_1:
	ret			;c266
es_premio:		; 7: lo que se coge con la torreta
	call prepara_choque		;c267   ; prepara la caja de la cosa IX
	call toca_torreta		;c26a   ; la torreta toca la caja?
	jr nc,premio_6_1		;c26d   ; no la toca
	call destruye		;c26f   ; la cuenta y le pone el guion de explotar
	ld a,003h		;c272   ; el sonido 3
	ld (0a942h),a		;c274   ; guarda el sonido que toca al acabar la vuelta
	ld a,(ix+009h)		;c277   ; su aguante, o que premio es
	cp 001h		;c27a   ; 1: la caja de las bolas
	jr nz,premio_2		;c27c
	call pon_bolas		;c27e   ; la torreta dispara bolas
	jr premio_6_1		;c281
premio_2:
	cp 002h		;c283   ; 2: la caja de las balas
	jr nz,premio_3		;c285
	call pon_balas		;c287   ; la torreta vuelve a las balas
	jr premio_6_1		;c28a
premio_3:
	cp 003h		;c28c   ; 3: la granada
	jr nz,premio_4		;c28e
	ld a,00ah		;c290   ; diez
	call suma_granadas		;c292   ; suma A a las granadas, hasta 127
	jr premio_6_1		;c295
premio_4:
	cp 004h		;c297   ; 4: el rayo
	jr nz,premio_5		;c299
	ld a,07fh		;c29b   ; media energia
	call suma_energia		;c29d   ; suma A a la energia, hasta 255
	jr premio_6_1		;c2a0
premio_5:
	cp 005h		;c2a2   ; 5: EXTRA
	jr nz,premio_6		;c2a4
	ld de,01388h		;c2a6   ; 5.000, que son 50.000
	call suma_puntos		;c2a9   ; suma DE a los puntos, que no pasan de 65
	jr premio_6_1		;c2ac
premio_6:
	cp 006h		;c2ae   ; 6: el corazon
	jr nz,premio_6_1		;c2b0
	call suma_vida		;c2b2   ; una vida mas, hasta 9
	ld hl,0ad11h		;c2b5   ; VIDA EXTRA
	call pon_aviso		;c2b8   ; pone el aviso HL, si no hay otro
premio_6_1:
	ret			;c2bb
es_deposito:		; 8: lo que se coge con el coche, y solo con la torreta puesta
	ld a,(0a947h)		;c2bc   ; 1: la torreta va suelta
	or a			;c2bf
	jr nz,deposito_3_1		;c2c0   ; con la torreta suelta no se coge
	call prepara_choque		;c2c2   ; prepara la caja de la cosa IX
	call toca_coche		;c2c5   ; mira si el coche toca la caja preparada, pieza a pieza
	jr nc,deposito_3_1		;c2c8   ; no lo toca
	call destruye		;c2ca   ; la cuenta y le pone el guion de explotar
	ld a,003h		;c2cd   ; el sonido 3
	ld (0a942h),a		;c2cf   ; guarda el sonido que toca al acabar la vuelta
	ld a,(ix+009h)		;c2d2   ; su aguante, o que premio es
	cp 007h		;c2d5   ; 7: el barril
	jr nz,deposito_2		;c2d7
	ld a,00fh		;c2d9   ; 15 de combustible
	call suma_combustible		;c2db   ; suma A al combustible, hasta 63
	jr deposito_3_1		;c2de
deposito_2:
	cp 008h		;c2e0   ; 8: el bidon
	jr nz,deposito_3		;c2e2
	ld a,02dh		;c2e4   ; 45 de combustible
	call suma_combustible		;c2e6   ; suma A al combustible, hasta 63
	jr deposito_3_1		;c2e9
deposito_3:
	cp 009h		;c2eb   ; 9: los misiles
	jr nz,deposito_3_1		;c2ed
	ld a,040h		;c2ef   ; 64 balas
	call suma_balas		;c2f1   ; suma A a las balas, hasta 127
deposito_3_1:
	ret			;c2f4
es_moto:		; 9: las motos y el escarabajo. Solo valen los tiros de atras y los de arriba
	call enciende_flecha		;c2f5   ; enciende la flecha del lado por donde viene, si aun no se ve
	call prepara_choque		;c2f8   ; prepara la caja de la cosa IX
	call le_da_un_tiro		;c2fb   ; mira si algun tiro toca la caja preparada
	ld a,(0a955h)		;c2fe   ; la figura del ultimo tiro que ha dado
	cp 033h		;c301   ; la bola
	jr z,moto_acierto		;c303
	cp 00fh		;c305   ; la bala que va a la derecha
	jr z,moto_acierto		;c307
	cp 015h		;c309   ; la que va abajo
	jr z,moto_acierto		;c30b
	cp 016h		;c30d   ; la que va abajo a la derecha; con las demas no le pasa nada
	jr nz,moto_choca		;c30f
moto_acierto:
	call quita_aguante		;c311   ; un punto menos de aguante
	jr c,moto_torreta_1		;c314
moto_choca:
	call toca_coche		;c316   ; mira si el coche toca la caja preparada, pieza a pieza
	jr nc,moto_torreta		;c319   ; no toca al coche
	call quita_energia		;c31b   ; le quita al jugador el dano de la cosa
	ld a,(ix+000h)		;c31e   ; su figura; 0, hueco libre
	call busca_caja		;c321   ; su ancho
	ld h,000h		;c324
	ld l,c			;c326
	ld bc,00004h		;c327   ; y cuatro puntos mas
	add hl,bc			;c32a
	ex de,hl			;c32b
	ld hl,(0a943h)		;c32c   ; por donde va el recorrido, en puntos
	ld bc,(0a957h)		;c32f   ; la x del coche
	add hl,bc			;c333   ; donde esta el coche
	and a			;c334
	sbc hl,de		;c335   ; pegada justo detras
	ld (ix+001h),l		;c337   ; su x, byte bajo
	ld (ix+002h),h		;c33a   ; su x, byte alto
moto_torreta:
	call golpea_torreta		;c33d   ; si toca a la torreta suelta, la manda dando vueltas
moto_torreta_1:
	ret			;c340
es_formacion:		; 10: al destruir una se va toda la formacion
	call enciende_flecha		;c341   ; enciende la flecha del lado por donde viene, si aun no se ve
	call prepara_choque		;c344   ; prepara la caja de la cosa IX
	call le_dan		;c347   ; si le dan, le quita aguante
	jr c,formacion_adios		;c34a   ; destruida: con ella, las demas
	call toca_coche		;c34c   ; mira si el coche toca la caja preparada, pieza a pieza
	jr nc,formacion_adios_1		;c34f   ; no toca al coche
	call quita_energia		;c351   ; le quita al jugador el dano de la cosa
	call quita_aguante		;c354   ; al chocar tambien se gasta ella
	jr nc,formacion_adios_1		;c357
formacion_adios:
	call quita_formacion		;c359   ; destruye todas las que salieron con ella
	jr formacion_adios_1		;c35c
formacion_adios_1:
	ret			;c35e
es_obstaculo:		; 4: la basura, los escombros y la bomba de agua. Frena al coche con la rueda de delante
	call prepara_choque		;c35f   ; prepara la caja de la cosa IX
	call le_dan		;c362   ; si le dan, le quita aguante
	jr c,es_obstaculo_2		;c365   ; destruido
	call toca_rueda_delante		;c367   ; la rueda de delante toca la caja?
	jr nc,es_obstaculo_1		;c36a   ; no lo toca la rueda
	call quita_energia		;c36c   ; le quita al jugador el dano de la cosa
	ld a,022h		;c36f   ; el guion 0x22: el obstaculo sale empujado hacia delante
	call pon_guion		;c371   ; pone el guion A a la ficha IX
	call marcha		;c374   ; la velocidad, de tres maneras
	add a,007h		;c377   ; 7, 8 o 9: el coche retrocede
	call guion_coche		;c379   ; pone el guion A al coche
	ld a,008h		;c37c   ; el sonido 8
	ld (0a942h),a		;c37e   ; guarda el sonido que toca al acabar la vuelta
es_obstaculo_1:
	call golpea_torreta		;c381   ; si toca a la torreta suelta, la manda dando vueltas
es_obstaculo_2:
	ret			;c384
es_serpiente:		; 5: el tiro no le quita a el, sino al ultimo de su formacion
	call prepara_choque		;c385   ; prepara la caja de la cosa IX
	call le_da_un_tiro		;c388   ; mira si algun tiro toca la caja preparada
	jr nc,serpiente_choca		;c38b   ; ningun tiro
	push ix		;c38d
	call ultimo_formacion		;c38f   ; el tiro se lo lleva el ultimo de los que salieron con el
	call quita_aguante		;c392   ; un punto menos de aguante
	pop ix		;c395
serpiente_choca:
	jp muro_choca		;c397
es_muro:		; 3: para los tiros y al coche
	call prepara_choque		;c39a   ; prepara la caja de la cosa IX
	call le_da_un_tiro		;c39d   ; los tiros se deshacen y nada mas
muro_choca:
	call toca_coche		;c3a0   ; mira si el coche toca la caja preparada, pieza a pieza
	jr nc,muro_choca_1		;c3a3
	call quita_energia		;c3a5   ; le quita al jugador el dano de la cosa
	call marcha		;c3a8   ; la velocidad, de tres maneras
	add a,007h		;c3ab   ; 7, 8 o 9: el coche retrocede
	call guion_coche		;c3ad   ; pone el guion A al coche
	ld a,008h		;c3b0   ; el sonido 8
	ld (0a942h),a		;c3b2   ; guarda el sonido que toca al acabar la vuelta
muro_choca_1:
	call golpea_torreta		;c3b5   ; si toca a la torreta suelta, la manda dando vueltas
	ret			;c3b8
es_mina:		; 6: la mina. Al chocar tambien se gasta ella
	call enciende_flecha		;c3b9   ; enciende la flecha del lado por donde viene, si aun no se ve
	call prepara_choque		;c3bc   ; prepara la caja de la cosa IX
	call le_dan		;c3bf   ; si le dan, le quita aguante
	jr c,es_mina_2		;c3c2
	call toca_coche		;c3c4   ; mira si el coche toca la caja preparada, pieza a pieza
	jr nc,es_mina_1		;c3c7
	call quita_energia		;c3c9   ; le quita al jugador el dano de la cosa
	call quita_aguante		;c3cc   ; se gasta ella
es_mina_1:
	call golpea_torreta		;c3cf   ; si toca a la torreta suelta, la manda dando vueltas
es_mina_2:
	ret			;c3d2
enciende_flecha:		; Enciende la flecha del lado por donde viene, si aun no se ve
	ld l,(ix+001h)		;c3d3   ; su x, byte bajo
	ld h,(ix+002h)		;c3d6   ; su x, byte alto
	ld de,(0a943h)		;c3d9   ; por donde va el recorrido, en puntos
	or a			;c3dd
	sbc hl,de		;c3de
	ld a,h			;c3e0
	or a			;c3e1
	jr z,flecha_izquierda_1		;c3e2   ; ya se ve
	bit 7,a		;c3e4
	jr nz,flecha_izquierda		;c3e6   ; por detras
	call flecha_derecha		;c3e8   ; por delante
	jr flecha_izquierda_1		;c3eb
flecha_izquierda:
	call flecha_izq		;c3ed   ; enciende la de la izquierda
flecha_izquierda_1:
	ret			;c3f0
se_quita:		; 0x11: se destruye sola
	call destruye		;c3f1   ; la cuenta y le pone el guion de explotar
	ret			;c3f4
tira_1:		; 0x12: una bala abajo y a la izquierda
	ld a,019h		;c3f5   ; la bala que baja a la izquierda
	call tira		;c3f7   ; crea la formacion A donde esta la cosa IX
	ret			;c3fa
tira_2:		; 0x13: una hacia abajo
	ld a,01ah		;c3fb   ; la que cae recta
	call tira		;c3fd   ; crea la formacion A donde esta la cosa IX
	ret			;c400
tira_3:		; 0x14: una abajo y a la derecha
	ld a,01bh		;c401   ; la que baja a la derecha
	call tira		;c403   ; crea la formacion A donde esta la cosa IX
	ret			;c406
tira_tres:		; 0x15: las tres
	call tira_1		;c407   ; 0x12
	call tira_2		;c40a   ; 0x13
	call tira_3		;c40d   ; 0x14
	ret			;c410
tira_llama:		; 0x16: el fuego o el cohete
	ld a,01ch		;c411   ; el fuego
	call tira		;c413   ; crea la formacion A donde esta la cosa IX
	ret			;c416
tira_bomba:		; 0x17: una bomba
	ld a,01dh		;c417   ; la bomba
	call tira		;c419   ; crea la formacion A donde esta la cosa IX
	ret			;c41c
tira_0x78:		; 0x18: la formacion 0x78, que no existe: hay 72. Ninguna clase la usa
	ld a,078h		;c41d   ; la formacion 0x78, que no existe
	call tira		;c41f   ; crea la formacion A donde esta la cosa IX
	ret			;c422
tira:		; Crea la formacion A donde esta la cosa IX
	ld e,(ix+001h)		;c423   ; su x, byte bajo
	ld d,(ix+002h)		;c426   ; su x, byte alto
	ld c,(ix+003h)		;c429   ; su altura
	ld b,000h		;c42c
	call pon_formacion		;c42e   ; donde esta la cosa
	ld a,006h		;c431   ; el sonido 6
	call suena		;c433   ; pide el efecto A
	ret			;c436
fin_zona:		; 0x19: el final de la zona
	call ha_llegado		;c437   ; con acarreo, la cosa IX esta en los 15 primeros puntos de la ventana
	jr nc,fin_zona_1		;c43a   ; aun no ha llegado al borde izquierdo
	call destruye		;c43c   ; para que no se repita
	ld hl,0a929h		;c43f   ; la zona: 0 o 1
	inc (hl)			;c442   ; la zona siguiente
	ld hl,00000h		;c443   ; desde el principio
	ld (0a92ah),hl		;c446   ; guarda el punto del recorrido donde se empieza
	call busca_zona		;c449   ; donde estan el fondo y la lista de la zona
	call prepara_zona		;c44c   ; vacia las fichas y coloca el coche en el punto de salida
	call rotulo_empieza		;c44f   ; FASE, ZONA y VIDAS, y espera una tecla
fin_zona_1:
	ret			;c452
fija_salida:		; 0x1B: desde aqui se sale si se pierde una vida
	call ha_llegado		;c453   ; con acarreo, la cosa IX esta en los 15 primeros puntos de la ventana
	jr nc,fija_salida_1		;c456   ; aun no
	call destruye		;c458   ; la cuenta y le pone el guion de explotar
	ld hl,(0a943h)		;c45b   ; lo recorrido
	ld (0a92ah),hl		;c45e   ; guarda el punto del recorrido donde se empieza
fija_salida_1:
	ret			;c461
fin_fase:		; 0x1A: el final de la fase
	call ha_llegado		;c462   ; con acarreo, la cosa IX esta en los 15 primeros puntos de la ventana
	jr nc,fin_fase_1		;c465   ; aun no
	call destruye		;c467   ; la cuenta y le pone el guion de explotar
	call rotulo_completa		;c46a   ; FASE n COMPLETA
	ld hl,0a928h		;c46d   ; la fase: 0, 1 o 2
	inc (hl)			;c470   ; la fase siguiente
	ld hl,0a929h		;c471   ; la zona: 0 o 1
	ld (hl),000h		;c474   ; la primera zona
	ld hl,00000h		;c476
	ld (0a92ah),hl		;c479   ; guarda el punto del recorrido donde se empieza
	call busca_zona		;c47c   ; donde estan el fondo y la lista de la zona
	ld hl,0a923h		;c47f   ; 1: la interrupcion atiende los avisos y las luces
	ld (hl),000h		;c482   ; la interrupcion, solo con el sonido
	call repaso		;c484   ; las once hojas
	ld a,(0a928h)		;c487   ; la fase: 0, 1 o 2
	cp 003h		;c48a   ; era la tercera?
	jr nc,mision_cumplida		;c48c   ; si
	call prepara_fase		;c48e   ; si no, a la siguiente
	call rotulo_empieza		;c491   ; FASE, ZONA y VIDAS, y espera una tecla
fin_fase_1:
	ret			;c494
mision_cumplida:		; El final del juego
	call pantalla_negra		;c495   ; la ventana en negro y el lienzo vacio
	ld a,020h		;c498   ; el texto del final
	call busca_aviso		;c49a   ; HL = el aviso A
	call escribe		;c49d   ; escribe los textos de HL hasta un 0
	call ensena_lienzo		;c4a0   ; lleva el lienzo a la ventana
	ld a,064h		;c4a3   ; cien cuadros
	call espera_cuadros		;c4a5   ; espera A cuadros
	call espera_tecla		;c4a8   ; y una tecla
	jp programa		;c4ab   ; al menu
ha_llegado:		; Con acarreo, la cosa IX esta en los 15 primeros puntos de la ventana
	ld l,(ix+001h)		;c4ae   ; su x, byte bajo
	ld h,(ix+002h)		;c4b1   ; su x, byte alto
	ld de,(0a943h)		;c4b4   ; por donde va el recorrido, en puntos
	or a			;c4b8
	sbc hl,de		;c4b9   ; lo que le falta
	ld a,h			;c4bb
	or a			;c4bc
	jr nz,ha_llegado_1		;c4bd   ; mas de 256 puntos
	ld a,l			;c4bf
	cp 00fh		;c4c0   ; menos de 15?
ha_llegado_1:
	ret			;c4c2
prepara_choque:		; Prepara la caja de la cosa IX
	ld a,(ix+000h)		;c4c3   ; su figura; 0, hueco libre
	call busca_caja		;c4c6   ; la de su figura
	call caja_del_que_mira		;c4c9   ; prepara la caja del que mira
	ret			;c4cc
quita_energia:		; Le quita al jugador el dano de la cosa
	ld l,(ix+00ah)		;c4cd   ; el dano que hace
	ld a,(0a939h)		;c4d0   ; y el jugador, la suya
	sub l			;c4d3
	ld (0a939h),a		;c4d4   ; guarda la energia: 0 a 255
	jr nc,quita_energia_1		;c4d7   ; le queda algo
	xor a			;c4d9   ; por debajo de 0 no baja
	ld (0a939h),a		;c4da   ; guarda la energia: 0 a 255
quita_energia_1:
	ret			;c4dd
le_dan:		; Si le dan, le quita aguante: uno las balas y dos la bola
	call le_da_un_tiro		;c4de   ; mira si algun tiro toca la caja preparada
	jr nc,le_dan_2		;c4e1   ; no le han dado
	ld a,(0a955h)		;c4e3   ; la figura del ultimo tiro que ha dado
	cp 033h		;c4e6   ; la bola
	jr nz,le_dan_1		;c4e8
	call quita_aguante		;c4ea   ; la bola quita dos
	jr c,le_dan_2		;c4ed
le_dan_1:
	call quita_aguante		;c4ef   ; y la bala, uno
le_dan_2:
	ret			;c4f2
golpea_torreta:		; Si toca a la torreta suelta, la manda dando vueltas
	call toca_torreta		;c4f3   ; la torreta toca la caja?
	jr nc,golpea_torreta_2		;c4f6   ; no la toca
	ld a,(0a947h)		;c4f8   ; 1: la torreta va suelta
	or a			;c4fb
	scf			;c4fc
	jr z,golpea_torreta_2		;c4fd   ; en el coche no pasa nada
	ld l,(ix+001h)		;c4ff   ; su x, byte bajo
	ld h,(ix+002h)		;c502   ; su x, byte alto
	ld de,(0a943h)		;c505   ; por donde va el recorrido, en puntos
	and a			;c509
	sbc hl,de		;c50a   ; a que lado de la x 100
	ld a,l			;c50c
	cp 064h		;c50d
	ld a,01fh		;c50f   ; el guion 0x1F: hacia la izquierda, dando vueltas
	jr c,golpea_torreta_1		;c511
	ld a,020h		;c513   ; el 0x20: hacia la izquierda, sube y cae
golpea_torreta_1:
	call guion_torreta		;c515   ; pone el guion A a la torreta
	ld a,001h		;c518
	ld (0a947h),a		;c51a   ; guarda 1: la torreta va suelta
	scf			;c51d   ; con acarreo: la ha golpeado
golpea_torreta_2:
	ret			;c51e
quita_formacion:		; Destruye todas las que salieron con ella
	push ix		;c51f
	ld c,(ix+00dh)		;c521   ; la formacion
	ld ix,0a988h		;c524   ; las fichas de las cosas: 20 de 14 bytes
	ld b,014h		;c528   ; veinte fichas
quita_formacion_1:
	push bc			;c52a
	ld a,(ix+000h)		;c52b   ; su figura; 0, hueco libre
	or a			;c52e
	jr z,quita_formacion_2		;c52f   ; libre
	ld a,(ix+00dh)		;c531   ; la formacion con que salio
	cp c			;c534
	jr nz,quita_formacion_2		;c535   ; vino con otra
	call destruye		;c537   ; la cuenta y le pone el guion de explotar
quita_formacion_2:
	ld bc,0000eh		;c53a   ; la siguiente
	add ix,bc		;c53d
	pop bc			;c53f
	djnz quita_formacion_1		;c540
	pop ix		;c542
	ret			;c544
ultimo_formacion:		; IX = la ultima ficha viva de la misma formacion
	ld c,(ix+00dh)		;c545   ; la formacion con que salio
	ld ix,0aaa0h		;c548   ; se empieza por el final
	ld de,0000eh		;c54c
	ld b,014h		;c54f
ultimo_formacion_1:
	call ix_menos_de		;c551   ; la de antes
	ld a,(ix+000h)		;c554   ; su figura; 0, hueco libre
	or a			;c557
	jr z,ultimo_formacion_2		;c558   ; libre
	ld a,(ix+00dh)		;c55a   ; la formacion con que salio
	cp c			;c55d
	jr z,ultimo_formacion_3		;c55e   ; es esta
ultimo_formacion_2:
	djnz ultimo_formacion_1		;c560
ultimo_formacion_3:
	ret			;c562
quita_aguante:		; Un punto menos de aguante; con acarreo, destruida
	ld a,(ix+009h)		;c563   ; su aguante, o que premio es
	or a			;c566
	jr z,quita_aguante_1		;c567   ; ya no le quedaba
	dec a			;c569
	ld (ix+009h),a		;c56a   ; su aguante, o que premio es
	and a			;c56d
	jr nz,quita_aguante_1		;c56e   ; aun le queda
	call destruye		;c570   ; la cuenta y le pone el guion de explotar
	scf			;c573   ; con acarreo: destruida
quita_aguante_1:
	ret			;c574
destruye:		; La cuenta y le pone el guion de explotar; con acarreo, si se podia
	inc (ix+008h)		;c575   ; tiene guion para explotar?
	dec (ix+008h)		;c578   ; el guion de cuando la destruyen
	jr z,destruye_1		;c57b   ; no: es indestructible
	push af			;c57d
	ld (ix+00bh),000h		;c57e   ; ya no hace nada
	ld (ix+00ch),000h		;c582   ; su segunda conducta
	ld a,015h		;c586   ; el sonido 0x15
	ld (0a942h),a		;c588   ; guarda el sonido que toca al acabar la vuelta
	ld a,(ix+000h)		;c58b   ; su figura; 0, hueco libre
	call cuenta_destruido		;c58e   ; para el repaso
	ld a,(ix+008h)		;c591   ; el guion de cuando la destruyen
	call pon_guion		;c594   ; pone el guion A a la ficha IX
	ld (ix+008h),000h		;c597   ; y ya no se la puede destruir mas
	pop af			;c59b
	scf			;c59c
destruye_1:
	ret			;c59d
suma_combustible:		; Suma A al combustible, hasta 63
	ld d,03fh		;c59e   ; hasta 63
	ld hl,0a93ah		;c5a0   ; el combustible: 0 a 63
	jr suma_hasta		;c5a3
suma_energia:		; Suma A a la energia, hasta 255
	ld d,0ffh		;c5a5   ; hasta 255
	ld hl,0a939h		;c5a7   ; la energia: 0 a 255
	jr suma_hasta		;c5aa
suma_balas:		; Suma A a las balas, hasta 127
	ld d,07fh		;c5ac   ; hasta 127
	ld hl,0a941h		;c5ae   ; las balas: 0 a 127
	jr suma_hasta		;c5b1
suma_granadas:		; Suma A a las granadas, hasta 127
	ld d,07fh		;c5b3   ; hasta 127
	ld hl,0a93fh		;c5b5   ; las granadas
	jr suma_hasta		;c5b8
suma_hasta:		; (HL) = (HL) + A, sin pasar de D
	add a,(hl)			;c5ba
	jr c,suma_hasta_1		;c5bb   ; se pasa de 255
	cp d			;c5bd   ; se pasa del maximo?
	jr c,suma_hasta_2		;c5be
suma_hasta_1:
	ld a,d			;c5c0   ; el maximo
suma_hasta_2:
	ld (hl),a			;c5c1
	ret			;c5c2
suma_puntos:		; Suma DE a los puntos, que no pasan de 65.000 (650.000)
	ld hl,(0a930h)		;c5c3   ; los puntos, de diez en diez
	add hl,de			;c5c6
	ld bc,0fde8h		;c5c7   ; 65.000, que son 650.000
	and a			;c5ca
	sbc hl,bc		;c5cb
	jr nc,suma_vida_fin		;c5cd   ; no caben: no se suman
	ld hl,(0a930h)		;c5cf   ; los puntos, de diez en diez
	add hl,de			;c5d2
	ld (0a930h),hl		;c5d3   ; guarda los puntos, de diez en diez
	ld hl,(0a932h)		;c5d6   ; la misma cuenta para la vida extra; siempre vale lo mismo que la otra
	add hl,de			;c5d9
	ld (0a932h),hl		;c5da   ; guarda los puntos que cuentan para la vida extra
	ld bc,0fde8h		;c5dd
	and a			;c5e0
	sbc hl,bc		;c5e1
	ccf			;c5e3
	jr nc,suma_vida_fin		;c5e4   ; aun no llega a 650.000
	ld (0a932h),hl		;c5e6   ; guarda los puntos que cuentan para la vida extra
suma_vida:		; Una vida mas, hasta 9
	ld a,(0a938h)		;c5e9   ; las vidas
	cp 009h		;c5ec   ; nueve como mucho
	jr nc,suma_vida_fin		;c5ee   ; ya las tiene
	inc a			;c5f0
	ld (0a938h),a		;c5f1   ; guarda las vidas
	scf			;c5f4
suma_vida_fin:
	ret			;c5f5
game_over_nada:		; Nada
	ret			;c5f6

; ----------------------------------------------------------------------
; ===== LOS ROTULOS Y LOS AVISOS =====
; ----------------------------------------------------------------------
rotulo_completa:		; FASE n COMPLETA
	call pantalla_negra		;c5f7   ; la ventana en negro y el lienzo vacio
	call rotulo_fase		;c5fa   ; escribe FASE y su numero
	call escribe_completa		;c5fd   ; escribe COMPLETA
	jr rotulo_vidas		;c600
rotulo_empieza:		; FASE, ZONA y VIDAS, y espera una tecla
	call pantalla_negra		;c602   ; la ventana en negro y el lienzo vacio
	call rotulo_fase		;c605   ; escribe FASE y su numero
	call rotulo_zona		;c608   ; escribe ZONA y su numero
rotulo_vidas:
	ld hl,0acb2h		;c60b   ; VIDAS
	call escribe		;c60e   ; escribe los textos de HL hasta un 0
	ld a,(0a938h)		;c611   ; las vidas
	add a,030h		;c614   ; a letra
	ld (0acbch),a		;c616   ; guarda la cifra que se escribe detras de VIDAS, FASE y ZONA
	call escribe		;c619   ; escribe los textos de HL hasta un 0
	call ensena_lienzo		;c61c   ; lleva el lienzo a la ventana
	ld a,001h		;c61f   ; el sonido 1
	call suena		;c621   ; pide el efecto A
	call espera_segundo		;c624   ; espera 50 cuadros
	call espera_tecla		;c627   ; espera una tecla
	call ventana_clara		;c62a   ; los colores de la ventana
	ret			;c62d
rotulo_fase:		; Escribe FASE y su numero
	ld hl,0ac9ch		;c62e   ; FASE
	call escribe		;c631   ; escribe los textos de HL hasta un 0
	ld a,(0a928h)		;c634   ; la fase: 0, 1 o 2
	add a,031h		;c637   ; de 1 a 3
	ld hl,0acbch		;c639   ; la cifra que se escribe detras de VIDAS, FASE y ZONA
	ld (hl),a			;c63c
	call escribe		;c63d   ; escribe los textos de HL hasta un 0
	ret			;c640
rotulo_zona:		; Escribe ZONA y su numero
	ld hl,0ac92h		;c641   ; ZONA
	call escribe		;c644   ; escribe los textos de HL hasta un 0
	ld a,(0a929h)		;c647   ; la zona: 0 o 1
	add a,031h		;c64a   ; 1 o 2
	ld hl,0acbch		;c64c   ; la cifra que se escribe detras de VIDAS, FASE y ZONA
	ld (hl),a			;c64f
	call escribe		;c650   ; escribe los textos de HL hasta un 0
	ret			;c653
escribe_completa:		; Escribe COMPLETA
	ld hl,0aca6h		;c654   ; COMPLETA
	call escribe		;c657   ; escribe los textos de HL hasta un 0
	ret			;c65a
cuenta_destruido:		; Uno mas del tipo de la figura A
	push hl			;c65b
	call busca_tipo		;c65c   ; HL = de que tipo es la figura A
	ld a,(hl)			;c65f   ; su tipo
	ld hl,0aaa0h		;c660   ; lo destruido de cada tipo
	call hl_mas_a		;c663   ; su cuenta
	inc (hl)			;c666   ; uno mas
	jr nz,cuenta_destruido_1		;c667
	dec (hl)			;c669   ; en 255 se queda
cuenta_destruido_1:
	pop hl			;c66a
	ret			;c66b
busca_tipo:		; HL = de que tipo es la figura A
	ld hl,0aac8h		;c66c   ; de que tipo es cada figura
	call hl_mas_a		;c66f   ; HL = HL + A
	ret			;c672
prepara_interrupcion:		; La pila debajo del juego y un jp a 0xC68A en 0x0038
	di			;c673
	pop hl			;c674   ; los dos regresos
	pop de			;c675
	ld sp,05eech		;c676   ; la pila, debajo del juego
	push de			;c679
	push hl			;c67a
	im 1		;c67b   ; siempre a 0x0038
	ld a,0c3h		;c67d   ; un jp
	ld (00038h),a		;c67f   ; guarda el salto de la interrupcion
	ld hl,interrupcion		;c682
	ld (00039h),hl		;c685   ; guarda la direccion de la interrupcion
	ei			;c688
	ret			;c689
interrupcion:		; Cada cuadro: el sonido, los avisos y las luces
	di			;c68a
	push af			;c68b
	in a,(099h)		;c68c   ; el estado del VDP
	and a			;c68e
	jp p,interrupcion_2		;c68f   ; no ha sido el
	push bc			;c692
	push de			;c693
	push hl			;c694
	push ix		;c695
	push iy		;c697
	ld a,(0a922h)		;c699   ; los cuadros: lo sube la interrupcion
	inc a			;c69c   ; un cuadro mas
	ld (0a922h),a		;c69d   ; guarda los cuadros: lo sube la interrupcion
	call toca		;c6a0   ; lo que toca cada interrupcion
	ld a,(0a923h)		;c6a3   ; 1: la interrupcion atiende los avisos y las luces
	or a			;c6a6
	jr z,interrupcion_1		;c6a7   ; ahora no se ensena nada
	call parpadean_flechas		;c6a9   ; las flechas
	call pasa_aviso		;c6ac   ; el aviso
interrupcion_1:
	pop iy		;c6af
	pop ix		;c6b1
	pop hl			;c6b3
	pop de			;c6b4
	pop bc			;c6b5
interrupcion_2:
	pop af			;c6b6
	ei			;c6b7
	ret			;c6b8

; ----------------------------------------------------------------------
; DATOS var_avisos: Las variables de los avisos y de las flechas
;   0xc6b9..0xc6c1  (8 bytes)
DATA_var_avisos:
	defb 000h,000h,000h,0beh,0c6h,000h,001h,001h	; c6b9  ........

; ======================================================================
; CODIGO 0xc6c1..0xc8ae  (493 bytes)
; ======================================================================


calla_avisos:		; Deja los avisos y las flechas en su sitio
	ld hl,0c6beh		;c6c1   ; un 0: un aviso vacio
	ld (0c6bch),hl		;c6c4   ; guarda por donde va el aviso
	ld a,001h		;c6c7
	ld (0c6c0h),a		;c6c9   ; guarda lo que le queda encendida a la luz de la izquierda
	ld (0c6bfh),a		;c6cc   ; guarda lo que le queda encendida a la luz de la derecha
	ret			;c6cf
flecha_derecha:		; Enciende la flecha de la derecha 64 cuadros
	ld a,(0c6bfh)		;c6d0   ; lo que le queda encendida a la luz de la derecha
	or a			;c6d3
	jr nz,flecha_derecha_1		;c6d4   ; ya esta encendida
	ld a,040h		;c6d6   ; 64 cuadros
	ld (0c6bfh),a		;c6d8   ; guarda lo que le queda encendida a la luz de la derecha
flecha_derecha_1:
	ret			;c6db
flecha_izq:		; Enciende la de la izquierda
	ld a,(0c6c0h)		;c6dc   ; lo que le queda encendida a la luz de la izquierda
	or a			;c6df
	jr nz,flecha_izq_1		;c6e0   ; ya esta encendida
	ld a,040h		;c6e2   ; 64 cuadros
	ld (0c6c0h),a		;c6e4   ; guarda lo que le queda encendida a la luz de la izquierda
flecha_izq_1:
	ret			;c6e7
pon_aviso:		; Pone el aviso HL, si no hay otro
	ld a,(0c6bbh)		;c6e8   ; 1: hay un aviso pasando
	or a			;c6eb
	jr nz,pon_aviso_1		;c6ec   ; ya hay otro
	ld a,001h		;c6ee
	ld (0c6bbh),a		;c6f0   ; guarda 1: hay un aviso pasando
	ld de,0ffffh		;c6f3   ; que la interrupcion no lo toque mientras cambia el puntero
	ld (0c6b9h),de		;c6f6   ; guarda los cuadros que faltan para seguir con el aviso
	ld (0c6bch),hl		;c6fa   ; guarda por donde va el aviso
	ld de,00000h		;c6fd   ; ya puede empezar
	ld (0c6b9h),de		;c700   ; guarda los cuadros que faltan para seguir con el aviso
pon_aviso_1:
	ret			;c704
parpadean_flechas:		; Las dos flechas
	ld a,(0c6bfh)		;c705   ; lo que le queda encendida a la luz de la derecha
	or a			;c708
	jr z,parpadean_flechas_1		;c709
	dec a			;c70b   ; un cuadro menos
	ld (0c6bfh),a		;c70c   ; guarda lo que le queda encendida a la luz de la derecha
	ld hl,059d9h		;c70f   ; fila 14, columna 25
	call parpadea		;c712   ; cada ocho cuadros, rojo o blanco
parpadean_flechas_1:
	ld a,(0c6c0h)		;c715   ; lo que le queda encendida a la luz de la izquierda
	or a			;c718
	jr z,parpadean_flechas_2		;c719
	dec a			;c71b   ; un cuadro menos
	ld (0c6c0h),a		;c71c   ; guarda lo que le queda encendida a la luz de la izquierda
	ld hl,059c2h		;c71f   ; fila 14, columna 2
	call parpadea		;c722   ; cada ocho cuadros, rojo o blanco
parpadean_flechas_2:
	ret			;c725
parpadea:		; Cada ocho cuadros, rojo o blanco
	ld e,a			;c726
	and 007h		;c727   ; cada ocho cuadros
	jr nz,parpadea_2		;c729
	ld a,e			;c72b
	and 008h		;c72c   ; rojo o blanco, por turnos
	ld a,002h		;c72e   ; rojo
	jr z,parpadea_1		;c730
	ld a,007h		;c732   ; blanco
parpadea_1:
	ld b,005h		;c734   ; cinco casillas
	call pon_colores		;c736   ; B casillas de color A desde HL, contando como en el Spectrum
parpadea_2:
	ret			;c739
pasa_aviso:		; El aviso, letra a letra
	ld a,(0c6bbh)		;c73a   ; 1: hay un aviso pasando
	or a			;c73d
	jr z,aviso_fin		;c73e   ; no hay aviso
	ld hl,(0c6bch)		;c740   ; por donde va el aviso
	ld a,(hl)			;c743   ; lo que toca
	or a			;c744
	jr nz,aviso_sigue		;c745   ; no es el final
	call limpia_aviso		;c747   ; saca el aviso con diez espacios
	xor a			;c74a
	ld (0c6bbh),a		;c74b   ; guarda 1: hay un aviso pasando
	jr aviso_fin		;c74e
aviso_sigue:
	ld de,(0c6b9h)		;c750   ; los cuadros que faltan para seguir con el aviso
	ld a,d			;c754
	or e			;c755
	jr z,aviso_letra		;c756   ; ya puede salir otra letra
	dec de			;c758   ; un cuadro menos
	ld (0c6b9h),de		;c759   ; guarda los cuadros que faltan para seguir con el aviso
	jr aviso_guarda		;c75d
aviso_letra:
	ld a,(hl)			;c75f
	inc hl			;c760
	cp 003h		;c761   ; el codigo 3: esperar
	jr nz,aviso_codigo_4		;c763
	ld a,(hl)			;c765   ; cuantos segundos
	inc hl			;c766
	push hl			;c767
	ld l,a			;c768
	ld h,000h		;c769
	add hl,hl			;c76b   ; por dos
	push hl			;c76c
	add hl,hl			;c76d
	add hl,hl			;c76e
	add hl,hl			;c76f   ; por 16
	push hl			;c770
	add hl,hl			;c771   ; por 32
	pop de			;c772
	add hl,de			;c773
	pop de			;c774
	add hl,de			;c775   ; 50 cuadros por segundo
	ex de,hl			;c776
	pop hl			;c777
	ld (0c6b9h),de		;c778   ; guarda los cuadros que faltan para seguir con el aviso
	jr aviso_guarda		;c77c
aviso_codigo_4:
	cp 004h		;c77e   ; el codigo 4
	jr nz,aviso_codigo_c		;c780
	inc hl			;c782   ; se salta su numero y no hace nada
	jr aviso_guarda		;c783
aviso_codigo_c:
	cp 00ch		;c785   ; el codigo 0x0C: limpiar
	jr nz,aviso_pon_letra		;c787
	call limpia_aviso		;c789   ; saca el aviso con diez espacios
	jr aviso_guarda		;c78c
aviso_pon_letra:
	call entra_letra		;c78e   ; corre el rotulo una casilla a la izquierda y pone la letra A
	ld de,00003h		;c791   ; tres cuadros hasta la siguiente
	ld (0c6b9h),de		;c794   ; guarda los cuadros que faltan para seguir con el aviso
aviso_guarda:
	ld (0c6bch),hl		;c798   ; guarda por donde va el aviso
aviso_fin:
	ret			;c79b
limpia_aviso:		; Saca el aviso con diez espacios
	push af			;c79c
	push bc			;c79d
	ld b,00ah		;c79e   ; diez casillas
	ld a,020h		;c7a0   ; espacios
limpia_aviso_1:
	call entra_letra		;c7a2   ; corre el rotulo una casilla a la izquierda y pone la letra A
	djnz limpia_aviso_1		;c7a5
	pop bc			;c7a7
	pop af			;c7a8
	ret			;c7a9
entra_letra:		; Corre el rotulo una casilla a la izquierda y pone la letra A
	push af			;c7aa
	push bc			;c7ab
	push de			;c7ac
	push hl			;c7ad
	cp 020h		;c7ae
	jr z,entra_letra_1		;c7b0
	sub 040h		;c7b2   ; las letras empiezan en la @
	jr c,entra_letra_1		;c7b4   ; las cifras y los signos no tienen dibujo
	cp 01ch		;c7b6   ; hasta la [
	jr c,entra_letra_2		;c7b8
entra_letra_1:
	ld a,000h		;c7ba   ; un espacio
entra_letra_2:
	ld l,a			;c7bc
	ld h,000h		;c7bd
	add hl,hl			;c7bf   ; por 14
	push hl			;c7c0
	add hl,hl			;c7c1
	push hl			;c7c2
	add hl,hl			;c7c3
	pop de			;c7c4
	add hl,de			;c7c5
	pop de			;c7c6
	add hl,de			;c7c7
	ld de,0ad66h		;c7c8
	add hl,de			;c7cb
	ld de,01489h		;c7cc   ; fila 20, columna 17, linea 1
	ld b,00eh		;c7cf   ; catorce lineas
entra_linea:
	push bc			;c7d1
	push de			;c7d2
	push hl			;c7d3
	ld b,009h		;c7d4   ; nueve casillas
	ld h,d			;c7d6
	ld l,e			;c7d7
	ld de,00008h		;c7d8
entra_casilla:
	add hl,de			;c7db   ; la de la derecha
	push hl			;c7dc
	call vram_lee_hl		;c7dd   ; prepara la VRAM para leer en HL
	in a,(098h)		;c7e0   ; lee de la VRAM
	ex de,hl			;c7e2   ; dos cambios que no hacen nada: tiempo para el VDP
	ex de,hl			;c7e3
	or a			;c7e4
	sbc hl,de		;c7e5   ; y la de antes
	call vram_escribe_hl		;c7e7   ; prepara la VRAM para escribir en HL
	nop			;c7ea
	nop			;c7eb
	out (098h),a		;c7ec   ; la corre a la izquierda
	pop hl			;c7ee
	djnz entra_casilla		;c7ef
	call vram_escribe_hl		;c7f1   ; prepara la VRAM para escribir en HL
	pop hl			;c7f4
	ld a,(hl)			;c7f5   ; la linea nueva de la letra, en la ultima
	inc hl			;c7f6
	nop			;c7f7
	nop			;c7f8
	out (098h),a		;c7f9   ; a la VRAM
	pop de			;c7fb
	call baja_linea		;c7fc   ; DE, una linea mas abajo en la VRAM
	pop bc			;c7ff
	djnz entra_linea		;c800
	pop hl			;c802
	pop de			;c803
	pop bc			;c804
	pop af			;c805
	ret			;c806
baja_linea:		; DE, una linea mas abajo en la VRAM
	inc e			;c807   ; la linea siguiente
	ld a,e			;c808
	and 007h		;c809   ; aun en la misma casilla
	ret nz			;c80b
	ld a,e			;c80c
	sub 008h		;c80d   ; al principio de la casilla
	ld e,a			;c80f
	inc d			;c810   ; y una fila mas abajo
	ret			;c811
pinta_municion:		; Pinta en el salpicadero la municion que lleva la torreta
	ld a,(0a940h)		;c812   ; la municion de la torreta: 0, balas; 1, bolas que hacen el doble de dano
	ld hl,0b0b8h		;c815   ; el dibujo de las balas
	or a			;c818
	jr z,pinta_icono		;c819
	ld hl,0b0d0h		;c81b   ; el de las bolas
pinta_icono:
	ld de,01412h		;c81e   ; fila 20, columna 2, linea 2
	ld b,008h		;c821   ; ocho lineas
	ld c,003h		;c823   ; tres casillas
pinta_recuadro:		; Copia B lineas de C casillas a la VRAM
	push bc			;c825
	push de			;c826
pinta_recuadro_casilla:
	di			;c827
	call vram_escribe_de		;c828   ; prepara la VRAM para escribir en DE
	ld a,(hl)			;c82b
	out (098h),a		;c82c   ; a la VRAM
	inc hl			;c82e
	ld a,e			;c82f
	add a,008h		;c830   ; la casilla de al lado
	ld e,a			;c832
	ld a,d			;c833
	adc a,000h		;c834
	ld d,a			;c836
	dec c			;c837
	jr nz,pinta_recuadro_casilla		;c838
	pop de			;c83a
	call baja_linea		;c83b   ; la linea de abajo
	pop bc			;c83e
	djnz pinta_recuadro		;c83f
	ei			;c841
	ret			;c842
pinta_balas:		; El deposito de las balas
	ld a,(0a941h)		;c843   ; las balas: 0 a 127
	srl a		;c846   ; de 0 a 63, como el combustible
	ld de,00f8dh		;c848   ; fila 15, columna 17, linea 5
	jr pinta_deposito		;c84b   ; pinta un deposito con el nivel A / 4
pinta_combustible:		; El del combustible
	ld a,(0a93ah)		;c84d   ; el combustible: 0 a 63
	ld de,00fadh		;c850   ; fila 15, columna 21, linea 5
	jr pinta_deposito		;c853   ; pinta un deposito con el nivel A / 4
pinta_deposito:		; Pinta un deposito con el nivel A / 4
	srl a		;c855   ; de 0 a 15
	srl a		;c857
	and 00fh		;c859
	ld c,a			;c85b
	ld a,010h		;c85c   ; cuanto mas vacio, mas arriba empieza en el dibujo
	sub c			;c85e
	add a,a			;c85f
	ld c,a			;c860
	ld b,000h		;c861
	ld hl,0b0e8h		;c863
	add hl,bc			;c866
	ld b,015h		;c867   ; 21 lineas
	ld c,002h		;c869   ; dos casillas
	jp pinta_recuadro		;c86b   ; copia B lineas de C casillas a la VRAM
a_casilla:		; Copia ocho bytes de DE a la casilla HL de la VRAM
	push af			;c86e
	push bc			;c86f
	push de			;c870
	push hl			;c871
	ld b,008h		;c872   ; ocho lineas
	di			;c874
a_casilla_1:
	call vram_escribe_hl		;c875   ; prepara la VRAM para escribir en HL
	ld a,(de)			;c878
	out (098h),a		;c879   ; a la VRAM
	inc de			;c87b
	call baja_linea_hl		;c87c   ; HL, una linea mas abajo en la VRAM
	djnz a_casilla_1		;c87f
	ei			;c881
	pop hl			;c882
	ld de,00008h		;c883   ; la casilla de al lado
	add hl,de			;c886
	pop de			;c887
	pop bc			;c888
	pop af			;c889
	ret			;c88a
baja_linea_hl:		; HL, una linea mas abajo en la VRAM
	inc l			;c88b   ; la linea siguiente
	ld a,l			;c88c
	and 007h		;c88d
	ret nz			;c88f
	ld a,l			;c890
	sub 008h		;c891   ; al principio de la casilla
	ld l,a			;c893
	inc h			;c894   ; y una fila mas abajo
	ret			;c895
ventana_blanca_brillo:		; Los colores de la ventana: blanco sobre negro
	ld a,047h		;c896   ; con brillo, papel 0 y tinta 7
	jr ventana_colores		;c898   ; pone el color A en la ventana, 11 filas de 30
ventana_clara:		; Los colores de la ventana: negro sobre blanco
	ld a,038h		;c89a   ; papel 7 y tinta 0
ventana_colores:		; Pone el color A en la ventana, 11 filas de 30
	ld hl,05821h		;c89c   ; fila 1, columna 1
	ld c,00bh		;c89f   ; once filas
ventana_colores_1:
	ld b,01eh		;c8a1   ; de treinta casillas
	call pon_colores		;c8a3   ; B casillas de color A desde HL, contando como en el Spectrum
	ld de,00020h		;c8a6   ; la fila siguiente
	add hl,de			;c8a9
	dec c			;c8aa
	jr nz,ventana_colores_1		;c8ab
	ret			;c8ad

; ----------------------------------------------------------------------
; DATOS var_pintor: Lo que mide una columna del dibujo, cuanto se corre y la
;   rutina que toca
;   0xc8ae..0xc8b3  (5 bytes)

; ----------------------------------------------------------------------
; ===== COMO SE PINTA =====
; El juego pinta en un lienzo de 88 lineas en 0xF000 y luego lo ensena entero. Cada pagina de 256 bytes es una columna de casillas: en 0x00-0x57, las 16
; primeras, y en 0x80-0xD7, las otras 16, siempre de abajo arriba. Subir una linea es sumar 1.
; ----------------------------------------------------------------------
DATA_var_pintor:
	defb 000h,000h,000h,000h,000h	; c8ae

; ======================================================================
; CODIGO 0xc8b3..0xc995  (226 bytes)
; ======================================================================


pinta_sin_mascara:		; Pinta un dibujo del fondo
	ld a,000h		;c8b3   ; las rutinas 0 a 7
	jr pinta		;c8b5
pinta_con_mascara:		; Pinta una figura con su mascara
	ld a,001h		;c8b7   ; las rutinas 8 a 15
pinta:
	push hl			;c8b9
	ld hl,0c8b0h		;c8ba   ; los puntos que se corre la figura, y 8 si lleva mascara
	ld (hl),000h		;c8bd
	or a			;c8bf
	jr z,pinta_recorta		;c8c0
	set 3,(hl)		;c8c2   ; el bit 3
pinta_recorta:
	ld a,e			;c8c4
	and 007h		;c8c5   ; los puntos que se corre
	or (hl)			;c8c7
	ld (hl),a			;c8c8
	pop hl			;c8c9
	ld a,d			;c8ca
	inc a			;c8cb
	jr z,pinta_alto		;c8cc   ; x negativa
	dec a			;c8ce
	jp nz,no_se_ve		;c8cf   ; x de 256 o mas: no se ve
pinta_alto:
	ld a,h			;c8d2
	or a			;c8d3
	jp z,no_se_ve		;c8d4
	cp b			;c8d7   ; el alto, el menor de los dos
	jr c,pinta_alto_1		;c8d8
	ld a,b			;c8da
pinta_alto_1:
	ld h,a			;c8db
	srl d		;c8dc   ; entre ocho: la columna
	rr e		;c8de
	srl d		;c8e0
	rr e		;c8e2
	srl d		;c8e4
	rr e		;c8e6
	ld d,e			;c8e8
	ld e,l			;c8e9
	ld l,b			;c8ea
	ld b,h			;c8eb
	ld h,000h		;c8ec
	ld a,(0c8b0h)		;c8ee   ; los puntos que se corre la figura, y 8 si lleva mascara
	bit 3,a		;c8f1
	jr z,pinta_por_arriba		;c8f3
	add hl,hl			;c8f5   ; con mascara, el doble de bytes
pinta_por_arriba:
	ld (0c8aeh),hl		;c8f6   ; guarda bytes de una columna de la figura
	ld a,e			;c8f9
	cp 058h		;c8fa   ; empieza dentro de las 88 lineas
	jr c,pinta_por_abajo		;c8fc
	ld a,b			;c8fe
	add a,e			;c8ff
	jp nc,no_se_ve		;c900   ; toda por debajo
	ld e,000h		;c903   ; desde la linea 0
	inc a			;c905
	ld b,a			;c906   ; las lineas que se ven
	ld l,a			;c907
	ld h,e			;c908
	ld a,(0c8b0h)		;c909   ; lo que se salta del dibujo
	bit 3,a		;c90c
	jr z,pinta_por_arriba_1		;c90e
	add hl,hl			;c910
pinta_por_arriba_1:
	ex de,hl			;c911
	add ix,de		;c912   ; se salta esas lineas
	ex de,hl			;c914
	jr pinta_columnas		;c915
pinta_por_abajo:
	ld a,b			;c917
	add a,e			;c918
	sub 058h		;c919   ; se sale por arriba?
	jr c,pinta_columnas		;c91b
	neg		;c91d   ; lo que sobra
	add a,b			;c91f   ; se le quita
	ld b,a			;c920
pinta_columnas:
	ld a,d			;c921
	cp 020h		;c922   ; menos de 32: dentro
	jr c,pinta_mitad		;c924
	add a,c			;c926   ; columna negativa: las que se ven
	jp nc,no_se_ve		;c927   ; ninguna
	jp z,no_se_ve		;c92a
	ld c,a			;c92d
	ld a,d			;c92e
	neg		;c92f   ; las que se salta
	ld d,000h		;c931
	ld hl,(0c8aeh)		;c933   ; bytes de una columna de la figura
	ex de,hl			;c936
pinta_salta_columnas:
	add ix,de		;c937   ; una columna del dibujo menos
	dec a			;c939
	jr nz,pinta_salta_columnas		;c93a
	ex de,hl			;c93c
	jr pinta_elige		;c93d
pinta_mitad:
	sub 010h		;c93f   ; de la 16 en adelante
	jp c,pinta_elige		;c941
	ld d,a			;c944
	set 7,e		;c945   ; en la otra mitad del lienzo
pinta_elige:
	ld a,d			;c947
	add a,0f0h		;c948   ; la pagina de esa columna
	ld d,a			;c94a
	ld hl,0c995h		;c94b   ; la rutina que corre esos puntos
	ld a,(0c8b0h)		;c94e   ; los puntos que se corre la figura, y 8 si lleva mascara
	and 00fh		;c951
	add a,a			;c953
	add a,l			;c954
	ld l,a			;c955
	ld a,h			;c956
	adc a,000h		;c957
	ld h,a			;c959
	ld a,(hl)			;c95a
	inc hl			;c95b
	ld h,(hl)			;c95c
	ld l,a			;c95d
	ld (0c8b1h),hl		;c95e   ; guarda la rutina que la pinta
pinta_columna:		; Una columna del dibujo
	push bc			;c961
	push de			;c962
	push ix		;c963
	ld (0cad4h),sp		;c965   ; guarda la pila, mientras se usa para copiar
	di			;c969
	ld sp,ix		;c96a   ; la pila lee el dibujo
	ld hl,(0c8b1h)		;c96c   ; la rutina que la pinta
	jp (hl)			;c96f   ; a ella
pinta_columna_sig:
	ld sp,(0cad4h)		;c970   ; la pila, a su sitio
	ei			;c974
	pop ix		;c975
	ld de,(0c8aeh)		;c977   ; bytes de una columna de la figura
	add ix,de		;c97b   ; la columna siguiente del dibujo
	pop de			;c97d
	pop bc			;c97e
	dec c			;c97f
	jr z,pintada		;c980   ; no quedan
	inc d			;c982   ; y la del lienzo
	jr nz,pinta_columna		;c983
	bit 7,e		;c985   ; ya era la otra mitad: fuera de la ventana
	jr nz,pintada		;c987
	ld d,0f0h		;c989   ; de la columna 15 a la 16
	set 7,e		;c98b
	jp pinta_columna		;c98d   ; una columna del dibujo
no_se_ve:
	or a			;c990
	jr pinta_fin		;c991
pintada:
	scf			;c993
pinta_fin:
	ret			;c994

; ----------------------------------------------------------------------
; DATOS tabla_pintores: Las 16 rutinas: ocho sin mascara, que no corren el
;   dibujo, y ocho con ella, de 0 a 7 puntos
;   0xc995..0xc9b5  (32 bytes)
DATA_tabla_pintores:
	defw 0c9b5h,0c9b5h,0c9b5h,0c9b5h,0c9b5h,0c9b5h,0c9b5h,0c9b5h	; c995
	defw 0c9c1h,0c9cch,0c9e2h,0ca00h,0ca7eh,0ca59h,0ca3bh,0ca25h	; c9a5

; ======================================================================
; CODIGO 0xc9b5..0xcad4  (287 bytes)
; ======================================================================


pinta_fondo:		; Sin mascara: copia la columna
	ld hl,00000h		;c9b5
	add hl,sp			;c9b8   ; donde esta el dibujo
	ld c,b			;c9b9
	ld b,000h		;c9ba
	ldir		;c9bc   ; la columna entera
	jp pinta_columna_sig		;c9be
corre_0:		; Con mascara, sin correr
	ld a,(de)			;c9c1
	pop hl			;c9c2   ; L, la tinta; H, la mascara
	and h			;c9c3   ; lo que se deja del fondo
	or l			;c9c4   ; mas la tinta
	ld (de),a			;c9c5
	inc e			;c9c6   ; la linea de arriba
	djnz corre_0		;c9c7
	jp pinta_columna_sig		;c9c9
corre_1:		; Un punto a la derecha
	ld a,b			;c9cc   ; las lineas
	ld ix,lc9d1h		;c9cd   ; a donde vuelve en cada una
L_C9D1:
	ex af,af'			;c9d1
	ld bc,0ff00h		;c9d2   ; lo que se sale por la derecha: mascara y tinta
	pop hl			;c9d5   ; L, la tinta; H, la mascara
	scf			;c9d6   ; por la izquierda entra fondo
	rr h		;c9d7   ; la mascara, un punto
	rr b		;c9d9
	srl l		;c9db   ; la tinta, un punto
	rr c		;c9dd
	jp pon_dos_bytes		;c9df   ; un byte en esta columna y lo que se sale, en la siguiente
corre_2:		; Dos puntos
	ld a,b			;c9e2
	ld ix,lc9e7h		;c9e3   ; a donde vuelve en cada linea
L_C9E7:
	ex af,af'			;c9e7
	ld bc,0ff00h		;c9e8
	pop hl			;c9eb
	scf			;c9ec   ; por la izquierda entra fondo
	rr h		;c9ed   ; la mascara, dos puntos
	rr b		;c9ef
	rr h		;c9f1
	rr b		;c9f3
	srl l		;c9f5   ; la tinta, dos puntos
	rr c		;c9f7
	srl l		;c9f9
	rr c		;c9fb
	jp pon_dos_bytes		;c9fd   ; un byte en esta columna y lo que se sale, en la siguiente
corre_3:		; Tres puntos
	ld a,b			;ca00
	ld ix,lca05h		;ca01   ; a donde vuelve en cada linea
L_CA05:
	ex af,af'			;ca05
	ld bc,0ff00h		;ca06
	pop hl			;ca09
	scf			;ca0a   ; por la izquierda entra fondo
	ld a,h			;ca0b   ; la mascara, tres puntos
	rra			;ca0c
	rr b		;ca0d
	rra			;ca0f
	rr b		;ca10
	rra			;ca12
	rr b		;ca13
	ld h,a			;ca15
	srl l		;ca16   ; la tinta, tres puntos
	rr c		;ca18
	srl l		;ca1a
	rr c		;ca1c
	srl l		;ca1e
	rr c		;ca20
	jp pon_dos_bytes		;ca22   ; un byte en esta columna y lo que se sale, en la siguiente
corre_7:		; Siete: uno a la izquierda
	ld a,b			;ca25
	ld ix,lca2ah		;ca26   ; a donde vuelve en cada linea
L_CA2A:
	ex af,af'			;ca2a
	ld hl,0ff00h		;ca2b   ; lo que se sale por la izquierda
	pop bc			;ca2e   ; C, la tinta; B, la mascara
	scf			;ca2f
	rl b		;ca30   ; la mascara, un punto a la izquierda
	rl h		;ca32
	sla c		;ca34   ; y la tinta
	rl l		;ca36
	jp pon_dos_bytes		;ca38   ; un byte en esta columna y lo que se sale, en la siguiente
corre_6:		; Seis: dos a la izquierda
	ld a,b			;ca3b
	ld ix,lca40h		;ca3c   ; a donde vuelve en cada linea
L_CA40:
	ex af,af'			;ca40
	ld hl,0ff00h		;ca41
	pop bc			;ca44
	scf			;ca45
	rl b		;ca46   ; la mascara, dos puntos
	rl h		;ca48
	rl b		;ca4a
	rl h		;ca4c
	sla c		;ca4e   ; y la tinta
	rl l		;ca50
	sla c		;ca52
	rl l		;ca54
	jp pon_dos_bytes		;ca56   ; un byte en esta columna y lo que se sale, en la siguiente
corre_5:		; Cinco: tres a la izquierda
	ld a,b			;ca59
	ld ix,lca5eh		;ca5a   ; a donde vuelve en cada linea
L_CA5E:
	ex af,af'			;ca5e
	ld hl,0ff00h		;ca5f
	pop bc			;ca62
	scf			;ca63
	ld a,b			;ca64   ; la mascara, tres puntos
	rla			;ca65
	rl h		;ca66
	rla			;ca68
	rl h		;ca69
	rla			;ca6b
	rl h		;ca6c
	ld b,a			;ca6e
	sla c		;ca6f   ; y la tinta
	rl l		;ca71
	rl c		;ca73
	rl l		;ca75
	rl c		;ca77
	rl l		;ca79
	jp pon_dos_bytes		;ca7b   ; un byte en esta columna y lo que se sale, en la siguiente
corre_4:		; Cuatro
	ld a,b			;ca7e
	ld ix,lca83h		;ca7f   ; a donde vuelve en cada linea
L_CA83:
	ex af,af'			;ca83
	ld hl,0ff00h		;ca84
	pop bc			;ca87
	scf			;ca88
	ld a,b			;ca89   ; la mascara, cuatro puntos
	rla			;ca8a
	rl h		;ca8b
	rla			;ca8d
	rl h		;ca8e
	rla			;ca90
	rl h		;ca91
	rla			;ca93
	rl h		;ca94
	ld b,a			;ca96
	ld a,c			;ca97   ; y la tinta
	sla a		;ca98
	rl l		;ca9a
	rla			;ca9c
	rl l		;ca9d
	rla			;ca9f
	rl l		;caa0
	rla			;caa2
	rl l		;caa3
	ld c,a			;caa5
	jp pon_dos_bytes		;caa6   ; un byte en esta columna y lo que se sale, en la siguiente
pon_dos_bytes:		; Un byte en esta columna y lo que se sale, en la siguiente
	ld a,(de)			;caa9
	and h			;caaa   ; el byte de esta columna
	or l			;caab
	ld (de),a			;caac
	inc d			;caad   ; la columna siguiente
	jp nz,pon_segundo		;caae
	dec d			;cab1
	bit 7,e		;cab2   ; era la ultima
	jr nz,pon_siguiente		;cab4
	ld h,d			;cab6   ; guarda el sitio
	ld l,e			;cab7
	ld d,0f0h		;cab8   ; a la otra mitad del lienzo
	set 7,e		;caba
	ld a,(de)			;cabc
	and b			;cabd   ; el byte que se sale
	or c			;cabe
	ld (de),a			;cabf
	ld d,h			;cac0
	ld e,l			;cac1
	jp pon_siguiente		;cac2
pon_segundo:
	ld a,(de)			;cac5
	and b			;cac6   ; el byte que se sale
	or c			;cac7
	ld (de),a			;cac8
	dec d			;cac9
pon_siguiente:
	inc e			;caca   ; la linea de arriba
	ex af,af'			;cacb
	dec a			;cacc   ; una linea menos
	jr z,pon_acaba		;cacd
	jp (ix)		;cacf   ; y a la misma rutina
pon_acaba:
	jp pinta_columna_sig		;cad1

; ----------------------------------------------------------------------
; DATOS pila_guardada: La pila, mientras se usa para copiar
;   0xcad4..0xcad6  (2 bytes)
DATA_pila_guardada:
	defb 000h,000h	; cad4

; ======================================================================
; CODIGO 0xcad6..0xcb69  (147 bytes)
; ======================================================================


ensena_lienzo:		; Lleva el lienzo a la ventana
	di			;cad6
	ld de,00108h		;cad7   ; fila 1, columna 1
	ld hl,0f157h		;cada   ; la linea de arriba de la columna 1
	ld b,00bh		;cadd   ; once filas
	jp ensena_fila		;cadf
ensena_fila_sig:
	pop hl			;cae2
	ld de,00008h		;cae3   ; ocho lineas mas abajo
	sbc hl,de		;cae6
	pop de			;cae8
	inc d			;cae9   ; la fila siguiente de la VRAM
ensena_fila:
	push de			;caea
	push hl			;caeb
	push bc			;caec
	call ensena_fila_dos		;caed   ; una fila de casillas
	pop bc			;caf0
	djnz ensena_fila_sig		;caf1
	pop hl			;caf3
	pop de			;caf4
	ei			;caf5
	ret			;caf6
ensena_fila_dos:		; Una fila de casillas: las 15 de una mitad y las 15 de la otra
	call vram_escribe_de		;caf7   ; prepara la VRAM para escribir en DE
	push hl			;cafa
	call ensena_quince		;cafb   ; las columnas 1 a 15
	pop hl			;cafe
	ld de,00080h		;caff   ; la otra mitad
	sbc hl,de		;cb02
ensena_quince:		; Quince casillas
	ld c,00fh		;cb04   ; quince casillas
ensena_casilla:
	push hl			;cb06
	ld b,008h		;cb07
ensena_byte:
	ld a,(hl)			;cb09
	out (098h),a		;cb0a   ; a la VRAM
	nop			;cb0c   ; tiempo para el VDP
	dec l			;cb0d   ; la linea de abajo es el byte anterior
	djnz ensena_byte		;cb0e
	pop hl			;cb10
	inc h			;cb11   ; la columna siguiente
	dec c			;cb12
	jr nz,ensena_casilla		;cb13
	ret			;cb15
vram_escribe_hl:		; Prepara la VRAM para escribir en HL
	ex de,hl			;cb16
	call vram_escribe_de		;cb17   ; prepara la VRAM para escribir en DE
	ex de,hl			;cb1a
	ret			;cb1b
vram_escribe_de:		; Prepara la VRAM para escribir en DE
	push af			;cb1c
	ld a,e			;cb1d
	out (099h),a		;cb1e   ; el byte bajo
	ld a,d			;cb20
	and 03fh		;cb21
	or 040h		;cb23   ; el bit 6: para escribir
	out (099h),a		;cb25   ; la direccion de la VRAM
	pop af			;cb27
	ret			;cb28
vram_lee_hl:		; Prepara la VRAM para leer en HL
	ex de,hl			;cb29
	call vram_lee_de		;cb2a   ; prepara la VRAM para leer en DE
	ex de,hl			;cb2d
	ret			;cb2e
vram_lee_de:		; Prepara la VRAM para leer en DE
	push af			;cb2f
	ld a,e			;cb30
	out (099h),a		;cb31   ; el byte bajo
	ld a,d			;cb33
	and 03fh		;cb34   ; sin el bit 6: para leer
	out (099h),a		;cb36   ; la direccion de la VRAM
	pop af			;cb38
	ret			;cb39
color_msx:		; Pasa un color del Spectrum al MSX
	push bc			;cb3a
	push de			;cb3b
	push hl			;cb3c
	ld b,a			;cb3d
	bit 6,a		;cb3e   ; con brillo?
	ld hl,0cb71h		;cb40   ; los colores sin brillo
	jr z,color_tabla		;cb43
	ld hl,0cb69h		;cb45   ; y con el
color_tabla:
	and 007h		;cb48   ; la tinta
	push hl			;cb4a
	ld d,000h		;cb4b
	ld e,a			;cb4d
	add hl,de			;cb4e
	ld c,(hl)			;cb4f   ; su color de MSX
	ld a,b			;cb50
	rra			;cb51   ; el papel
	rra			;cb52
	rra			;cb53
	and 007h		;cb54
	pop hl			;cb56
	ld d,000h		;cb57
	ld e,a			;cb59
	add hl,de			;cb5a
	ld a,(hl)			;cb5b   ; su color de MSX
	rl c		;cb5c   ; la tinta, a la mitad alta
	rl c		;cb5e
	rl c		;cb60
	rl c		;cb62
	or c			;cb64   ; y el papel, a la baja
	pop hl			;cb65
	pop de			;cb66
	pop bc			;cb67
	ret			;cb68

; ----------------------------------------------------------------------
; DATOS colores_brillo: Los ocho colores del Spectrum con brillo
;   0xcb69..0xcb71  (8 bytes)
DATA_colores_brillo:
	defb 001h,005h,009h,00dh,003h,007h,00bh,00fh	; cb69  ........

; ----------------------------------------------------------------------
; DATOS colores_sin_brillo: Y sin el
;   0xcb71..0xcb79  (8 bytes)
DATA_colores_sin_brillo:
	defb 001h,004h,008h,00dh,00ch,007h,00ah,00fh	; cb71  ........

; ======================================================================
; CODIGO 0xcb79..0xcdf5  (636 bytes)
; ======================================================================


pon_colores:		; B casillas de color A desde HL, contando como en el Spectrum
	push bc			;cb79
	push de			;cb7a
	push hl			;cb7b
	push af			;cb7c
	ld de,05800h		;cb7d   ; los colores del Spectrum empezaban aqui
	or a			;cb80
	sbc hl,de		;cb81
	add hl,hl			;cb83   ; ocho bytes por casilla
	add hl,hl			;cb84
	add hl,hl			;cb85
	ld de,02000h		;cb86   ; los colores del MSX
	add hl,de			;cb89
	sla b		;cb8a   ; ocho lineas por casilla
	sla b		;cb8c
	sla b		;cb8e
	call color_msx		;cb90   ; pasa un color del Spectrum al MSX
	di			;cb93
	call vram_escribe_hl		;cb94   ; prepara la VRAM para escribir en HL
pon_colores_byte:
	out (098h),a		;cb97   ; a la VRAM
	nop			;cb99   ; tiempo para el VDP
	nop			;cb9a
	djnz pon_colores_byte		;cb9b
	ei			;cb9d
	pop af			;cb9e
	pop hl			;cb9f
	pop de			;cba0
	pop bc			;cba1
	ret			;cba2
borra_lienzo:		; Deja el lienzo en blanco
	ld de,00000h		;cba3   ; papel
	ld h,0ffh		;cba6   ; de la columna 15 a la 0
	ld l,0d8h		;cba8   ; la segunda mitad
	ld b,010h		;cbaa
borra_mitad_1:
	call borra_columna		;cbac   ; llena 88 bytes con DE, usando la pila
	dec h			;cbaf
	djnz borra_mitad_1		;cbb0
	ld h,0ffh		;cbb2
	ld l,058h		;cbb4   ; y la primera
	ld b,010h		;cbb6
borra_mitad_2:
	call borra_columna		;cbb8   ; llena 88 bytes con DE, usando la pila
	dec h			;cbbb
	djnz borra_mitad_2		;cbbc
	ret			;cbbe
borra_columna:		; Llena 88 bytes con DE, usando la pila
	di			;cbbf
	ld (0cad4h),sp		;cbc0   ; guarda la pila, mientras se usa para copiar
	ld sp,hl			;cbc4   ; desde el final de la columna
	push de			;cbc5   ; 88 bytes de dos en dos: 44 veces
	push de			;cbc6
	push de			;cbc7
	push de			;cbc8
	push de			;cbc9
	push de			;cbca
	push de			;cbcb
	push de			;cbcc
	push de			;cbcd
	push de			;cbce
	push de			;cbcf
	push de			;cbd0
	push de			;cbd1
	push de			;cbd2
	push de			;cbd3
	push de			;cbd4
	push de			;cbd5
	push de			;cbd6
	push de			;cbd7
	push de			;cbd8
	push de			;cbd9
	push de			;cbda
	push de			;cbdb
	push de			;cbdc
	push de			;cbdd
	push de			;cbde
	push de			;cbdf
	push de			;cbe0
	push de			;cbe1
	push de			;cbe2
	push de			;cbe3
	push de			;cbe4
	push de			;cbe5
	push de			;cbe6
	push de			;cbe7
	push de			;cbe8
	push de			;cbe9
	push de			;cbea
	push de			;cbeb
	push de			;cbec
	push de			;cbed
	push de			;cbee
	push de			;cbef
	push de			;cbf0
	ld sp,(0cad4h)		;cbf1   ; la pila, a su sitio
	ei			;cbf5
	ret			;cbf6

; ----------------------------------------------------------------------
; ----- correr el fondo -----
; El fondo se pinta de ocho en ocho puntos y despues se corre el lienzo entero los que falten: de uno en uno o, con rrd y rld, de cuatro en cuatro.
; ----------------------------------------------------------------------
corre_derecha_1:		; El lienzo, un punto a la derecha
	ld l,000h		;cbf7   ; la linea de abajo
	ld b,058h		;cbf9   ; 88 lineas
	ld c,0f0h		;cbfb   ; la primera columna
corre_derecha_1_1:
	ld h,c			;cbfd   ; por la izquierda entra papel
	res 7,l		;cbfe
	rr (hl)		;cc00
	inc h			;cc02
	rr (hl)		;cc03
	inc h			;cc05
	rr (hl)		;cc06
	inc h			;cc08
	rr (hl)		;cc09
	inc h			;cc0b
	rr (hl)		;cc0c
	inc h			;cc0e
	rr (hl)		;cc0f
	inc h			;cc11
	rr (hl)		;cc12
	inc h			;cc14
	rr (hl)		;cc15
	inc h			;cc17
	rr (hl)		;cc18
	inc h			;cc1a
	rr (hl)		;cc1b
	inc h			;cc1d
	rr (hl)		;cc1e
	inc h			;cc20
	rr (hl)		;cc21
	inc h			;cc23
	rr (hl)		;cc24
	inc h			;cc26
	rr (hl)		;cc27
	inc h			;cc29
	rr (hl)		;cc2a
	inc h			;cc2c
	rr (hl)		;cc2d
	ld h,c			;cc2f
	set 7,l		;cc30
	rr (hl)		;cc32
	inc h			;cc34
	rr (hl)		;cc35
	inc h			;cc37
	rr (hl)		;cc38
	inc h			;cc3a
	rr (hl)		;cc3b
	inc h			;cc3d
	rr (hl)		;cc3e
	inc h			;cc40
	rr (hl)		;cc41
	inc h			;cc43
	rr (hl)		;cc44
	inc h			;cc46
	rr (hl)		;cc47
	inc h			;cc49
	rr (hl)		;cc4a
	inc h			;cc4c
	rr (hl)		;cc4d
	inc h			;cc4f
	rr (hl)		;cc50
	inc h			;cc52
	rr (hl)		;cc53
	inc h			;cc55
	rr (hl)		;cc56
	inc h			;cc58
	rr (hl)		;cc59
	inc h			;cc5b
	rr (hl)		;cc5c
	inc h			;cc5e
	rr (hl)		;cc5f
	inc l			;cc61   ; la linea de arriba
	djnz corre_derecha_1_1		;cc62
	ret			;cc64
corre_izquierda_1:		; El lienzo, un punto a la izquierda
	ld l,000h		;cc65   ; la linea de abajo
	ld b,058h		;cc67   ; 88 lineas
	ld c,0ffh		;cc69   ; la ultima columna
corre_izquierda_1_1:
	ld h,c			;cc6b
	set 7,l		;cc6c
	rl (hl)		;cc6e
	dec h			;cc70
	rl (hl)		;cc71
	dec h			;cc73
	rl (hl)		;cc74
	dec h			;cc76
	rl (hl)		;cc77
	dec h			;cc79
	rl (hl)		;cc7a
	dec h			;cc7c
	rl (hl)		;cc7d
	dec h			;cc7f
	rl (hl)		;cc80
	dec h			;cc82
	rl (hl)		;cc83
	dec h			;cc85
	rl (hl)		;cc86
	dec h			;cc88
	rl (hl)		;cc89
	dec h			;cc8b
	rl (hl)		;cc8c
	dec h			;cc8e
	rl (hl)		;cc8f
	dec h			;cc91
	rl (hl)		;cc92
	dec h			;cc94
	rl (hl)		;cc95
	dec h			;cc97
	rl (hl)		;cc98
	dec h			;cc9a
	rl (hl)		;cc9b
	ld h,c			;cc9d
	res 7,l		;cc9e
	rl (hl)		;cca0
	dec h			;cca2
	rl (hl)		;cca3
	dec h			;cca5
	rl (hl)		;cca6
	dec h			;cca8
	rl (hl)		;cca9
	dec h			;ccab
	rl (hl)		;ccac
	dec h			;ccae
	rl (hl)		;ccaf
	dec h			;ccb1
	rl (hl)		;ccb2
	dec h			;ccb4
	rl (hl)		;ccb5
	dec h			;ccb7
	rl (hl)		;ccb8
	dec h			;ccba
	rl (hl)		;ccbb
	dec h			;ccbd
	rl (hl)		;ccbe
	dec h			;ccc0
	rl (hl)		;ccc1
	dec h			;ccc3
	rl (hl)		;ccc4
	dec h			;ccc6
	rl (hl)		;ccc7
	dec h			;ccc9
	rl (hl)		;ccca
	dec h			;cccc
	rl (hl)		;cccd
	inc l			;cccf
	djnz corre_izquierda_1_1		;ccd0
	ret			;ccd2
corre_izquierda_4:		; El lienzo, cuatro puntos a la izquierda
	ld l,000h		;ccd3   ; la linea de abajo
	ld b,058h		;ccd5   ; 88 lineas
	ld c,0ffh		;ccd7   ; la ultima columna
corre_izquierda_4_1:
	ld h,c			;ccd9
	set 7,l		;ccda
	rld		;ccdc
	dec h			;ccde
	rld		;ccdf
	dec h			;cce1
	rld		;cce2
	dec h			;cce4
	rld		;cce5
	dec h			;cce7
	rld		;cce8
	dec h			;ccea
	rld		;cceb
	dec h			;cced
	rld		;ccee
	dec h			;ccf0
	rld		;ccf1
	dec h			;ccf3
	rld		;ccf4
	dec h			;ccf6
	rld		;ccf7
	dec h			;ccf9
	rld		;ccfa
	dec h			;ccfc
	rld		;ccfd
	dec h			;ccff
	rld		;cd00
	dec h			;cd02
	rld		;cd03
	dec h			;cd05
	rld		;cd06
	dec h			;cd08
	rld		;cd09
	ld h,c			;cd0b
	res 7,l		;cd0c
	rld		;cd0e
	dec h			;cd10
	rld		;cd11
	dec h			;cd13
	rld		;cd14
	dec h			;cd16
	rld		;cd17
	dec h			;cd19
	rld		;cd1a
	dec h			;cd1c
	rld		;cd1d
	dec h			;cd1f
	rld		;cd20
	dec h			;cd22
	rld		;cd23
	dec h			;cd25
	rld		;cd26
	dec h			;cd28
	rld		;cd29
	dec h			;cd2b
	rld		;cd2c
	dec h			;cd2e
	rld		;cd2f
	dec h			;cd31
	rld		;cd32
	dec h			;cd34
	rld		;cd35
	dec h			;cd37
	rld		;cd38
	dec h			;cd3a
	rld		;cd3b
	inc l			;cd3d
	djnz corre_izquierda_4_1		;cd3e
	ret			;cd40
corre_derecha_4:		; El lienzo, cuatro puntos a la derecha. No la llama nadie: para 6 y 7 puntos se pinta el fondo ocho mas alla y se corre dos o uno
	ld l,000h		;cd41   ; la linea de abajo
	ld b,058h		;cd43   ; 88 lineas
	ld c,0f0h		;cd45   ; la primera columna
corre_derecha_4_1:
	ld h,c			;cd47
	res 7,l		;cd48
	rrd		;cd4a
	inc h			;cd4c
	rrd		;cd4d
	inc h			;cd4f
	rrd		;cd50
	inc h			;cd52
	rrd		;cd53
	inc h			;cd55
	rrd		;cd56
	inc h			;cd58
	rrd		;cd59
	inc h			;cd5b
	rrd		;cd5c
	inc h			;cd5e
	rrd		;cd5f
	inc h			;cd61
	rrd		;cd62
	inc h			;cd64
	rrd		;cd65
	inc h			;cd67
	rrd		;cd68
	inc h			;cd6a
	rrd		;cd6b
	inc h			;cd6d
	rrd		;cd6e
	inc h			;cd70
	rrd		;cd71
	inc h			;cd73
	rrd		;cd74
	inc h			;cd76
	rrd		;cd77
	ld h,c			;cd79
	set 7,l		;cd7a
	rrd		;cd7c
	inc h			;cd7e
	rrd		;cd7f
	inc h			;cd81
	rrd		;cd82
	inc h			;cd84
	rrd		;cd85
	inc h			;cd87
	rrd		;cd88
	inc h			;cd8a
	rrd		;cd8b
	inc h			;cd8d
	rrd		;cd8e
	inc h			;cd90
	rrd		;cd91
	inc h			;cd93
	rrd		;cd94
	inc h			;cd96
	rrd		;cd97
	inc h			;cd99
	rrd		;cd9a
	inc h			;cd9c
	rrd		;cd9d
	inc h			;cd9f
	rrd		;cda0
	inc h			;cda2
	rrd		;cda3
	inc h			;cda5
	rrd		;cda6
	inc h			;cda8
	rrd		;cda9
	inc l			;cdab
	djnz corre_derecha_4_1		;cdac
	ret			;cdae

; ----------------------------------------------------------------------
; ===== LETRAS, TECLAS Y FONDO =====
; ----------------------------------------------------------------------
pon_letra:		; Pinta la letra A en el lienzo, en el cursor
	push af			;cdaf
	push bc			;cdb0
	push de			;cdb1
	push hl			;cdb2
	call busca_letra		;cdb3   ; HL = el dibujo de la letra A
	call busca_sitio		;cdb6   ; DE = el sitio del lienzo de la fila y la columna del cursor
	ld b,008h		;cdb9   ; ocho lineas
pon_letra_linea:
	ld a,(hl)			;cdbb
	ld c,a			;cdbc
	ld (de),a			;cdbd   ; encima de lo que haya
	dec de			;cdbe   ; hacia abajo
	inc hl			;cdbf
	djnz pon_letra_linea		;cdc0
	pop hl			;cdc2
	pop de			;cdc3
	pop bc			;cdc4
	pop af			;cdc5
	ret			;cdc6
busca_letra:		; HL = el dibujo de la letra A
	ld l,a			;cdc7
	ld h,000h		;cdc8   ; ocho bytes por letra
	add hl,hl			;cdca
	add hl,hl			;cdcb
	add hl,hl			;cdcc
	ld de,0ade0h		;cdcd   ; aqui estaria el caracter 0
	add hl,de			;cdd0
	ld de,00007h		;cdd1
	ret			;cdd4
busca_sitio:		; DE = el sitio del lienzo de la fila y la columna del cursor
	ld de,(0a90ch)		;cdd5   ; la fila donde se escribe (0 a 10); en 0xA90D, la columna
	ld a,00ah		;cdd9   ; la fila 0 es la de arriba
	sub e			;cddb
	jr nc,busca_sitio_1		;cddc   ; por debajo de la 10 no hay
	xor a			;cdde
busca_sitio_1:
	sla a		;cddf   ; ocho lineas por fila
	sla a		;cde1
	sla a		;cde3
	add a,007h		;cde5   ; la linea de arriba de la casilla
	ld e,a			;cde7
	ld a,d			;cde8
	cp 010h		;cde9   ; la segunda mitad?
	jr c,busca_sitio_fin		;cdeb
	sub 010h		;cded
	set 7,e		;cdef   ; en 0x80
busca_sitio_fin:
	add a,0f0h		;cdf1   ; la pagina de esa columna
	ld d,a			;cdf3
	ret			;cdf4

; ----------------------------------------------------------------------
; DATOS teclas: Las seis teclas: disparo 2, izquierda, derecha, abajo, arriba
;   y disparo 1. De fabrica, 6, 7, 8, 9, 0 y ESPACIO, por ese orden
;   0xcdf5..0xcdfb  (6 bytes)
DATA_teclas:
	defb 006h,007h,008h,009h,000h,040h	; cdf5

; ======================================================================
; CODIGO 0xcdfb..0xcee1  (230 bytes)
; ======================================================================


lee_mandos:		; E = lo pulsado en el teclado o en el mando, un bit por accion
	push af			;cdfb
	push bc			;cdfc
	push hl			;cdfd
	push ix		;cdfe
	ld ix,0cdf5h		;ce00   ; la tecla del disparo 2
	ld e,000h		;ce04
	ld b,006h		;ce06   ; seis teclas
lee_tecla:
	ld a,(ix+000h)		;ce08
	inc ix		;ce0b
	call tecla		;ce0d   ; esa tecla
	jr z,lee_tecla_1		;ce10
	scf			;ce12   ; pulsada
lee_tecla_1:
	rl e		;ce13   ; un bit mas
	djnz lee_tecla		;ce15
	call lee_joystick		;ce17   ; y el mando
	and 03fh		;ce1a   ; sus seis lineas
	ld h,a			;ce1c
	srl h		;ce1d   ; arriba
	rl l		;ce1f   ; a L
	srl h		;ce21   ; abajo
	rl l		;ce23
	srl h		;ce25   ; izquierda
	rla			;ce27
	srl h		;ce28   ; derecha
	rla			;ce2a
	rr l		;ce2b   ; abajo
	rla			;ce2d
	rr l		;ce2e   ; arriba
	rla			;ce30
	srl h		;ce31   ; el boton A, al disparo 1
	rla			;ce33
	or h			;ce34   ; y el boton B, tambien; arriba ha quedado ademas en el bit 5, el del disparo 2
	or e			;ce35   ; mas las teclas
	ld e,a			;ce36
	pop ix		;ce37
	pop hl			;ce39
	pop bc			;ce3a
	pop af			;ce3b
	ret			;ce3c
mira_esc:		; Sin acarreo si se pulsa ESC
	ld a,03ah		;ce3d   ; fila 7, bit 2: ESC
	call tecla		;ce3f   ; mira la tecla A
	or a			;ce42
	jr nz,mira_esc_1		;ce43
	scf			;ce45   ; sin pulsar: con acarreo
mira_esc_1:
	ret			;ce46
pausa:		; STOP para el juego hasta otra tecla
	xor a			;ce47   ; los avisos se paran
	ld (0a923h),a		;ce48   ; guarda 1: la interrupcion atiende los avisos y las luces
pausa_1:
	ld a,03ch		;ce4b   ; fila 7, bit 4: STOP
	call tecla		;ce4d   ; mira la tecla A
	jr z,pausa_fin		;ce50   ; suelta: sigue el juego
	call espera_tecla		;ce52   ; cualquier tecla
	jr pausa_1		;ce55
pausa_fin:
	ld a,001h		;ce57
	ld (0a923h),a		;ce59   ; guarda 1: la interrupcion atiende los avisos y las luces
	ret			;ce5c
tecla:		; Mira la tecla A: su fila por ocho mas su bit. Sin Z, pulsada
	push bc			;ce5d
	push af			;ce5e
	sra a		;ce5f   ; la fila, en los bits 3 a 6
	sra a		;ce61
	sra a		;ce63
	and 00fh		;ce65
	ld c,a			;ce67
	pop af			;ce68
	and 007h		;ce69   ; el bit
	ld b,a			;ce6b
	inc b			;ce6c
	xor a			;ce6d
	scf			;ce6e   ; un 1 que se va corriendo
tecla_1:
	rla			;ce6f
	djnz tecla_1		;ce70
	ld b,a			;ce72
	in a,(0aah)		;ce73
	and 0f0h		;ce75   ; lo demas del puerto, igual
	or c			;ce77
	out (0aah),a		;ce78   ; la fila del teclado
	in a,(0a9h)		;ce7a   ; sus teclas: 0, pulsada
	cpl			;ce7c   ; un 1, pulsada
	and b			;ce7d
	pop bc			;ce7e
	ret			;ce7f
lee_joystick:		; A = el mando, con un 1 en lo pulsado
	ld a,007h		;ce80   ; el mezclador
	out (0a0h),a		;ce82   ; el registro del PSG
	in a,(0a2h)		;ce84   ; lo que tiene
	and 03fh		;ce86   ; los puertos: el A de lectura
	or 080h		;ce88
	out (0a1h),a		;ce8a   ; su valor
	ld a,00eh		;ce8c   ; el registro del mando
	out (0a0h),a		;ce8e   ; el registro del PSG
	in a,(0a2h)		;ce90   ; lo que tiene
	cpl			;ce92   ; un 1, pulsado
	and 03fh		;ce93
	ret			;ce95
pinta_fondo_zona:		; Pinta el fondo por donde va el recorrido
	ld de,(0a943h)		;ce96   ; por donde va el recorrido, en puntos
	ld a,e			;ce9a
	and 007h		;ce9b   ; los puntos que faltan para ocho
	ld l,a			;ce9d
	ld h,000h		;ce9e
	add hl,hl			;cea0   ; por dos
	ld bc,0cee3h		;cea1
	add hl,bc			;cea4
	ld (0cee1h),hl		;cea5   ; para despues
	ld hl,00000h		;cea8
	cp 006h		;ceab   ; con 6 o 7
	jr c,fondo_bloques		;cead
	ld l,008h		;ceaf   ; se pinta ocho puntos mas alla y se corre al reves
fondo_bloques:
	ld a,e			;ceb1
	and 0f8h		;ceb2   ; de ocho en ocho
	ld e,a			;ceb4
	add hl,de			;ceb5
	ex de,hl			;ceb6
	push de			;ceb7
	ld e,d			;ceb8   ; el tramo
	ld d,000h		;ceb9
	ld hl,(0a92ch)		;cebb   ; donde empieza el fondo de la zona
	add hl,de			;cebe   ; su bloque
	pop de			;cebf
	inc e			;cec0
	dec e			;cec1
	jr z,fondo_corre		;cec2   ; esta justo en el borde: basta un bloque
	push de			;cec4
	ld d,0ffh		;cec5   ; el primero empieza a la izquierda de la ventana
	ld a,e			;cec7
	neg		;cec8
	ld e,a			;ceca
	push hl			;cecb
	call pinta_bloque		;cecc   ; el bloque de la izquierda
	pop hl			;cecf
	pop de			;ced0   ; lo que falta hasta el siguiente
	xor a			;ced1
	sub e			;ced2
	ld e,a			;ced3
	inc hl			;ced4   ; el bloque de la derecha
fondo_corre:
	ld d,000h		;ced5
	call pinta_bloque		;ced7   ; pinta el bloque HL con la x DE por delante
	ld hl,(0cee1h)		;ceda   ; la entrada de la tabla que corre el fondo
	call salta_tabla		;cedd   ; corre el lienzo lo que falte
	ret			;cee0

; ----------------------------------------------------------------------
; DATOS entrada_corre: La entrada que toca de la tabla siguiente
;   0xcee1..0xcee3  (2 bytes)
DATA_entrada_corre:
	defb 000h,000h	; cee1

; ----------------------------------------------------------------------
; DATOS tabla_corre: Lo que hay que correr con 0 a 7 puntos
;   0xcee3..0xcef3  (16 bytes)
DATA_tabla_corre:
	defw 0cf0ah,0cc65h,0cef3h,0cef8h,0ccd3h,0cefdh,0cf04h,0cbf7h	; cee3

; ======================================================================
; CODIGO 0xcef3..0xcf61  (110 bytes)
; ======================================================================


corre_2_puntos:
	call corre_izquierda_1		;cef3   ; el lienzo, un punto a la izquierda
	jr corre_1_mas		;cef6
corre_3_puntos:
	call corre_izquierda_4		;cef8   ; el lienzo, cuatro puntos a la izquierda
	jr corre_7_puntos		;cefb
corre_5_puntos:
	call corre_izquierda_4		;cefd   ; el lienzo, cuatro puntos a la izquierda
corre_1_mas:
	call corre_izquierda_1		;cf00   ; el lienzo, un punto a la izquierda
	ret			;cf03
corre_6_puntos:
	call corre_derecha_1		;cf04   ; el lienzo, un punto a la derecha
corre_7_puntos:
	call corre_derecha_1		;cf07   ; el lienzo, un punto a la derecha
corre_nada:
	ret			;cf0a
pinta_bloque:		; Pinta el bloque HL con la x DE por delante
	ld a,(hl)			;cf0b   ; el numero del bloque
	call busca_bloque		;cf0c   ; HL = la distancia del bloque A del fondo
	ld bc,09f7eh		;cf0f
	add hl,bc			;cf12   ; se cuenta desde la propia tabla
	push hl			;cf13
	pop ix		;cf14
	dec ix		;cf16   ; el bucle empieza por sumar
	dec ix		;cf18
	dec ix		;cf1a
bloque_pieza:
	inc ix		;cf1c   ; la pieza siguiente
	inc ix		;cf1e
	inc ix		;cf20
	xor a			;cf22   ; un 0: no hay mas
	cp (ix+000h)		;cf23
	jr z,bloque_fin		;cf26
	ld l,(ix+001h)		;cf28   ; su x
	ld h,000h		;cf2b
	add hl,de			;cf2d
	inc h			;cf2e
	dec h			;cf2f
	jr z,bloque_pinta		;cf30   ; dentro
	inc h			;cf32
	jr nz,bloque_fin		;cf33   ; fuera por la derecha: las demas tambien
	dec h			;cf35
bloque_pinta:
	push de			;cf36
	ex de,hl			;cf37
	ld l,(ix+002h)		;cf38   ; su altura
	ld a,(ix+000h)		;cf3b   ; su dibujo
	push ix		;cf3e
	call pinta_pieza		;cf40   ; pinta el dibujo A del fondo, si se ve
	pop ix		;cf43
	pop de			;cf45
	jr bloque_pieza		;cf46
bloque_fin:
	ret			;cf48
pinta_pieza:		; Pinta el dibujo A del fondo, si se ve
	call busca_fondo		;cf49   ; lo mismo para el dibujo A del fondo
	inc d			;cf4c
	dec d			;cf4d
	jr z,pieza_pinta		;cf4e   ; no empieza por la izquierda
	ld a,c			;cf50
	sla a		;cf51   ; el ancho, en puntos
	sla a		;cf53
	sla a		;cf55
	dec a			;cf57
	add a,e			;cf58
	ccf			;cf59
	jr c,pieza_pinta_1		;cf5a   ; acaba antes de la ventana
pieza_pinta:
	ld h,b			;cf5c
	call pinta_sin_mascara		;cf5d   ; pinta un dibujo del fondo
pieza_pinta_1:
	ret			;cf60

; ----------------------------------------------------------------------
; DATOS medidas_figuras: Las 99 figuras: donde empieza (contando desde
;   0x6D6C), alto y columnas
;   0xcf61..0xd0ed  (396 bytes)

; ----------------------------------------------------------------------
; ===== LAS TABLAS =====
; ----------------------------------------------------------------------
DATA_medidas_figuras:
	defb 000h,000h,013h,004h	; cf61
	defb 098h,000h,018h,004h	; cf65
	defb 058h,001h,01ah,003h	; cf69
	defb 0f4h,001h,016h,003h	; cf6d
	defb 078h,002h,013h,003h	; cf71
	defb 0eah,002h,013h,003h	; cf75
	defb 05ch,003h,013h,003h	; cf79
	defb 0ceh,003h,013h,003h	; cf7d
	defb 040h,004h,01dh,006h	; cf81
	defb 09ch,005h,018h,007h	; cf85
	defb 0ech,006h,01eh,006h	; cf89
	defb 054h,008h,010h,002h	; cf8d
	defb 094h,008h,010h,002h	; cf91
	defb 0d4h,008h,010h,002h	; cf95
	defb 014h,009h,006h,001h	; cf99
	defb 020h,009h,008h,001h	; cf9d
	defb 030h,009h,008h,001h	; cfa1
	defb 040h,009h,008h,001h	; cfa5
	defb 050h,009h,006h,001h	; cfa9
	defb 05ch,009h,008h,001h	; cfad
	defb 06ch,009h,008h,001h	; cfb1
	defb 07ch,009h,008h,001h	; cfb5
	defb 08ch,009h,010h,003h	; cfb9
	defb 0ech,009h,010h,003h	; cfbd
	defb 04ch,00ah,010h,003h	; cfc1
	defb 0ach,00ah,010h,003h	; cfc5
	defb 00ch,00bh,010h,003h	; cfc9
	defb 06ch,00bh,010h,003h	; cfcd
	defb 0cch,00bh,001h,001h	; cfd1
	defb 0ceh,00bh,018h,005h	; cfd5
	defb 0beh,00ch,018h,005h	; cfd9
	defb 0aeh,00dh,018h,005h	; cfdd
	defb 09eh,00eh,014h,005h	; cfe1
	defb 066h,00fh,00fh,005h	; cfe5
	defb 0fch,00fh,018h,003h	; cfe9
	defb 08ch,010h,018h,004h	; cfed
	defb 04ch,011h,01dh,003h	; cff1
	defb 0fah,011h,017h,008h	; cff5
	defb 06ah,013h,01eh,005h	; cff9
	defb 096h,014h,020h,005h	; cffd
	defb 0d6h,015h,018h,00ch	; d001
	defb 016h,018h,008h,004h	; d005
	defb 056h,018h,008h,004h	; d009
	defb 096h,018h,008h,004h	; d00d
	defb 0d6h,018h,008h,004h	; d011
	defb 016h,019h,018h,004h	; d015
	defb 0d6h,019h,010h,002h	; d019
	defb 016h,01ah,018h,003h	; d01d
	defb 0a6h,01ah,018h,003h	; d021
	defb 036h,01bh,001h,001h	; d025
	defb 038h,01bh,008h,001h	; d029
	defb 048h,01bh,017h,003h	; d02d
	defb 0d2h,01bh,017h,003h	; d031
	defb 05ch,01ch,00fh,003h	; d035
	defb 0b6h,01ch,00fh,003h	; d039
	defb 010h,01dh,00fh,003h	; d03d
	defb 06ah,01dh,00ah,002h	; d041
	defb 092h,01dh,007h,001h	; d045
	defb 0a0h,01dh,00eh,001h	; d049
	defb 0bch,01dh,015h,003h	; d04d
	defb 03ah,01eh,015h,003h	; d051
	defb 0b8h,01eh,015h,003h	; d055
	defb 036h,01fh,015h,003h	; d059
	defb 0b4h,01fh,00ch,005h	; d05d
	defb 02ch,020h,008h,003h	; d061
	defb 05ch,020h,018h,006h	; d065
	defb 07ch,021h,018h,006h	; d069
	defb 09ch,022h,018h,003h	; d06d
	defb 02ch,023h,018h,003h	; d071
	defb 0bch,023h,018h,003h	; d075
	defb 04ch,024h,001h,001h	; d079
	defb 04eh,024h,001h,001h	; d07d
	defb 050h,024h,001h,001h	; d081
	defb 052h,024h,001h,001h	; d085
	defb 054h,024h,001h,001h	; d089
	defb 056h,024h,001h,001h	; d08d
	defb 058h,024h,016h,006h	; d091
	defb 060h,025h,01ch,004h	; d095
	defb 040h,026h,026h,005h	; d099
	defb 0bch,027h,001h,001h	; d09d
	defb 0beh,027h,001h,001h	; d0a1
	defb 0c0h,027h,001h,001h	; d0a5
	defb 0c2h,027h,001h,001h	; d0a9
	defb 0c4h,027h,018h,004h	; d0ad
	defb 084h,028h,057h,003h	; d0b1
	defb 08eh,02ah,021h,003h	; d0b5
	defb 054h,02bh,00ah,002h	; d0b9
	defb 07ch,02bh,025h,003h	; d0bd
	defb 05ah,02ch,00eh,003h	; d0c1
	defb 0aeh,02ch,017h,002h	; d0c5
	defb 00ah,02dh,019h,005h	; d0c9
	defb 004h,02eh,019h,006h	; d0cd
	defb 030h,02fh,019h,005h	; d0d1
	defb 02ah,030h,00fh,007h	; d0d5
	defb 0fch,030h,00fh,001h	; d0d9
	defb 01ah,031h,009h,002h	; d0dd
	defb 03eh,031h,00ch,002h	; d0e1
	defb 06eh,031h,00ch,002h	; d0e5
	defb 09eh,031h,017h,002h	; d0e9

; ----------------------------------------------------------------------
; DATOS medidas_fondo: Los 72 dibujos del fondo, igual, contando desde 0x5EEC
;   0xd0ed..0xd20d  (288 bytes)
DATA_medidas_fondo:
	defb 000h,000h,020h,001h	; d0ed
	defb 020h,000h,032h,002h	; d0f1
	defb 084h,000h,048h,001h	; d0f5
	defb 0cch,000h,048h,002h	; d0f9
	defb 05ch,001h,048h,003h	; d0fd
	defb 034h,002h,048h,002h	; d101
	defb 0c4h,002h,048h,001h	; d105
	defb 00ch,003h,040h,001h	; d109
	defb 04ch,003h,038h,001h	; d10d
	defb 084h,003h,030h,001h	; d111
	defb 0b4h,003h,048h,003h	; d115
	defb 08ch,004h,001h,001h	; d119
	defb 08dh,004h,018h,001h	; d11d
	defb 0a5h,004h,007h,001h	; d121
	defb 0ach,004h,00eh,003h	; d125
	defb 0d6h,004h,01ch,002h	; d129
	defb 00eh,005h,01fh,002h	; d12d
	defb 04ch,005h,010h,002h	; d131
	defb 06ch,005h,001h,001h	; d135
	defb 06dh,005h,001h,001h	; d139
	defb 06eh,005h,001h,001h	; d13d
	defb 06fh,005h,001h,001h	; d141
	defb 070h,005h,001h,001h	; d145
	defb 071h,005h,001h,001h	; d149
	defb 072h,005h,01eh,001h	; d14d
	defb 090h,005h,01eh,001h	; d151
	defb 0aeh,005h,01eh,001h	; d155
	defb 0cch,005h,010h,002h	; d159
	defb 0ech,005h,010h,002h	; d15d
	defb 00ch,006h,025h,002h	; d161
	defb 056h,006h,008h,00ah	; d165
	defb 0a6h,006h,008h,00ah	; d169
	defb 0f6h,006h,008h,00ah	; d16d
	defb 046h,007h,008h,005h	; d171
	defb 06eh,007h,008h,006h	; d175
	defb 09eh,007h,008h,007h	; d179
	defb 0d6h,007h,010h,004h	; d17d
	defb 016h,008h,010h,002h	; d181
	defb 036h,008h,010h,003h	; d185
	defb 066h,008h,020h,002h	; d189
	defb 0a6h,008h,020h,001h	; d18d
	defb 0c6h,008h,020h,001h	; d191
	defb 0e6h,008h,020h,001h	; d195
	defb 006h,009h,020h,001h	; d199
	defb 026h,009h,020h,002h	; d19d
	defb 066h,009h,020h,001h	; d1a1
	defb 086h,009h,010h,003h	; d1a5
	defb 0b6h,009h,008h,002h	; d1a9
	defb 0c6h,009h,008h,001h	; d1ad
	defb 0ceh,009h,008h,002h	; d1b1
	defb 0deh,009h,008h,001h	; d1b5
	defb 0e6h,009h,008h,002h	; d1b9
	defb 0f6h,009h,008h,002h	; d1bd
	defb 006h,00ah,008h,004h	; d1c1
	defb 026h,00ah,008h,004h	; d1c5
	defb 046h,00ah,008h,004h	; d1c9
	defb 066h,00ah,008h,004h	; d1cd
	defb 086h,00ah,017h,003h	; d1d1
	defb 0cbh,00ah,01fh,002h	; d1d5
	defb 009h,00bh,01fh,002h	; d1d9
	defb 047h,00bh,00fh,005h	; d1dd
	defb 092h,00bh,008h,001h	; d1e1
	defb 09ah,00bh,010h,001h	; d1e5
	defb 0aah,00bh,008h,002h	; d1e9
	defb 0bah,00bh,018h,003h	; d1ed
	defb 002h,00ch,001h,001h	; d1f1
	defb 003h,00ch,018h,004h	; d1f5
	defb 063h,00ch,001h,001h	; d1f9
	defb 064h,00ch,020h,003h	; d1fd
	defb 0c4h,00ch,010h,004h	; d201
	defb 004h,00dh,026h,006h	; d205
	defb 0e8h,00dh,026h,004h	; d209

; ----------------------------------------------------------------------
; DATOS tabla_mapas: El fondo de las seis zonas; la septima palabra repite la
;   primera
;   0xd20d..0xd21b  (14 bytes)
DATA_tabla_mapas:
	defw 0e1a8h,0e1c9h,0e1e8h,0e212h,0e233h,0e25ch,0e1a8h	; d20d

; ----------------------------------------------------------------------
; DATOS tabla_listas: Lo que sale en las seis zonas
;   0xd21b..0xd229  (14 bytes)
DATA_tabla_listas:
	defw 0d229h,0d245h,0d25eh,0d281h,0d29dh,0d2bdh,0d229h	; d21b

; ----------------------------------------------------------------------
; DATOS lista_11: Fase 1, zona 1: un grupo por tramo; 0xFF, el final
;   0xd229..0xd245  (28 bytes)
DATA_lista_11:
	defb 000h,001h,011h,001h,014h,010h,00bh,00eh,013h,019h,02ch,008h,023h,017h,01ah,022h	; d229  ..........,.#.."
	defb 01bh,019h,018h,009h,02ah,01ch,006h,008h,00bh,001h,027h,0ffh	; d239  ....*.....'.

; ----------------------------------------------------------------------
; DATOS lista_12: Fase 1, zona 2
;   0xd245..0xd25e  (25 bytes)
DATA_lista_12:
	defb 000h,001h,011h,00fh,012h,022h,010h,00bh,00eh,02dh,01bh,020h,017h,007h,008h,009h	; d245  ....."...-. ....
	defb 00ch,01ch,006h,001h,012h,029h,000h,028h,0ffh	; d255  .....).(.

; ----------------------------------------------------------------------
; DATOS lista_21: Fase 2, zona 1
;   0xd25e..0xd281  (35 bytes)
DATA_lista_21:
	defb 000h,003h,00eh,00bh,005h,009h,007h,006h,00bh,00ah,021h,002h,02bh,005h,022h,01dh	; d25e  ..........!.+.".
	defb 00dh,013h,018h,003h,006h,001h,00ah,02ah,023h,00dh,00eh,00ch,00fh,016h,009h,00eh	; d26e  .......*#.......
	defb 00bh,027h,0ffh	; d27e

; ----------------------------------------------------------------------
; DATOS lista_22: Fase 2, zona 2
;   0xd281..0xd29d  (28 bytes)
DATA_lista_22:
	defb 000h,003h,00eh,004h,001h,005h,015h,00bh,016h,016h,00eh,008h,022h,02bh,023h,01dh	; d281  ............"+#.
	defb 00ah,01bh,001h,005h,006h,001h,00ah,00ch,025h,000h,028h,0ffh	; d291  ........%.(.

; ----------------------------------------------------------------------
; DATOS lista_31: Fase 3, zona 1
;   0xd29d..0xd2bd  (32 bytes)
DATA_lista_31:
	defb 000h,002h,014h,00bh,015h,00fh,001h,016h,015h,00ch,017h,02ah,020h,022h,017h,021h	; d29d  ...........* ".!
	defb 018h,00eh,023h,00ch,011h,015h,017h,00eh,005h,009h,00bh,002h,015h,016h,027h,0ffh	; d2ad  ..#...........'.

; ----------------------------------------------------------------------
; DATOS lista_32: Fase 3, zona 2
;   0xd2bd..0xd2e0  (35 bytes)
DATA_lista_32:
	defb 000h,003h,01dh,004h,00dh,005h,009h,007h,006h,001h,008h,002h,000h,005h,003h,003h	; d2bd  ................
	defb 001h,005h,006h,001h,021h,00ah,00ch,00dh,00eh,003h,00fh,006h,009h,00eh,00bh,024h	; d2cd  ....!..........$
	defb 000h,028h,0ffh	; d2dd

; ----------------------------------------------------------------------
; DATOS tabla_grupos: Los 46 grupos
;   0xd2e0..0xd33e  (94 bytes)
DATA_tabla_grupos:
	defw 0d33eh,0d33fh,0d348h,0d353h,0d35ch,0d365h,0d36ah,0d371h	; d2e0
	defw 0d376h,0d37dh,0d380h,0d389h,0d392h,0d399h,0d39ch,0d3a3h	; d2f0
	defw 0d3ach,0d3b5h,0d3beh,0d3c7h,0d3cch,0d3d1h,0d3dah,0d3e1h	; d300
	defw 0d3e8h,0d3f1h,0d3f8h,0d3fbh,0d400h,0d40bh,0d40eh,0d410h	; d310
	defw 0d412h,0d415h,0d418h,0d41bh,0d41eh,0d421h,0d424h,0d427h	; d320
	defw 0d42ah,0d42dh,0d430h,0d439h,0d442h,0d44bh,00000h	; d330

; ----------------------------------------------------------------------
; DATOS grupos: Parejas de formacion y x dentro del tramo; bit 7, sale por
;   detras; un 0 lo cierra
;   0xd33e..0xd450  (274 bytes)
DATA_grupos:
	defb 000h,001h	; d33e
	defb 000h,003h	; d340
	defb 046h,012h	; d342
	defb 055h,010h	; d344
	defb 0a0h,000h	; d346
	defb 010h,000h	; d348
	defb 00bh,050h	; d34a
	defb 00fh,064h	; d34c
	defb 00dh,0b4h	; d34e
	defb 00ch,0c8h	; d350
	defb 000h,00fh	; d352
	defb 00ah,00dh	; d354
	defb 03ch,00fh	; d356
	defb 096h,00bh	; d358
	defb 096h,000h	; d35a
	defb 089h,0fah	; d35c
	defb 003h,014h	; d35e
	defb 00bh,050h	; d360
	defb 029h,064h	; d362
	defb 000h,010h	; d364
	defb 064h,00fh	; d366
	defb 0c8h,000h	; d368
	defb 001h,0b4h	; d36a
	defb 02ch,0d2h	; d36c
	defb 013h,0fah	; d36e
	defb 000h,089h	; d370
	defb 0fah,00ch	; d372
	defb 078h,000h	; d374
	defb 00ah,03ch	; d376
	defb 00bh,032h	; d378
	defb 028h,000h	; d37a
	defb 000h,0c1h	; d37c
	defb 0fah,000h	; d37e
	defb 085h,0fah	; d380
	defb 003h,064h	; d382
	defb 012h,078h	; d384
	defb 001h,0b4h	; d386
	defb 000h,002h	; d388
	defb 00ah,015h	; d38a
	defb 05fh,00fh	; d38c
	defb 091h,014h	; d38e
	defb 0dch,000h	; d390
	defb 089h,0fah	; d392
	defb 00fh,02dh	; d394
	defb 003h,05ah	; d396
	defb 000h,0c1h	; d398
	defb 0fah,000h	; d39a
	defb 00bh,000h	; d39c
	defb 00bh,064h	; d39e
	defb 001h,06eh	; d3a0
	defb 000h,089h	; d3a2
	defb 0fah,014h	; d3a4
	defb 05ah,003h	; d3a6
	defb 064h,012h	; d3a8
	defb 06eh,000h	; d3aa
	defb 084h,0fah	; d3ac
	defb 022h,050h	; d3ae
	defb 012h,0aah	; d3b0
	defb 013h,0b4h	; d3b2
	defb 000h,001h	; d3b4
	defb 00ah,007h	; d3b6
	defb 064h,008h	; d3b8
	defb 078h,012h	; d3ba
	defb 08ch,000h	; d3bc
	defb 00fh,01eh	; d3be
	defb 00ah,064h	; d3c0
	defb 007h,064h	; d3c2
	defb 001h,078h	; d3c4
	defb 000h,015h	; d3c6
	defb 014h,010h	; d3c8
	defb 08ch,000h	; d3ca
	defb 02fh,000h	; d3cc
	defb 00fh,0a0h	; d3ce
	defb 000h,029h	; d3d0
	defb 028h,011h	; d3d2
	defb 05ah,008h	; d3d4
	defb 0aah,00dh	; d3d6
	defb 0c8h,000h	; d3d8
	defb 00fh,000h	; d3da
	defb 011h,08ch	; d3dc
	defb 02eh,064h	; d3de
	defb 000h,026h	; d3e0
	defb 028h,027h	; d3e2
	defb 050h,015h	; d3e4
	defb 0c8h,000h	; d3e6
	defb 02bh,000h	; d3e8
	defb 010h,014h	; d3ea
	defb 027h,03ch	; d3ec
	defb 00fh,064h	; d3ee
	defb 000h,026h	; d3f0
	defb 01eh,02ah	; d3f2
	defb 032h,00bh	; d3f4
	defb 000h,000h	; d3f6
	defb 026h,028h	; d3f8
	defb 000h,027h	; d3fa
	defb 000h,015h	; d3fc
	defb 064h,000h	; d3fe
	defb 02dh,000h	; d400
	defb 00ch,000h	; d402
	defb 007h,028h	; d404
	defb 008h,03ch	; d406
	defb 010h,0b4h	; d408
	defb 000h,024h	; d40a
	defb 000h,000h	; d40c
	defb 024h,000h	; d40e
	defb 029h,000h	; d410
	defb 02fh,050h	; d412
	defb 000h,02ah	; d414
	defb 050h,000h	; d416
	defb 028h,050h	; d418
	defb 000h,02eh	; d41a
	defb 050h,000h	; d41c
	defb 045h,028h	; d41e
	defb 000h,046h	; d420
	defb 000h,000h	; d422
	defb 018h,03ch	; d424
	defb 000h,043h	; d426
	defb 000h,000h	; d428
	defb 044h,000h	; d42a
	defb 000h,018h	; d42c
	defb 000h,000h	; d42e
	defb 089h,0fah	; d430
	defb 00fh,02dh	; d432
	defb 003h,05ah	; d434
	defb 047h,000h	; d436
	defb 000h,028h	; d438
	defb 028h,011h	; d43a
	defb 05ah,00ch	; d43c
	defb 0c8h,047h	; d43e
	defb 000h,000h	; d440
	defb 00fh,01eh	; d442
	defb 00ah,064h	; d444
	defb 001h,064h	; d446
	defb 047h,000h	; d448
	defb 000h,026h	; d44a
	defb 028h,047h	; d44c
	defb 000h,000h	; d44e

; ----------------------------------------------------------------------
; DATOS tabla_formaciones: Las 72 formaciones
;   0xd450..0xd4e0  (144 bytes)
DATA_tabla_formaciones:
	defw 0d4e0h,0d4e1h,0d4e4h,0d4e7h,0d4f0h,0d4f3h,0d4f6h,0d4f9h	; d450
	defw 0d4fch,0d4ffh,0d502h,0d505h,0d508h,0d50bh,0d50eh,0d511h	; d460
	defw 0d514h,0d517h,0d523h,0d526h,0d529h,0d52ch,0d52fh,0d535h	; d470
	defw 0d536h,0d548h,0d54bh,0d54eh,0d551h,0d554h,0d557h,0d55ah	; d480
	defw 0d55dh,0d560h,0d563h,0d566h,0d569h,0d58ah,0d59fh,0d5a8h	; d490
	defw 0d5b1h,0d5b4h,0d5b7h,0d5bah,0d5bdh,0d5c0h,0d5c3h,0d5c6h	; d4a0
	defw 0d5c9h,0d5cch,0d5cfh,0d5d2h,0d5d5h,0d5d8h,0d5dbh,0d5deh	; d4b0
	defw 0d5e1h,0d5e4h,0d5e7h,0d5eah,0d5edh,0d5f0h,0d5f3h,0d5f6h	; d4c0
	defw 0d5f9h,0d5fch,0d5ffh,0d602h,0d605h,0d608h,0d617h,0d626h	; d4d0

; ----------------------------------------------------------------------
; DATOS formaciones: Ternas de guion, x y altura; bit 7, sigue otra
;   0xd4e0..0xd629  (329 bytes)
DATA_formaciones:
	defb 000h,032h,000h	; d4e0
	defb 000h,041h,000h	; d4e3
	defb 02dh,0b7h,008h	; d4e6
	defb 000h,0b8h,008h	; d4e9
	defb 025h,039h,000h	; d4ec
	defb 02fh,036h,000h	; d4ef
	defb 002h,035h,000h	; d4f2
	defb 002h,048h,000h	; d4f5
	defb 03fh,043h,000h	; d4f8
	defb 000h,044h,000h	; d4fb
	defb 000h,046h,000h	; d4fe
	defb 041h,050h,000h	; d501
	defb 032h,048h,000h	; d504
	defb 032h,040h,000h	; d507
	defb 000h,063h,000h	; d50a
	defb 02dh,046h,000h	; d50d
	defb 032h,03ah,000h	; d510
	defb 000h,03bh,000h	; d513
	defb 000h,0bch,000h	; d516
	defb 000h,0bdh,000h	; d519
	defb 00ah,0bdh,000h	; d51c
	defb 014h,03dh,000h	; d51f
	defb 01eh,045h,000h	; d522
	defb 000h,056h,000h	; d525
	defb 000h,04ah,000h	; d528
	defb 03ch,042h,000h	; d52b
	defb 01eh,0d5h,000h	; d52e
	defb 037h,056h,000h	; d531
	defb 037h,000h,0beh	; d534
	defb 000h,014h,0b0h	; d537
	defb 01eh,014h,0b1h	; d53a
	defb 02dh,014h,0b3h	; d53d
	defb 037h,014h,0fdh	; d540
	defb 041h,014h,07eh	; d543
	defb 055h,014h,051h	; d546
	defb 00ah,008h,052h	; d549
	defb 00ah,000h,053h	; d54c
	defb 000h,000h,054h	; d54f
	defb 000h,008h,055h	; d552
	defb 00ah,000h,027h	; d555
	defb 014h,01eh,028h	; d558
	defb 014h,01eh,029h	; d55b
	defb 000h,01eh,02ah	; d55e
	defb 000h,01eh,02bh	; d561
	defb 000h,01eh,02ch	; d564
	defb 000h,01eh,0d7h	; d567
	defb 007h,000h,0d8h	; d56a
	defb 00dh,00eh,0dah	; d56d
	defb 000h,01eh,0dch	; d570
	defb 030h,029h,0d7h	; d573
	defb 06ah,000h,0d8h	; d576
	defb 06fh,00eh,0d9h	; d579
	defb 063h,01eh,0dch	; d57c
	defb 08bh,029h,0d7h	; d57f
	defb 0c9h,000h,0d8h	; d582
	defb 0ceh,00eh,05bh	; d585
	defb 0c2h,01eh,0d7h	; d588
	defb 007h,000h,0d8h	; d58b
	defb 00dh,00eh,0dah	; d58e
	defb 000h,01eh,0dch	; d591
	defb 030h,029h,0d7h	; d594
	defb 068h,000h,0d8h	; d597
	defb 070h,00eh,0d9h	; d59a
	defb 063h,01eh,0e2h	; d59d
	defb 003h,024h,0e0h	; d5a0
	defb 006h,02ch,05dh	; d5a3
	defb 000h,032h,0e1h	; d5a6
	defb 003h,03dh,0dfh	; d5a9
	defb 006h,045h,05eh	; d5ac
	defb 000h,04bh,027h	; d5af
	defb 000h,032h,028h	; d5b2
	defb 000h,032h,026h	; d5b5
	defb 000h,000h,024h	; d5b8
	defb 000h,000h,025h	; d5bb
	defb 000h,000h,029h	; d5be
	defb 000h,000h,02ah	; d5c1
	defb 000h,000h,02bh	; d5c4
	defb 000h,000h,02ch	; d5c7
	defb 000h,000h,000h	; d5ca
	defb 000h,000h,064h	; d5cd
	defb 000h,000h,065h	; d5d0
	defb 000h,000h,066h	; d5d3
	defb 000h,000h,067h	; d5d6
	defb 000h,000h,068h	; d5d9
	defb 000h,000h,069h	; d5dc
	defb 000h,000h,06ah	; d5df
	defb 000h,000h,06bh	; d5e2
	defb 000h,000h,06ch	; d5e5
	defb 000h,000h,06dh	; d5e8
	defb 000h,000h,06eh	; d5eb
	defb 000h,000h,06fh	; d5ee
	defb 000h,000h,070h	; d5f1
	defb 000h,000h,071h	; d5f4
	defb 000h,000h,072h	; d5f7
	defb 000h,000h,04eh	; d5fa
	defb 000h,032h,075h	; d5fd
	defb 000h,032h,076h	; d600
	defb 000h,000h,077h	; d603
	defb 000h,000h,0fah	; d606
	defb 000h,00ch,0f9h	; d609
	defb 02eh,01ch,0fch	; d60c
	defb 014h,000h,0fch	; d60f
	defb 02dh,000h,07ch	; d612
	defb 046h,000h,0fbh	; d615
	defb 03ch,018h,0fah	; d618
	defb 03ch,00ch,0fch	; d61b
	defb 050h,000h,0fch	; d61e
	defb 069h,000h,07ch	; d621
	defb 082h,000h,047h	; d624
	defb 000h,000h	; d627

; ----------------------------------------------------------------------
; DATOS clases: Las 81 clases: figura (bit 7, delante del coche), las dos
;   conductas, aguante y dano, y el guion de explotar
;   0xd629..0xd76f  (326 bytes)
DATA_clases:
	defb 004h,000h	; d629
	defb 023h,004h,052h,01ch	; d62b
	defb 024h,004h,0ffh,000h	; d62f
	defb 0d8h,000h,000h,000h	; d633
	defb 0d7h,000h,000h,000h	; d637
	defb 0d6h,000h,000h,000h	; d63b
	defb 0d5h,000h,000h,000h	; d63f
	defb 0d9h,000h,000h,000h	; d643
	defb 0dah,000h,000h,000h	; d647
	defb 0dbh,003h,0ffh,000h	; d64b
	defb 0dch,003h,0ffh,000h	; d64f
	defb 0ddh,003h,0ffh,000h	; d653
	defb 0deh,003h,0ffh,000h	; d657
	defb 027h,009h,012h,01dh	; d65b
	defb 028h,009h,012h,01dh	; d65f
	defb 04fh,009h,012h,01dh	; d663
	defb 025h,004h,052h,01dh	; d667
	defb 02eh,005h,0f1h,01dh	; d66b
	defb 0d4h,000h,000h,000h	; d66f
	defb 042h,00ah,0a3h,01dh	; d673
	defb 04dh,00ah,0a2h,01dh	; d677
	defb 04eh,006h,0a1h,01ch	; d67b
	defb 043h,065h,088h,01dh	; d67f
	defb 042h,00ah,064h,01ch	; d683
	defb 02eh,003h,022h,01ch	; d687
	defb 043h,005h,036h,01ch	; d68b
	defb 044h,003h,036h,01dh	; d68f
	defb 042h,02ah,055h,01dh	; d693
	defb 061h,00ah,081h,01dh	; d697
	defb 05fh,00ah,081h,01dh	; d69b
	defb 062h,00ah,081h,01dh	; d69f
	defb 02ah,00ah,081h,01dh	; d6a3
	defb 063h,00ah,081h,01dh	; d6a7
	defb 034h,007h,001h,01dh	; d6ab
	defb 035h,007h,002h,01dh	; d6af
	defb 03ch,007h,003h,01dh	; d6b3
	defb 03dh,007h,004h,01dh	; d6b7
	defb 03eh,007h,005h,01dh	; d6bb
	defb 03fh,007h,006h,01dh	; d6bf
	defb 02fh,008h,007h,01dh	; d6c3
	defb 031h,008h,008h,01dh	; d6c7
	defb 030h,008h,009h,01dh	; d6cb
	defb 040h,002h,010h,000h	; d6cf
	defb 041h,001h,010h,000h	; d6d3
	defb 042h,05ah,036h,01dh	; d6d7
	defb 042h,03ah,036h,01dh	; d6db
	defb 042h,04ah,036h,01dh	; d6df
	defb 04dh,07ah,086h,01dh	; d6e3
	defb 036h,00ah,065h,01dh	; d6e7
	defb 037h,00ah,065h,01dh	; d6eb
	defb 038h,00ah,065h,01dh	; d6ef
	defb 039h,03ah,065h,01dh	; d6f3
	defb 03ah,00ah,065h,01dh	; d6f7
	defb 03bh,00ah,065h,01dh	; d6fb
	defb 039h,00ah,065h,01dh	; d6ff
	defb 01dh,010h,001h,034h	; d703
	defb 01dh,010h,002h,034h	; d707
	defb 01dh,010h,003h,034h	; d70b
	defb 01dh,010h,004h,034h	; d70f
	defb 01dh,010h,005h,034h	; d713
	defb 01dh,010h,006h,034h	; d717
	defb 01dh,010h,007h,034h	; d71b
	defb 01dh,010h,008h,034h	; d71f
	defb 01dh,010h,009h,034h	; d723
	defb 01dh,010h,00ah,034h	; d727
	defb 01dh,010h,00bh,034h	; d72b
	defb 01dh,010h,00ch,034h	; d72f
	defb 01dh,010h,00dh,034h	; d733
	defb 01dh,010h,00eh,034h	; d737
	defb 01dh,010h,00fh,034h	; d73b
	defb 04dh,00ah,0f4h,02ch	; d73f
	defb 04dh,00ah,0f4h,02ah	; d743
	defb 01dh,090h,0f4h,034h	; d747
	defb 01dh,0a0h,0f4h,034h	; d74b
	defb 03ah,00ah,0a1h,01dh	; d74f
	defb 01eh,00ah,046h,01dh	; d753
	defb 029h,003h,046h,01dh	; d757
	defb 01eh,06ah,046h,01dh	; d75b
	defb 026h,06ah,0c6h,01dh	; d75f
	defb 026h,00ah,0c6h,01dh	; d763
	defb 00dh,003h,013h,01dh	; d767
	defb 01dh,0b0h,0c1h,034h	; d76b

; ----------------------------------------------------------------------
; DATOS posturas: Las 29 posturas del coche: la figura, la x y la altura de
;   cada pieza
;   0xd76f..0xd8cd  (350 bytes)
DATA_posturas:
	defb 00ch,000h	; d76f
	defb 08fh,000h,001h,090h,028h,001h,091h,000h,007h,093h,00dh,016h	; d771  ....(.......
	defb 000h,000h,001h,000h,028h,001h,00ah,000h,007h,000h,00dh,016h	; d77d  ....(.......
	defb 000h,000h,001h,000h,027h,009h,009h,001h,00bh,000h,009h,019h	; d789  ....'.......
	defb 000h,000h,008h,000h,026h,001h,00bh,005h,00ah,000h,010h,01bh	; d795  ....&.......
	defb 000h,000h,006h,000h,028h,000h,00bh,005h,008h,000h,010h,018h	; d7a1  ....(.......
	defb 000h,000h,008h,000h,026h,000h,00bh,005h,00ah,000h,010h,01bh	; d7ad  ....&.......
	defb 00dh,000h,001h,000h,028h,000h,00ah,001h,006h,000h,00dh,015h	; d7b9  ....(.......
	defb 00dh,000h,001h,000h,029h,001h,00ah,000h,006h,000h,00dh,015h	; d7c5  ....).......
	defb 00dh,000h,001h,000h,02ah,001h,00ah,000h,006h,000h,00dh,015h	; d7d1  ....*.......
	defb 000h,000h,001h,000h,027h,007h,00ah,001h,00bh,000h,00fh,018h	; d7dd  ....'.......
	defb 000h,000h,004h,000h,028h,001h,00ah,000h,007h,000h,00dh,016h	; d7e9  ....(.......
	defb 080h,000h,001h,09dh,012h,005h,080h,000h,007h,080h,00dh,016h	; d7f5  ............
	defb 09dh,017h,00ah,000h,000h,000h,09dh,00eh,00eh,000h,000h,000h	; d801  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,09dh,01eh,012h	; d80d  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d819  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d825  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d831  ............
	defb 000h,000h,000h,09dh,017h,01eh,000h,000h,000h,000h,000h,000h	; d83d  ............
	defb 09dh,028h,005h,000h,000h,000h,09dh,00ah,014h,000h,000h,000h	; d849  .(..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,09dh,019h,00fh	; d855  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d861  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d86d  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d879  ............
	defb 000h,000h,000h,09dh,005h,017h,000h,000h,000h,000h,000h,000h	; d885  ............
	defb 09dh,00fh,014h,000h,000h,000h,000h,000h,000h,09dh,01bh,00ah	; d891  ............
	defb 000h,000h,000h,000h,000h,000h,09dh,032h,00ah,000h,000h,000h	; d89d  .......2....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d8a9  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d8b5  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d8c1  ............

; ----------------------------------------------------------------------
; DATOS tabla_guiones: Los 127 guiones
;   0xd8cd..0xd9cb  (254 bytes)
DATA_tabla_guiones:
	defw 0d9cbh,0d9d0h,0d9d5h,0d9dah,0d9f7h,0da14h,0da35h,0da56h	; d8cd
	defw 0da67h,0da78h,0da95h,0da9ah,0da9fh,0dabch,0dad9h,0daf6h	; d8dd
	defw 0db03h,0db08h,0db0dh,0db16h,0db1bh,0db20h,0db25h,0db2ah	; d8ed
	defw 0db2fh,0db34h,0db39h,0db3eh,0db43h,0db54h,0db71h,0db82h	; d8fd
	defw 0dbafh,0dbf0h,0dc1dh,0dc22h,0dc27h,0dc2ch,0dc31h,0dc36h	; d90d
	defw 0dc3bh,0dc40h,0dc45h,0dc4ah,0dc4fh,0dc54h,0dc5dh,0dc72h	; d91d
	defw 0dc83h,0dc88h,0dc8dh,0dc92h,0dc97h,0dc9ch,0dca9h,0dcb6h	; d92d
	defw 0dcbbh,0dcc0h,0dcc5h,0dccah,0dccfh,0dcd4h,0dcd9h,0dd06h	; d93d
	defw 0dd2fh,0dd34h,0dd3dh,0dd46h,0dd4bh,0dd50h,0dd55h,0dd76h	; d94d
	defw 0dd7bh,0dd80h,0dda1h,0ddaah,0ddbbh,0ddc0h,0ddc5h,0dde6h	; d95d
	defw 0de33h,0de80h,0de85h,0de8ah,0de8fh,0deb0h,0deb5h,0debah	; d96d
	defw 0debfh,0dec4h,0dec9h,0deceh,0ded3h,0ded8h,0df75h,0e00eh	; d97d
	defw 0e033h,0e05ch,0e081h,0e0aah,0e0afh,0e0b4h,0e0b9h,0e0beh	; d98d
	defw 0e0c3h,0e0c8h,0e0cdh,0e0d2h,0e0d7h,0e0dch,0e0e1h,0e0e6h	; d99d
	defw 0e0ebh,0e0f0h,0e0f5h,0e0fah,0e0ffh,0e104h,0e125h,0e12ah	; d9ad
	defw 0e12fh,0e134h,0e15dh,0e162h,0e177h,0e17ch,0e181h	; d9bd

; ----------------------------------------------------------------------
; DATOS guiones: Pasos de cuatro bytes: cuadros, figura, avance y subida
;   0xd9cb..0xe186  (1979 bytes)
DATA_guiones:
	defb 001h,000h,000h,000h	; d9cb
	defb 000h,042h,001h,000h	; d9cf
	defb 000h,000h,042h,002h	; d9d3
	defb 000h,0fch,000h,001h	; d9d7
	defb 002h,000h,008h,001h	; d9db
	defb 002h,000h,004h,001h	; d9df
	defb 001h,000h,002h,003h	; d9e3
	defb 002h,000h,0fdh,001h	; d9e7
	defb 007h,000h,0fdh,001h	; d9eb
	defb 008h,000h,000h,042h	; d9ef
	defb 009h,000h,0feh,082h	; d9f3
	defb 002h,003h,005h,002h	; d9f7
	defb 002h,003h,005h,002h	; d9fb
	defb 001h,004h,003h,0ffh	; d9ff
	defb 002h,005h,001h,0ffh	; da03
	defb 002h,007h,000h,0ffh	; da07
	defb 001h,009h,000h,0ffh	; da0b
	defb 042h,007h,000h,0ffh	; da0f
	defb 082h,003h,003h,005h	; da13
	defb 005h,002h,003h,005h	; da17
	defb 002h,003h,004h,003h	; da1b
	defb 0ffh,002h,005h,001h	; da1f
	defb 0ffh,002h,007h,000h	; da23
	defb 0ffh,001h,008h,000h	; da27
	defb 0ffh,001h,009h,000h	; da2b
	defb 0ffh,042h,007h,000h	; da2f
	defb 0feh,082h,004h,003h	; da33
	defb 005h,007h,002h,003h	; da37
	defb 005h,004h,004h,004h	; da3b
	defb 003h,0ffh,002h,005h	; da3f
	defb 001h,0ffh,002h,007h	; da43
	defb 000h,0ffh,001h,008h	; da47
	defb 000h,0ffh,001h,009h	; da4b
	defb 000h,0fbh,042h,007h	; da4f
	defb 000h,0fch,082h,003h	; da53
	defb 00ah,0f8h,000h,002h	; da57
	defb 003h,0fbh,001h,001h	; da5b
	defb 007h,0fch,001h,001h	; da5f
	defb 001h,0fdh,0fdh,082h	; da63
	defb 002h,00ah,0f4h,004h	; da67
	defb 004h,007h,0fbh,003h	; da6b
	defb 002h,001h,0fah,0ffh	; da6f
	defb 001h,002h,0feh,0fdh	; da73
	defb 082h,002h,00ah,0f0h	; da77
	defb 002h,002h,005h,0f8h	; da7b
	defb 001h,001h,005h,0f8h	; da7f
	defb 001h,002h,004h,0fbh	; da83
	defb 001h,001h,007h,0fah	; da87
	defb 0ffh,001h,00bh,0fch	; da8b
	defb 0ffh,003h,002h,0fch	; da8f
	defb 0ffh,082h,001h,000h	; da93
	defb 000h,000h,000h,001h	; da97
	defb 000h,000h,000h,000h	; da9b
	defb 001h,000h,000h,00ch	; da9f
	defb 001h,000h,0ffh,008h	; daa3
	defb 001h,000h,0ffh,005h	; daa7
	defb 001h,000h,0feh,004h	; daab
	defb 001h,000h,0feh,003h	; daaf
	defb 001h,000h,0fdh,002h	; dab3
	defb 001h,000h,0fdh,001h	; dab7
	defb 000h,001h,000h,000h	; dabb
	defb 00ch,001h,000h,0feh	; dabf
	defb 008h,001h,000h,0feh	; dac3
	defb 005h,001h,000h,0fdh	; dac7
	defb 004h,001h,000h,0fdh	; dacb
	defb 003h,001h,000h,0fch	; dacf
	defb 002h,001h,000h,0fch	; dad3
	defb 001h,000h,001h,000h	; dad7
	defb 000h,00ch,001h,000h	; dadb
	defb 0ffh,008h,001h,000h	; dadf
	defb 0feh,005h,001h,000h	; dae3
	defb 0fdh,004h,001h,000h	; dae7
	defb 004h,003h,001h,000h	; daeb
	defb 0fbh,002h,001h,000h	; daef
	defb 0fah,001h,000h,001h	; daf3
	defb 00dh,000h,000h,001h	; daf7
	defb 00eh,000h,000h,001h	; dafb
	defb 00ch,000h,000h,08fh	; daff
	defb 001h,00ch,000h,000h	; db03
	defb 08fh,001h,00ah,000h	; db07
	defb 000h,092h,001h,000h	; db0b
	defb 000h,001h,001h,000h	; db0f
	defb 000h,0ffh,092h,001h	; db13
	defb 001h,000h,000h,092h	; db17
	defb 001h,000h,00ah,000h	; db1b
	defb 094h,001h,000h,008h	; db1f
	defb 008h,095h,001h,000h	; db23
	defb 000h,008h,096h,001h	; db27
	defb 000h,0f8h,008h,097h	; db2b
	defb 001h,000h,0f8h,000h	; db2f
	defb 098h,042h,000h,0f8h	; db33
	defb 0f8h,09ch,042h,000h	; db37
	defb 000h,0f8h,09ch,042h	; db3b
	defb 000h,008h,0f8h,09ch	; db3f
	defb 001h,017h,0f8h,000h	; db43
	defb 001h,018h,000h,000h	; db47
	defb 001h,017h,000h,000h	; db4b
	defb 001h,07fh,000h,000h	; db4f
	defb 000h,001h,017h,0f8h	; db53
	defb 000h,001h,018h,000h	; db57
	defb 000h,001h,019h,000h	; db5b
	defb 000h,001h,01ah,000h	; db5f
	defb 000h,001h,01bh,000h	; db63
	defb 000h,001h,01ch,000h	; db67
	defb 000h,001h,07fh,000h	; db6b
	defb 000h,000h,002h,006h	; db6f
	defb 002h,002h,001h,00bh	; db73
	defb 002h,003h,001h,009h	; db77
	defb 000h,0fbh,042h,007h	; db7b
	defb 000h,0fch,082h,001h	; db7f
	defb 001h,0f8h,003h,001h	; db83
	defb 002h,0f8h,003h,001h	; db87
	defb 003h,0f8h,003h,001h	; db8b
	defb 004h,0f8h,003h,001h	; db8f
	defb 005h,0f8h,003h,001h	; db93
	defb 006h,0f8h,003h,001h	; db97
	defb 007h,0f8h,002h,001h	; db9b
	defb 008h,0f8h,002h,001h	; db9f
	defb 001h,0f8h,003h,001h	; dba3
	defb 002h,0f8h,003h,001h	; dba7
	defb 003h,0f8h,003h,000h	; dbab
	defb 001h,001h,0f8h,003h	; dbaf
	defb 001h,002h,0f8h,003h	; dbb3
	defb 001h,003h,0f8h,003h	; dbb7
	defb 001h,004h,0f8h,003h	; dbbb
	defb 001h,005h,0f8h,003h	; dbbf
	defb 001h,006h,0f8h,003h	; dbc3
	defb 001h,007h,0f8h,002h	; dbc7
	defb 001h,008h,0f8h,001h	; dbcb
	defb 001h,001h,0f8h,0ffh	; dbcf
	defb 001h,002h,0f8h,0feh	; dbd3
	defb 001h,003h,0f8h,0fdh	; dbd7
	defb 001h,004h,0f8h,0fdh	; dbdb
	defb 001h,005h,0f8h,0fdh	; dbdf
	defb 001h,006h,0f8h,0fdh	; dbe3
	defb 001h,007h,0f8h,0fdh	; dbe7
	defb 001h,008h,0f8h,0fdh	; dbeb
	defb 000h,001h,001h,008h	; dbef
	defb 003h,001h,002h,008h	; dbf3
	defb 003h,001h,003h,008h	; dbf7
	defb 003h,001h,004h,008h	; dbfb
	defb 003h,001h,005h,008h	; dbff
	defb 003h,001h,006h,008h	; dc03
	defb 003h,001h,007h,008h	; dc07
	defb 002h,001h,008h,008h	; dc0b
	defb 002h,001h,001h,008h	; dc0f
	defb 003h,001h,002h,008h	; dc13
	defb 003h,001h,003h,008h	; dc17
	defb 003h,000h,005h,000h	; dc1b
	defb 006h,000h,000h,005h	; dc1f
	defb 000h,004h,000h,000h	; dc23
	defb 001h,0a7h,000h,000h	; dc27
	defb 000h,001h,0a8h,000h	; dc2b
	defb 000h,000h,001h,0a9h	; dc2f
	defb 000h,000h,000h,001h	; dc33
	defb 0a1h,000h,000h,0adh	; dc37
	defb 001h,0a2h,000h,000h	; dc3b
	defb 0adh,001h,0a3h,000h	; dc3f
	defb 000h,0aeh,001h,0a4h	; dc43
	defb 000h,000h,0afh,001h	; dc47
	defb 0a5h,000h,000h,0aeh	; dc4b
	defb 001h,0a6h,000h,000h	; dc4f
	defb 0afh,004h,000h,005h	; dc53
	defb 002h,004h,000h,005h	; dc57
	defb 0feh,0adh,004h,000h	; dc5b
	defb 005h,002h,004h,000h	; dc5f
	defb 005h,0feh,002h,000h	; dc63
	defb 000h,0feh,003h,000h	; dc67
	defb 002h,000h,003h,000h	; dc6b
	defb 002h,002h,0aeh,007h	; dc6f
	defb 000h,006h,0fch,003h	; dc73
	defb 000h,002h,000h,007h	; dc77
	defb 000h,006h,004h,003h	; dc7b
	defb 000h,002h,000h,0afh	; dc7f
	defb 001h,09ah,000h,000h	; dc83
	defb 0bfh,006h,09ah,000h	; dc87
	defb 000h,0bfh,001h,081h	; dc8b
	defb 000h,000h,000h,00bh	; dc8f
	defb 09ah,000h,000h,0bfh	; dc93
	defb 001h,07fh,000h,000h	; dc97
	defb 000h,008h,08dh,008h	; dc9b
	defb 000h,002h,08eh,00ah	; dc9f
	defb 000h,003h,08dh,000h	; dca3
	defb 000h,0b5h,008h,08fh	; dca7
	defb 008h,000h,002h,000h	; dcab
	defb 00ah,000h,003h,000h	; dcaf
	defb 000h,000h,0b6h,001h	; dcb3
	defb 083h,000h,000h,000h	; dcb7
	defb 001h,084h,000h,000h	; dcbb
	defb 000h,001h,085h,000h	; dcbf
	defb 000h,000h,001h,095h	; dcc3
	defb 000h,000h,000h,001h	; dcc7
	defb 090h,000h,000h,000h	; dccb
	defb 001h,091h,000h,000h	; dccf
	defb 000h,001h,098h,000h	; dcd3
	defb 000h,000h,001h,099h	; dcd7
	defb 000h,000h,008h,000h	; dcdb
	defb 001h,000h,008h,000h	; dcdf
	defb 001h,002h,002h,096h	; dce3
	defb 000h,000h,008h,099h	; dce7
	defb 001h,000h,008h,000h	; dceb
	defb 001h,0feh,008h,000h	; dcef
	defb 001h,000h,008h,000h	; dcf3
	defb 001h,002h,002h,096h	; dcf7
	defb 000h,000h,008h,099h	; dcfb
	defb 001h,000h,008h,000h	; dcff
	defb 001h,0feh,0beh,008h	; dd03
	defb 044h,001h,000h,008h	; dd07
	defb 045h,001h,002h,002h	; dd0b
	defb 044h,000h,000h,008h	; dd0f
	defb 000h,001h,000h,008h	; dd13
	defb 046h,001h,0feh,008h	; dd17
	defb 045h,001h,000h,008h	; dd1b
	defb 045h,001h,002h,002h	; dd1f
	defb 044h,000h,000h,008h	; dd23
	defb 044h,001h,000h,008h	; dd27
	defb 046h,001h,0feh,0bfh	; dd2b
	defb 001h,082h,000h,000h	; dd2f
	defb 000h,004h,095h,001h	; dd33
	defb 001h,004h,000h,0ffh	; dd37
	defb 0ffh,0c1h,006h,095h	; dd3b
	defb 001h,001h,004h,000h	; dd3f
	defb 0ffh,0ffh,0c2h,001h	; dd43
	defb 0aah,000h,000h,000h	; dd47
	defb 001h,0abh,000h,000h	; dd4b
	defb 000h,001h,092h,000h	; dd4f
	defb 0ffh,000h,005h,094h	; dd53
	defb 00fh,000h,003h,000h	; dd57
	defb 00ah,0feh,003h,0afh	; dd5b
	defb 00fh,0ffh,001h,094h	; dd5f
	defb 000h,000h,002h,000h	; dd63
	defb 006h,000h,005h,000h	; dd67
	defb 002h,001h,003h,000h	; dd6b
	defb 00ch,001h,003h,000h	; dd6f
	defb 0feh,000h,0c6h,001h	; dd73
	defb 0d1h,000h,000h,000h	; dd77
	defb 003h,093h,0ech,000h	; dd7b
	defb 0c9h,002h,000h,0ffh	; dd7f
	defb 0fch,002h,000h,0ffh	; dd83
	defb 0feh,002h,000h,0ffh	; dd87
	defb 003h,002h,000h,0ffh	; dd8b
	defb 002h,004h,000h,001h	; dd8f
	defb 004h,001h,09bh,001h	; dd93
	defb 002h,004h,093h,001h	; dd97
	defb 0fdh,002h,000h,0ffh	; dd9b
	defb 0feh,0c8h,006h,095h	; dd9f
	defb 001h,001h,004h,000h	; dda3
	defb 0ffh,0ffh,0cah,003h	; dda7
	defb 000h,0fch,002h,003h	; ddab
	defb 000h,0fdh,001h,003h	; ddaf
	defb 000h,0feh,0ffh,003h	; ddb3
	defb 000h,0ffh,0feh,09ah	; ddb7
	defb 006h,000h,0f4h,000h	; ddbb
	defb 09ah,006h,000h,0f4h	; ddbf
	defb 000h,09bh,005h,0c6h	; ddc3
	defb 00fh,000h,003h,000h	; ddc7
	defb 00ah,0feh,003h,000h	; ddcb
	defb 00fh,0ffh,002h,000h	; ddcf
	defb 000h,000h,002h,000h	; ddd3
	defb 006h,000h,005h,000h	; ddd7
	defb 002h,001h,003h,000h	; dddb
	defb 00ch,001h,003h,000h	; dddf
	defb 0feh,000h,0ceh,042h	; dde3
	defb 000h,000h,0fch,001h	; dde7
	defb 00ch,000h,000h,001h	; ddeb
	defb 00dh,000h,000h,001h	; ddef
	defb 00eh,000h,000h,001h	; ddf3
	defb 00fh,000h,000h,001h	; ddf7
	defb 010h,000h,000h,001h	; ddfb
	defb 011h,000h,000h,001h	; ddff
	defb 012h,000h,000h,001h	; de03
	defb 013h,000h,000h,001h	; de07
	defb 014h,000h,000h,001h	; de0b
	defb 015h,000h,000h,001h	; de0f
	defb 016h,000h,000h,001h	; de13
	defb 017h,000h,000h,001h	; de17
	defb 018h,000h,000h,001h	; de1b
	defb 019h,000h,000h,002h	; de1f
	defb 01ah,000h,000h,002h	; de23
	defb 01bh,000h,000h,002h	; de27
	defb 01ch,000h,000h,002h	; de2b
	defb 01dh,000h,000h,000h	; de2f
	defb 003h,097h,0f6h,000h	; de33
	defb 005h,000h,005h,0feh	; de37
	defb 006h,000h,0ffh,000h	; de3b
	defb 004h,000h,0feh,0fbh	; de3f
	defb 004h,000h,001h,000h	; de43
	defb 007h,000h,004h,003h	; de47
	defb 004h,000h,000h,002h	; de4b
	defb 001h,0ach,0ffh,005h	; de4f
	defb 005h,097h,00ah,003h	; de53
	defb 004h,000h,000h,000h	; de57
	defb 008h,000h,0fah,002h	; de5b
	defb 001h,0ach,000h,000h	; de5f
	defb 001h,097h,000h,0fdh	; de63
	defb 005h,000h,000h,0fdh	; de67
	defb 003h,000h,000h,000h	; de6b
	defb 004h,000h,0feh,0fdh	; de6f
	defb 001h,0ach,000h,0ffh	; de73
	defb 001h,097h,000h,000h	; de77
	defb 014h,000h,0f6h,003h	; de7b
	defb 000h,001h,09ch,000h	; de7f
	defb 000h,099h,001h,09dh	; de83
	defb 000h,000h,09ah,001h	; de87
	defb 09eh,000h,000h,09bh	; de8b
	defb 001h,09fh,000h,0ffh	; de8f
	defb 002h,02bh,0f8h,0ffh	; de93
	defb 002h,02ch,0f8h,0ffh	; de97
	defb 002h,02dh,0f8h,0ffh	; de9b
	defb 002h,02ah,0f8h,0ffh	; de9f
	defb 002h,02bh,0f8h,0ffh	; dea3
	defb 002h,02ch,0f8h,0ffh	; dea7
	defb 002h,02dh,0f8h,0ffh	; deab
	defb 098h,001h,0a0h,000h	; deaf
	defb 000h,09ah,001h,086h	; deb3
	defb 000h,000h,000h,001h	; deb7
	defb 087h,000h,000h,000h	; debb
	defb 001h,088h,000h,000h	; debf
	defb 000h,001h,089h,000h	; dec3
	defb 000h,000h,001h,08ah	; dec7
	defb 000h,000h,000h,001h	; decb
	defb 08bh,000h,000h,000h	; decf
	defb 001h,08ch,000h,000h	; ded3
	defb 000h,001h,0b0h,000h	; ded7
	defb 000h,00bh,000h,001h	; dedb
	defb 000h,001h,036h,003h	; dedf
	defb 000h,001h,037h,003h	; dee3
	defb 000h,001h,038h,003h	; dee7
	defb 000h,001h,036h,003h	; deeb
	defb 000h,001h,037h,002h	; deef
	defb 001h,001h,038h,002h	; def3
	defb 001h,001h,036h,002h	; def7
	defb 001h,001h,037h,000h	; defb
	defb 0feh,001h,038h,000h	; deff
	defb 0feh,001h,036h,000h	; df03
	defb 0feh,001h,037h,000h	; df07
	defb 0feh,001h,038h,000h	; df0b
	defb 0feh,001h,036h,0ffh	; df0f
	defb 000h,001h,037h,0ffh	; df13
	defb 000h,001h,038h,0ffh	; df17
	defb 000h,001h,036h,0ffh	; df1b
	defb 000h,001h,037h,000h	; df1f
	defb 000h,001h,037h,000h	; df23
	defb 000h,001h,037h,000h	; df27
	defb 000h,001h,037h,000h	; df2b
	defb 000h,001h,038h,002h	; df2f
	defb 001h,001h,036h,002h	; df33
	defb 001h,001h,037h,002h	; df37
	defb 001h,001h,038h,002h	; df3b
	defb 001h,001h,036h,002h	; df3f
	defb 001h,001h,037h,002h	; df43
	defb 001h,001h,038h,002h	; df47
	defb 001h,001h,036h,002h	; df4b
	defb 001h,001h,037h,000h	; df4f
	defb 000h,001h,038h,000h	; df53
	defb 000h,001h,036h,000h	; df57
	defb 000h,001h,037h,000h	; df5b
	defb 000h,001h,038h,000h	; df5f
	defb 000h,001h,036h,000h	; df63
	defb 000h,001h,037h,000h	; df67
	defb 000h,001h,038h,000h	; df6b
	defb 000h,001h,036h,000h	; df6f
	defb 000h,0ddh,001h,0b0h	; df73
	defb 000h,000h,001h,036h	; df77
	defb 003h,000h,001h,037h	; df7b
	defb 003h,000h,001h,038h	; df7f
	defb 003h,000h,001h,036h	; df83
	defb 003h,000h,001h,037h	; df87
	defb 002h,001h,001h,038h	; df8b
	defb 002h,001h,001h,036h	; df8f
	defb 002h,001h,001h,037h	; df93
	defb 000h,0feh,001h,038h	; df97
	defb 000h,0feh,001h,036h	; df9b
	defb 000h,0feh,001h,037h	; df9f
	defb 000h,0feh,001h,038h	; dfa3
	defb 000h,0feh,001h,036h	; dfa7
	defb 0ffh,000h,001h,037h	; dfab
	defb 0ffh,000h,001h,038h	; dfaf
	defb 0ffh,000h,001h,036h	; dfb3
	defb 0ffh,000h,001h,037h	; dfb7
	defb 000h,000h,001h,037h	; dfbb
	defb 000h,000h,001h,037h	; dfbf
	defb 000h,000h,001h,037h	; dfc3
	defb 000h,000h,001h,038h	; dfc7
	defb 002h,001h,001h,036h	; dfcb
	defb 002h,001h,001h,037h	; dfcf
	defb 002h,001h,001h,038h	; dfd3
	defb 002h,001h,001h,036h	; dfd7
	defb 002h,001h,001h,037h	; dfdb
	defb 002h,001h,001h,038h	; dfdf
	defb 002h,001h,001h,036h	; dfe3
	defb 002h,001h,001h,037h	; dfe7
	defb 000h,000h,001h,038h	; dfeb
	defb 000h,000h,001h,036h	; dfef
	defb 000h,000h,001h,037h	; dff3
	defb 000h,000h,001h,038h	; dff7
	defb 000h,000h,001h,036h	; dffb
	defb 000h,000h,001h,037h	; dfff
	defb 000h,000h,001h,038h	; e003
	defb 000h,000h,001h,036h	; e007
	defb 000h,000h,0ddh,001h	; e00b
	defb 0b5h,000h,000h,004h	; e00f
	defb 000h,003h,000h,003h	; e013
	defb 000h,002h,001h,005h	; e017
	defb 000h,000h,0feh,004h	; e01b
	defb 000h,0ffh,0feh,004h	; e01f
	defb 000h,000h,002h,008h	; e023
	defb 000h,002h,001h,005h	; e027
	defb 000h,000h,000h,004h	; e02b
	defb 000h,000h,000h,0e0h	; e02f
	defb 001h,0b5h,000h,000h	; e033
	defb 00bh,000h,001h,000h	; e037
	defb 004h,000h,003h,000h	; e03b
	defb 003h,000h,002h,001h	; e03f
	defb 005h,000h,000h,0feh	; e043
	defb 004h,000h,0ffh,0feh	; e047
	defb 004h,000h,000h,002h	; e04b
	defb 008h,000h,002h,001h	; e04f
	defb 005h,000h,000h,000h	; e053
	defb 004h,000h,000h,000h	; e057
	defb 0e0h,001h,0b6h,000h	; e05b
	defb 000h,004h,000h,003h	; e05f
	defb 000h,003h,000h,002h	; e063
	defb 001h,005h,000h,000h	; e067
	defb 0feh,004h,0b3h,0ffh	; e06b
	defb 0feh,004h,0b6h,000h	; e06f
	defb 002h,008h,000h,002h	; e073
	defb 001h,005h,000h,000h	; e077
	defb 000h,004h,000h,000h	; e07b
	defb 000h,0e2h,001h,0b6h	; e07f
	defb 000h,000h,00bh,000h	; e083
	defb 001h,000h,004h,000h	; e087
	defb 003h,000h,003h,000h	; e08b
	defb 002h,001h,005h,000h	; e08f
	defb 000h,0feh,004h,0b3h	; e093
	defb 0ffh,0feh,004h,0b6h	; e097
	defb 000h,002h,008h,000h	; e09b
	defb 002h,001h,005h,000h	; e09f
	defb 000h,000h,004h,000h	; e0a3
	defb 000h,000h,0e2h,005h	; e0a7
	defb 000h,000h,000h,0c8h	; e0ab
	defb 001h,0b7h,000h,000h	; e0af
	defb 000h,001h,0b8h,000h	; e0b3
	defb 000h,000h,001h,0b9h	; e0b7
	defb 000h,000h,000h,001h	; e0bb
	defb 0bah,000h,000h,000h	; e0bf
	defb 001h,0bbh,000h,000h	; e0c3
	defb 000h,001h,0bch,000h	; e0c7
	defb 000h,000h,001h,0bdh	; e0cb
	defb 000h,000h,000h,001h	; e0cf
	defb 0beh,000h,000h,000h	; e0d3
	defb 001h,0bfh,000h,000h	; e0d7
	defb 000h,001h,0c0h,000h	; e0db
	defb 000h,000h,001h,0c1h	; e0df
	defb 000h,000h,000h,001h	; e0e3
	defb 0c2h,000h,000h,000h	; e0e7
	defb 001h,0c3h,000h,000h	; e0eb
	defb 000h,001h,0c4h,000h	; e0ef
	defb 000h,000h,001h,0c5h	; e0f3
	defb 000h,000h,000h,000h	; e0f7
	defb 0a4h,000h,000h,0aah	; e0fb
	defb 000h,0a6h,000h,000h	; e0ff
	defb 0afh,002h,0c7h,0ffh	; e103
	defb 0fch,002h,000h,0ffh	; e107
	defb 0feh,002h,000h,0ffh	; e10b
	defb 003h,002h,000h,0ffh	; e10f
	defb 002h,004h,000h,001h	; e113
	defb 004h,001h,000h,001h	; e117
	defb 002h,004h,000h,001h	; e11b
	defb 0fdh,002h,000h,0ffh	; e11f
	defb 0feh,0f5h,001h,0c8h	; e123
	defb 000h,000h,000h,001h	; e127
	defb 0c9h,000h,000h,000h	; e12b
	defb 001h,0cah,000h,000h	; e12f
	defb 09ah,010h,0cbh,000h	; e133
	defb 000h,001h,0cdh,000h	; e137
	defb 000h,001h,0cbh,000h	; e13b
	defb 000h,001h,01fh,000h	; e13f
	defb 000h,001h,020h,000h	; e143
	defb 000h,001h,021h,000h	; e147
	defb 000h,008h,022h,000h	; e14b
	defb 000h,001h,021h,000h	; e14f
	defb 000h,001h,020h,000h	; e153
	defb 000h,001h,01fh,000h	; e157
	defb 000h,0f9h,001h,0cch	; e15b
	defb 000h,000h,000h,010h	; e15f
	defb 0cfh,000h,000h,002h	; e163
	defb 0ceh,000h,000h,001h	; e167
	defb 0cfh,000h,000h,001h	; e16b
	defb 0ceh,000h,000h,001h	; e16f
	defb 0cfh,000h,000h,0fbh	; e173
	defb 001h,0d0h,000h,000h	; e177
	defb 000h,010h,09ah,000h	; e17b
	defb 000h,0bfh,015h,09ah	; e17f
	defb 000h,000h,0bfh	; e183

; ----------------------------------------------------------------------
; DATOS bocas: De donde sale la bala en cada direccion: figura, x, altura y
;   guion
;   0xe186..0xe1a8  (34 bytes)
DATA_bocas:
	defb 004h,000h	; e186
	defb 00fh,022h,00ah,014h	; e188
	defb 010h,01dh,019h,015h	; e18c
	defb 011h,00bh,01bh,016h	; e190
	defb 012h,0fch,017h,017h	; e194
	defb 013h,0f5h,00ah,018h	; e198
	defb 014h,0fbh,0fah,019h	; e19c
	defb 015h,00ah,0f7h,01ah	; e1a0
	defb 016h,018h,0f9h,01bh	; e1a4

; ----------------------------------------------------------------------
; DATOS mapa_11: El fondo de la fase 1, zona 1: un bloque por tramo
;   0xe1a8..0xe1c9  (33 bytes)
DATA_mapa_11:
	defb 001h,001h,015h,016h,017h,018h,019h,01ah,001h,001h,018h,005h,019h,01ah,015h,016h	; e1a8  ................
	defb 017h,005h,001h,018h,019h,016h,017h,003h,001h,001h,001h,001h,001h,001h,001h,001h	; e1b8  ................
	defb 001h	; e1c8

; ----------------------------------------------------------------------
; DATOS mapa_12: Fase 1, zona 2
;   0xe1c9..0xe1e8  (31 bytes)
DATA_mapa_12:
	defb 001h,001h,015h,016h,017h,018h,019h,01ah,001h,001h,018h,005h,019h,01ah,015h,016h	; e1c9  ................
	defb 017h,005h,001h,015h,018h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; e1d9  ...............

; ----------------------------------------------------------------------
; DATOS mapa_21: Fase 2, zona 1
;   0xe1e8..0xe212  (42 bytes)
DATA_mapa_21:
	defb 00eh,00fh,010h,011h,00bh,011h,00fh,010h,00dh,001h,001h,001h,001h,001h,001h,00eh	; e1e8  ................
	defb 00fh,010h,011h,00bh,00fh,010h,00dh,001h,002h,003h,004h,012h,013h,012h,007h,001h	; e1f8  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; e208  ..........

; ----------------------------------------------------------------------
; DATOS mapa_22: Fase 2, zona 2
;   0xe212..0xe233  (33 bytes)
DATA_mapa_22:
	defb 006h,014h,012h,013h,010h,014h,012h,013h,011h,00bh,00dh,001h,00eh,00dh,001h,001h	; e212  ................
	defb 001h,004h,011h,012h,013h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; e222  ................
	defb 001h	; e232

; ----------------------------------------------------------------------
; DATOS mapa_31: Fase 3, zona 1
;   0xe233..0xe25c  (41 bytes)
DATA_mapa_31:
	defb 006h,005h,001h,017h,007h,008h,009h,007h,00ah,00bh,00ch,014h,00bh,009h,00ah,00ch	; e233  ................
	defb 014h,009h,008h,009h,00ah,00bh,00ch,002h,001h,006h,005h,001h,007h,008h,001h,001h	; e243  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h	; e253  .........

; ----------------------------------------------------------------------
; DATOS mapa_32: Fase 3, zona 2
;   0xe25c..0xe284  (40 bytes)
DATA_mapa_32:
	defb 007h,008h,001h,001h,001h,001h,001h,001h,009h,008h,007h,006h,005h,001h,001h,007h	; e25c  ................
	defb 008h,009h,007h,00ah,00bh,00ch,014h,00bh,009h,00ah,00ch,014h,009h,008h,009h,008h	; e26c  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; e27c  ........

; ----------------------------------------------------------------------
; DATOS cajas_figuras: La caja de choque de cada figura: x, altura, ancho y
;   alto
;   0xe284..0xe412  (398 bytes)
DATA_cajas_figuras:
	defb 004h,000h	; e284
	defb 009h,002h,017h,011h	; e286
	defb 00ah,003h,014h,014h	; e28a
	defb 00ch,003h,00dh,017h	; e28e
	defb 002h,002h,016h,014h	; e292
	defb 000h,003h,018h,011h	; e296
	defb 005h,003h,018h,012h	; e29a
	defb 009h,000h,00fh,013h	; e29e
	defb 00ah,003h,018h,012h	; e2a2
	defb 000h,007h,000h,016h	; e2a6
	defb 008h,004h,02eh,015h	; e2aa
	defb 003h,008h,02eh,016h	; e2ae
	defb 001h,001h,00fh,00fh	; e2b2
	defb 001h,001h,00fh,00fh	; e2b6
	defb 001h,001h,00fh,00fh	; e2ba
	defb 000h,001h,008h,004h	; e2be
	defb 000h,000h,008h,008h	; e2c2
	defb 003h,000h,004h,008h	; e2c6
	defb 000h,000h,008h,008h	; e2ca
	defb 000h,001h,008h,004h	; e2ce
	defb 000h,000h,008h,008h	; e2d2
	defb 003h,000h,004h,008h	; e2d6
	defb 000h,000h,008h,008h	; e2da
	defb 000h,000h,000h,000h	; e2de
	defb 000h,000h,000h,000h	; e2e2
	defb 000h,000h,000h,000h	; e2e6
	defb 000h,000h,000h,000h	; e2ea
	defb 000h,000h,000h,000h	; e2ee
	defb 000h,000h,000h,000h	; e2f2
	defb 000h,000h,000h,000h	; e2f6
	defb 000h,000h,028h,018h	; e2fa
	defb 000h,000h,028h,018h	; e2fe
	defb 000h,000h,028h,018h	; e302
	defb 000h,000h,028h,023h	; e306
	defb 000h,000h,028h,00eh	; e30a
	defb 000h,000h,018h,017h	; e30e
	defb 004h,000h,018h,014h	; e312
	defb 000h,000h,014h,019h	; e316
	defb 000h,000h,040h,017h	; e31a
	defb 000h,000h,024h,01eh	; e31e
	defb 000h,000h,022h,01eh	; e322
	defb 000h,000h,060h,019h	; e326
	defb 002h,001h,01ah,007h	; e32a
	defb 002h,001h,01ah,007h	; e32e
	defb 002h,001h,01ah,007h	; e332
	defb 002h,001h,01ah,007h	; e336
	defb 002h,000h,01eh,018h	; e33a
	defb 000h,000h,010h,00eh	; e33e
	defb 000h,000h,016h,018h	; e342
	defb 002h,000h,014h,018h	; e346
	defb 000h,000h,040h,01eh	; e34a
	defb 001h,001h,006h,006h	; e34e
	defb 000h,000h,018h,017h	; e352
	defb 000h,000h,018h,017h	; e356
	defb 002h,000h,014h,00fh	; e35a
	defb 002h,000h,014h,00fh	; e35e
	defb 002h,000h,014h,00fh	; e362
	defb 005h,000h,00ch,00ah	; e366
	defb 000h,000h,009h,007h	; e36a
	defb 004h,000h,004h,010h	; e36e
	defb 002h,000h,015h,015h	; e372
	defb 002h,000h,015h,015h	; e376
	defb 002h,000h,015h,015h	; e37a
	defb 002h,000h,015h,015h	; e37e
	defb 008h,001h,020h,00ah	; e382
	defb 000h,002h,017h,006h	; e386
	defb 004h,000h,027h,014h	; e38a
	defb 009h,002h,027h,017h	; e38e
	defb 000h,000h,017h,018h	; e392
	defb 000h,000h,017h,018h	; e396
	defb 000h,000h,017h,018h	; e39a
	defb 003h,000h,01bh,00ch	; e39e
	defb 007h,000h,017h,00ch	; e3a2
	defb 007h,000h,017h,00ch	; e3a6
	defb 007h,000h,017h,00ch	; e3aa
	defb 007h,000h,017h,00ch	; e3ae
	defb 002h,001h,01ch,007h	; e3b2
	defb 006h,000h,029h,017h	; e3b6
	defb 002h,000h,01ah,01bh	; e3ba
	defb 002h,008h,01eh,01ch	; e3be
	defb 000h,000h,000h,000h	; e3c2
	defb 000h,000h,020h,00fh	; e3c6
	defb 000h,000h,020h,00ch	; e3ca
	defb 000h,000h,020h,009h	; e3ce
	defb 000h,000h,020h,018h	; e3d2
	defb 004h,002h,014h,055h	; e3d6
	defb 002h,000h,016h,024h	; e3da
	defb 002h,000h,00fh,009h	; e3de
	defb 008h,000h,00ch,025h	; e3e2
	defb 000h,000h,017h,00eh	; e3e6
	defb 000h,000h,010h,017h	; e3ea
	defb 000h,00ah,028h,00fh	; e3ee
	defb 002h,00ah,02eh,00fh	; e3f2
	defb 000h,00ah,028h,00fh	; e3f6
	defb 000h,000h,038h,010h	; e3fa
	defb 000h,000h,008h,00fh	; e3fe
	defb 000h,000h,010h,008h	; e402
	defb 002h,000h,00eh,00ch	; e406
	defb 002h,000h,00ch,00ch	; e40a
	defb 002h,001h,00ch,014h	; e40e

; ----------------------------------------------------------------------
; DATOS tabla_avisos: Los 35 avisos y textos
;   0xe412..0xe458  (70 bytes)
DATA_tabla_avisos:
	defw 0e458h,0e459h,0e464h,0e46fh,0e494h,0e4b3h,0e4d0h	; e412
	defw 0e4e0h,0e4f1h,0e50eh,0e51dh,0e535h,0e54fh,0e55dh	; e420
	defw 0e571h,0e58ch,0e5a7h,0e5a8h,0e5a9h,0e5aah,0e5abh	; e42e
	defw 0e638h,0e644h,0e655h,0e6beh,0e723h,0e77eh,0e7b6h	; e43c
	defw 0e810h,0e870h,0e8a0h,0e8c0h,0e8c1h,0e948h,0e949h	; e44a

; ----------------------------------------------------------------------
; DATOS avisos: Los 19 avisos del salpicadero. De ellos el juego solo pone
;   0x07, 0x0C y 0x0D
;   0xe458..0xe5ab  (339 bytes)
DATA_avisos:
	defb 000h,00ch,042h,052h,041h,056h,04fh,020h,021h,021h,00ch,000h,00ch,059h,045h,045h	; e458  ..BRAVO !!...YEE
	defb 041h,048h,020h,021h,021h,00ch,000h,00ch,042h,04fh,04eh,055h,053h,020h,045h,058h	; e468  AH !!...BONUS EX
	defb 054h,052h,041h,053h,021h,021h,021h,02ch,020h,042h,04fh,04eh,055h,053h,020h,045h	; e478  TRAS!!!, BONUS E
	defb 058h,054h,052h,041h,053h,021h,021h,021h,003h,002h,00ch,000h,00ch,048h,041h,053h	; e488  XTRAS!!!.....HAS
	defb 020h,054h,04fh,04dh,041h,044h,04fh,020h,04ch,041h,053h,020h,047h,052h,041h,04eh	; e498   TOMADO LAS GRAN
	defb 041h,044h,041h,053h,020h,021h,021h,003h,002h,00ch,000h,00ch,04ch,04fh,020h,053h	; e4a8  ADAS !!.....LO S
	defb 049h,045h,04eh,054h,04fh,020h,020h,04eh,04fh,020h,054h,049h,045h,04eh,045h,053h	; e4b8  IENTO  NO TIENES
	defb 020h,04dh,041h,053h,003h,002h,00ch,000h,00ch,041h,020h,04ch,055h,043h,048h,041h	; e4c8   MAS.....A LUCHA
	defb 052h,020h,021h,021h,003h,002h,00ch,000h,00ch,046h,055h,045h,04ch,020h,045h,053h	; e4d8  R !!.....FUEL ES
	defb 043h,041h,053h,04fh,020h,003h,002h,00ch,000h,00ch,054h,045h,020h,048h,041h,053h	; e4e8  CASO .....TE HAS
	defb 020h,051h,055h,045h,044h,041h,044h,04fh,020h,053h,049h,04eh,020h,046h,055h,045h	; e4f8   QUEDADO SIN FUE
	defb 04ch,020h,003h,002h,00ch,000h,00ch,053h,041h,04ch,054h,041h,04ch,04fh,020h,021h	; e508  L .....SALTALO !
	defb 020h,003h,002h,00ch,000h,00ch,054h,045h,020h,051h,055h,045h,044h,041h,04eh,020h	; e518   .....TE QUEDAN 
	defb 044h,04fh,053h,020h,056h,049h,044h,041h,053h,003h,002h,00ch,000h,004h,001h,054h	; e528  DOS VIDAS......T
	defb 045h,020h,051h,055h,045h,044h,041h,020h,053h,04fh,04ch,04fh,020h,055h,04eh,041h	; e538  E QUEDA SOLO UNA
	defb 020h,056h,049h,044h,041h,00ch,000h,00ch,047h,045h,054h,020h,052h,045h,041h,044h	; e548   VIDA...GET READ
	defb 059h,003h,002h,00ch,000h,00ch,045h,053h,054h,041h,053h,020h,04dh,055h,045h,052h	; e558  Y.....ESTAS MUER
	defb 054h,04fh,020h,021h,021h,003h,002h,00ch,000h,004h,002h,054h,045h,020h,051h,055h	; e568  TO !!......TE QU
	defb 045h,044h,041h,04eh,020h,050h,04fh,043h,041h,053h,020h,042h,041h,04ch,041h,053h	; e578  EDAN POCAS BALAS
	defb 003h,002h,00ch,000h,00ch,045h,04eh,045h,04dh,049h,047h,04fh,053h,020h,045h,04eh	; e588  .....ENEMIGOS EN
	defb 020h,050h,052h,04fh,058h,049h,04dh,049h,044h,041h,044h,003h,002h,00ch,000h,000h	; e598   PROXIMIDAD.....
	defb 000h,000h,000h	; e5a8

; ----------------------------------------------------------------------
; DATOS fichas_enemigos: Los textos de las once hojas del repaso
;   0xe5ab..0xe8c1  (790 bytes)
DATA_fichas_enemigos:
	defb 016h,003h,009h,053h,045h,052h,050h,049h,045h,04eh,054h,045h,020h,04dh,055h,04ch	; e5ab  ...SERPIENTE MUL
	defb 054h,049h,041h,050h,049h,04ch,045h,052h,016h,005h,009h,053h,049h,053h,054h,045h	; e5bb  TIAPILER...SISTE
	defb 04dh,041h,020h,043h,049h,042h,045h,052h,04eh,045h,054h,049h,043h,04fh,016h,006h	; e5cb  MA CIBERNETICO..
	defb 009h,041h,056h,041h,04eh,05ah,041h,044h,04fh,02ch,020h,044h,04fh,054h,041h,044h	; e5db  .AVANZADO, DOTAD
	defb 04fh,020h,044h,045h,016h,007h,009h,055h,04eh,041h,020h,050h,04fh,044h,045h,052h	; e5eb  O DE...UNA PODER
	defb 04fh,053h,041h,020h,043h,041h,050h,041h,043h,049h,044h,041h,044h,016h,008h,009h	; e5fb  OSA CAPACIDAD...
	defb 044h,045h,020h,046h,055h,045h,047h,04fh,02eh,016h,009h,009h,050h,055h,04eh,054h	; e60b  DE FUEGO....PUNT
	defb 04fh,020h,043h,052h,049h,054h,049h,043h,04fh,03ah,016h,00ah,009h,043h,041h,042h	; e61b  O CRITICO:...CAB
	defb 045h,05ah,041h,020h,042h,04ch,049h,04eh,044h,041h,044h,041h,000h,016h,004h,010h	; e62b  EZA BLINDADA....
	defb 054h,052h,041h,053h,048h,043h,041h,04eh,000h,016h,004h,010h,042h,04fh,04dh,042h	; e63b  TRASHCAN....BOMB
	defb 041h,020h,044h,045h,020h,041h,047h,055h,041h,000h,016h,003h,007h,04dh,049h,04eh	; e64b  A DE AGUA....MIN
	defb 041h,016h,005h,007h,043h,041h,052h,047h,041h,020h,045h,058h,050h,04ch,04fh,053h	; e65b  A...CARGA EXPLOS
	defb 049h,056h,041h,020h,044h,045h,020h,041h,04ch,054h,04fh,016h,006h,007h,050h,04fh	; e66b  IVA DE ALTO...PO
	defb 044h,045h,052h,02ch,020h,043h,04fh,04eh,020h,04dh,055h,04ch,054h,049h,050h,04ch	; e67b  DER, CON MULTIPL
	defb 045h,053h,016h,007h,007h,044h,045h,054h,04fh,04eh,041h,044h,04fh,052h,045h,053h	; e68b  ES...DETONADORES
	defb 020h,044h,045h,020h,043h,04fh,04eh,054h,041h,043h,054h,04fh,02eh,016h,009h,007h	; e69b   DE CONTACTO....
	defb 050h,052h,045h,043h,041h,055h,043h,049h,04fh,04eh,020h,04dh,041h,058h,049h,04dh	; e6ab  PRECAUCION MAXIM
	defb 041h,021h,000h,016h,003h,008h,053h,049h,053h,054h,045h,04dh,041h,020h,044h,045h	; e6bb  A!....SISTEMA DE
	defb 020h,053h,045h,047h,055h,049h,04dh,049h,045h,04eh,054h,04fh,016h,005h,008h,056h	; e6cb   SEGUIMIENTO...V
	defb 045h,048h,049h,043h,055h,04ch,041h,052h,020h,053h,045h,052h,056h,04fh,020h,04fh	; e6db  EHICULAR SERVO O
	defb 050h,045h,052h,041h,044h,04fh,016h,006h,008h,050h,055h,04eh,054h,04fh,020h,044h	; e6eb  PERADO...PUNTO D
	defb 045h,042h,049h,04ch,03ah,016h,007h,008h,042h,04ch,049h,04eh,044h,041h,04ah,045h	; e6fb  EBIL:...BLINDAJE
	defb 020h,053h,055h,050h,045h,052h,049h,04fh,052h,020h,059h,016h,008h,008h,050h,04fh	; e70b   SUPERIOR Y...PO
	defb 053h,054h,045h,052h,049h,04fh,052h,000h,016h,003h,00ah,041h,052h,054h,049h,04ch	; e71b  STERIOR....ARTIL
	defb 04ch,045h,052h,04fh,020h,046h,04ch,04fh,054h,041h,04eh,054h,045h,016h,005h,00ah	; e72b  LERO FLOTANTE...
	defb 043h,04ch,041h,053h,045h,020h,035h,02eh,016h,006h,00ah,04dh,049h,053h,049h,04ch	; e73b  CLASE 5....MISIL
	defb 045h,053h,020h,047h,055h,049h,041h,044h,04fh,053h,020h,044h,045h,016h,007h,00ah	; e74b  ES GUIADOS DE...
	defb 043h,04fh,052h,054h,04fh,020h,041h,04ch,043h,041h,04eh,043h,045h,02eh,016h,008h	; e75b  CORTO ALCANCE...
	defb 00ah,043h,041h,052h,047h,041h,053h,020h,045h,058h,050h,04ch,04fh,053h,049h,056h	; e76b  .CARGAS EXPLOSIV
	defb 041h,053h,000h,016h,003h,00ah,046h,04ch,049h,050h,02dh,046h,04ch,049h,050h,016h	; e77b  AS....FLIP-FLIP.
	defb 005h,00ah,044h,052h,04fh,049h,044h,020h,044h,045h,020h,050h,045h,052h,053h,045h	; e78b  ..DROID DE PERSE
	defb 043h,055h,043h,049h,04fh,04eh,016h,006h,00ah,043h,04fh,04eh,020h,042h,04fh,04dh	; e79b  CUCION...CON BOM
	defb 042h,041h,053h,020h,046h,044h,045h,033h,033h,034h,000h,016h,003h,00ah,053h,050h	; e7ab  BAS FDE334....SP
	defb 045h,045h,044h,03ah,016h,005h,00ah,043h,041h,05ah,041h,02dh,042h,04fh,04dh,042h	; e7bb  EED:...CAZA-BOMB
	defb 041h,052h,044h,045h,052h,04fh,020h,047h,048h,02dh,031h,032h,031h,016h,006h,00ah	; e7cb  ARDERO GH-121...
	defb 053h,055h,050h,045h,052h,020h,056h,045h,04ch,04fh,05ah,02ch,020h,041h,054h,041h	; e7db  SUPER VELOZ, ATA
	defb 043h,041h,016h,007h,00ah,044h,049h,052h,045h,043h,054h,041h,04dh,045h,04eh,054h	; e7eb  CA...DIRECTAMENT
	defb 045h,020h,053h,04fh,042h,052h,045h,020h,016h,008h,00ah,045h,04ch,020h,042h,04ch	; e7fb  E SOBRE ...EL BL
	defb 041h,04eh,043h,04fh,000h,016h,003h,00ah,04dh,055h,052h,04fh,020h,044h,045h,020h	; e80b  ANCO....MURO DE 
	defb 043h,04fh,04eh,054h,045h,04eh,043h,049h,04fh,04eh,016h,005h,00ah,046h,04fh,052h	; e81b  CONTENCION...FOR
	defb 04dh,041h,044h,04fh,020h,050h,04fh,052h,020h,04dh,055h,04ch,054h,049h,050h,04ch	; e82b  MADO POR MULTIPL
	defb 045h,053h,016h,006h,00ah,042h,04ch,04fh,051h,055h,045h,053h,02eh,016h,007h,00ah	; e83b  ES...BLOQUES....
	defb 055h,04eh,049h,043h,04fh,020h,050h,055h,04eh,054h,04fh,020h,044h,045h,042h,049h	; e84b  UNICO PUNTO DEBI
	defb 04ch,03ah,016h,008h,00ah,053h,045h,043h,054h,04fh,052h,020h,049h,04eh,046h,045h	; e85b  L:...SECTOR INFE
	defb 052h,049h,04fh,052h,000h,016h,003h,00eh,053h,055h,050h,045h,052h,02dh,054h,041h	; e86b  RIOR....SUPER-TA
	defb 04eh,051h,055h,045h,020h,054h,052h,035h,034h,016h,005h,00eh,041h,052h,04dh,041h	; e87b  NQUE TR54...ARMA
	defb 044h,04fh,020h,043h,04fh,04eh,016h,006h,00eh,04ch,041h,04eh,05ah,041h,04ch,04ch	; e88b  DO CON...LANZALL
	defb 041h,04dh,041h,053h,000h,016h,003h,00eh,053h,055h,050h,045h,052h,02dh,054h,041h	; e89b  AMAS....SUPER-TA
	defb 04eh,051h,055h,045h,016h,005h,00eh,04ch,041h,04eh,05ah,041h,020h,043h,04fh,048h	; e8ab  NQUE...LANZA COH
	defb 045h,054h,045h,053h,000h,000h	; e8bb

; ----------------------------------------------------------------------
; DATOS t_mision: El texto del final
;   0xe8c1..0xe948  (135 bytes)
DATA_t_mision:
	defb 016h,003h,004h,048h,041h,053h,020h,043h,04fh,04eh,053h,045h,047h,055h,049h,044h	; e8c1  ...HAS CONSEGUID
	defb 04fh,020h,043h,04fh,04dh,050h,04ch,045h,054h,041h,052h,016h,004h,004h,020h,020h	; e8d1  O COMPLETAR...  
	defb 020h,020h,020h,020h,04ch,041h,020h,04dh,049h,053h,049h,04fh,04eh,021h,021h,016h	; e8e1      LA MISION!!.
	defb 005h,004h,054h,045h,020h,048h,041h,053h,020h,043h,04fh,04eh,056h,045h,052h,054h	; e8f1  ..TE HAS CONVERT
	defb 049h,044h,04fh,020h,045h,04eh,020h,055h,04eh,016h,006h,004h,020h,020h,056h,045h	; e901  IDO EN UN...  VE
	defb 052h,044h,041h,044h,045h,052h,04fh,020h,045h,058h,050h,045h,052h,054h,04fh,020h	; e911  RDADERO EXPERTO 
	defb 021h,016h,008h,00ah,020h,020h,020h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h	; e921  !...    DINAMIC 
	defb 031h,039h,039h,030h,016h,009h,00ah,020h,020h,020h,020h,020h,049h,052h,04fh,04eh	; e931  1990...     IRON
	defb 020h,042h,059h,054h,045h,020h,000h	; e941

; ----------------------------------------------------------------------
; DATOS avisos_vacios: Dos avisos vacios
;   0xe948..0xe94a  (2 bytes)
DATA_avisos_vacios:
	defb 000h,000h	; e948

; ======================================================================
; CODIGO 0xe94a..0xe9f0  (166 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
menu_principal:		; Con 1 vuelve sin acarreo; con 2, con el; con 3 cambia las teclas
	call pinta_menu		;e94a   ; ensena el menu
menu_espera:
	call espera_tecla		;e94d   ; espera una tecla
	cp 001h		;e950   ; la tecla 1
	jr nz,menu_mira_2		;e952
	xor a			;e954   ; COMENZAR
	ret			;e955
menu_mira_2:
	cp 002h		;e956   ; la tecla 2
	jr nz,menu_mira_3		;e958
	scf			;e95a   ; CONTINUAR
	ret			;e95b
menu_mira_3:
	cp 003h		;e95c   ; la tecla 3
	jr nz,menu_espera		;e95e   ; otra vez
	call redefine		;e960   ; pide las seis teclas
	jr menu_principal		;e963
espera_tecla:		; Espera una tecla; A, cual
	ld b,050h		;e965   ; ochenta teclas
espera_tecla_1:
	ld a,b			;e967
	dec a			;e968
	call tecla		;e969   ; mira la tecla A
	jr nz,espera_tecla_ya		;e96c   ; pulsada
	djnz espera_tecla_1		;e96e
	jr espera_tecla		;e970
espera_tecla_ya:
	ld a,b			;e972   ; cual
	dec a			;e973
	ret			;e974
pinta_menu:		; Ensena el menu
	call pantalla_negra		;e975   ; la ventana en negro y el lienzo vacio
	ld hl,0ea3fh		;e978
	call escribe_y_ensena		;e97b   ; escribe los textos de HL y ensena el lienzo
	ret			;e97e
redefine:		; Pide las seis teclas
	call olvida_teclas		;e97f   ; quita las seis teclas
	call pantalla_negra		;e982   ; la ventana en negro y el lienzo vacio
	call espera_segundo		;e985   ; espera 50 cuadros
	ld ix,0cdf6h		;e988   ; las cinco primeras
	ld hl,0ea0ch		;e98c
	call pide_tecla		;e98f   ; pide la tecla de la accion HL
	ld hl,0ea16h		;e992
	call pide_tecla		;e995   ; pide la tecla de la accion HL
	ld hl,0ea1eh		;e998
	call pide_tecla		;e99b   ; pide la tecla de la accion HL
	ld hl,0ea24h		;e99e
	call pide_tecla		;e9a1   ; pide la tecla de la accion HL
	ld hl,0ea2bh		;e9a4
	call pide_tecla		;e9a7   ; pide la tecla de la accion HL
	ld ix,0cdf5h		;e9aa   ; y el disparo 2
	ld hl,0ea35h		;e9ae
pide_tecla:		; Pide la tecla de la accion HL
	push ix		;e9b1
	push hl			;e9b3
	call pantalla_negra		;e9b4   ; la ventana en negro y el lienzo vacio
	ld hl,0e9f0h		;e9b7
	call escribe_y_ensena		;e9ba   ; escribe los textos de HL y ensena el lienzo
	pop hl			;e9bd
	pop ix		;e9be
	call escribe_y_ensena		;e9c0   ; escribe los textos de HL y ensena el lienzo
pide_tecla_otra:
	push ix		;e9c3
	call espera_tecla		;e9c5   ; espera una tecla
	pop ix		;e9c8
	call tecla_repetida		;e9ca   ; con Z, esa tecla ya esta puesta
	jr z,pide_tecla_otra		;e9cd   ; ya la tiene otra
	ld (ix+000h),a		;e9cf   ; la guarda
	inc ix		;e9d2
	ld a,001h		;e9d4   ; el sonido 1
	call suena		;e9d6   ; pide el efecto A
	ret			;e9d9
olvida_teclas:		; Quita las seis teclas
	ld hl,0cdf5h		;e9da   ; las seis
	ld b,006h		;e9dd
olvida_teclas_1:
	ld (hl),0ffh		;e9df   ; 0xFF, sin tecla
	inc hl			;e9e1
	djnz olvida_teclas_1		;e9e2
	ret			;e9e4
tecla_repetida:		; Con Z, esa tecla ya esta puesta
	ld hl,0cdf5h		;e9e5   ; la tecla del disparo 2
	ld b,006h		;e9e8
tecla_repetida_1:
	cp (hl)			;e9ea
	ret z			;e9eb
	inc hl			;e9ec
	djnz tecla_repetida_1		;e9ed
	ret			;e9ef

; ----------------------------------------------------------------------
; DATOS t_pulsa: Texto: PULSA UNA TECLA PARA:
;   0xe9f0..0xea0c  (28 bytes)
DATA_t_pulsa:
	defb 016h,003h,005h,050h,055h,04ch,053h,041h,020h,055h,04eh,041h,020h,054h,045h,043h	; e9f0  ...PULSA UNA TEC
	defb 04ch,041h,020h,050h,041h,052h,041h,03ah,016h,006h,00ah,000h	; ea00  LA PARA:....

; ----------------------------------------------------------------------
; DATOS t_acciones: Textos: IZQUIERDA, DERECHA, ABAJO, ARRIBA, DISPARO 1 y
;   DISPARO 2
;   0xea0c..0xea3f  (51 bytes)
DATA_t_acciones:
	defb 049h,05ah,051h,055h,049h,045h,052h,044h,041h,000h,044h,045h,052h,045h,043h,048h	; ea0c  IZQUIERDA.DERECH
	defb 041h,000h,041h,042h,041h,04ah,04fh,000h,041h,052h,052h,049h,042h,041h,000h,044h	; ea1c  A.ABAJO.ARRIBA.D
	defb 049h,053h,050h,041h,052h,04fh,020h,031h,000h,044h,049h,053h,050h,041h,052h,04fh	; ea2c  ISPARO 1.DISPARO
	defb 020h,032h,000h	; ea3c

; ----------------------------------------------------------------------
; DATOS t_menu: Texto del menu: 1 - COMENZAR, 2 - CONTINUAR, 3 - REDEFINIR,
;   STOP - PAUSA y ESC - MENU
;   0xea3f..0xea8b  (76 bytes)
DATA_t_menu:
	defb 016h,002h,00ah,031h,020h,02dh,020h,043h,04fh,04dh,045h,04eh,05ah,041h,052h,016h	; ea3f  ...1 - COMENZAR.
	defb 004h,00ah,032h,020h,02dh,020h,043h,04fh,04eh,054h,049h,04eh,055h,041h,052h,016h	; ea4f  ..2 - CONTINUAR.
	defb 006h,00ah,033h,020h,02dh,020h,052h,045h,044h,045h,046h,049h,04eh,049h,052h,016h	; ea5f  ..3 - REDEFINIR.
	defb 008h,00ah,053h,054h,04fh,050h,020h,02dh,020h,050h,041h,055h,053h,041h,016h,00ah	; ea6f  ..STOP - PAUSA..
	defb 00ah,045h,053h,043h,020h,02dh,020h,04dh,045h,04eh,055h,000h	; ea7f  .ESC - MENU.

; ======================================================================
; CODIGO 0xea8b..0xeaad  (34 bytes)
; ======================================================================


suena_pendiente:		; Pide el sonido que haya apuntado la vuelta
	ld hl,0a942h		;ea8b   ; el sonido que toca al acabar la vuelta
	ld a,(hl)			;ea8e
	and a			;ea8f
	ret z			;ea90   ; ninguno
	ld (hl),000h		;ea91   ; y ya no
suena:		; Pide el efecto A
	jp pide_sonido		;ea93   ; pide el efecto A
psg_escribe:		; Escribe E en el registro A del PSG
	out (0a0h),a		;ea96   ; el registro
	ld a,e			;ea98   ; y el valor
	out (0a1h),a		;ea99   ; su valor
	ret			;ea9b
psg_lee:		; Lee el registro A del PSG. No la llama nadie
	out (0a0h),a		;ea9c   ; el registro
	in a,(0a2h)		;ea9e   ; lo que tiene
	ret			;eaa0
nada_2:		; Un ret: aqui hubo algo
	ret			;eaa1
espera_segundo:		; Espera 50 cuadros
	ld a,032h		;eaa2   ; 50
espera_cuadros:		; Espera A cuadros
	ld hl,0a922h		;eaa4   ; los cuadros: lo sube la interrupcion
	ld (hl),000h		;eaa7   ; la cuenta, a cero
espera_cuadros_1:
	cp (hl)			;eaa9
	jr nz,espera_cuadros_1		;eaaa   ; la interrupcion la sube
	ret			;eaac
