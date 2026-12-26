; ==========================================================================
; BUGGY RANGER - MSX (Dinamic) - lleva el juego a su sitio
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dac0


; ======================================================================
; CODIGO 0xdac0..0xdb1b  (91 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LLEVA EL JUEGO A SU SITIO =====
; Se carga sin arrancar. buggy0 y buggy1, los dos ficheros grandes, no llevan programa que los mueva: su arranque apunta aqui. El juego ocupa lo
; que el BASIC necesita para leer la cinta, asi que los dos trozos pasan primero a la RAM que hay debajo de las ROM (0x0000-0x8BC1) y, con todo
; leido, 26 bytes que se van a 0xF975 los suben a 0x5EEC-0xEAAC.
; ----------------------------------------------------------------------
trozo_1:		; El arranque de buggy0
	call toda_ram		;dac0   ; pone RAM en las cuatro paginas
	ld hl,08800h		;dac3   ; donde carga
	ld de,00000h		;dac6   ; a la RAM de debajo de la BIOS
	ld bc,04a1ah		;dac9   ; 0x4A1A bytes: el ultimo, un 0xE1, no va
	ldir		;dacc   ; copia 18970 bytes
	call ranuras_basic		;dace   ; las ranuras del BASIC, para que siga con la cinta
	ret			;dad1
trozo_2:		; El arranque de buggy1
	call toda_ram		;dad2   ; pone RAM en las cuatro paginas
	ld hl,08800h		;dad5
	ld de,04a1bh		;dad8
	ld bc,041a7h		;dadb   ; 0x41A7 bytes: el ultimo, un 0x12, no va
	ldir		;dade   ; copia 16807 bytes
	ld hl,sube		;dae0   ; lo que sigue
	ld de,0f975h		;dae3   ; fuera de donde va a escribir
	ld bc,0001ah		;dae6   ; 26 bytes
	ldir		;dae9   ; copia 26 bytes
	jp 0f975h		;daeb   ; BIOS VOICAQ - Voice A queue of instruction PLAY. (PSG) | y continua alli

; ----------------------------------------------------------------------
; ----- lo que se ejecuta en 0xF975 -----
; ----------------------------------------------------------------------
sube:		; Los dos trozos a su sitio; primero el segundo, que es el de mas arriba
	ld hl,04a1bh		;daee
	ld de,0a906h		;daf1   ; 0xA906-0xEAAC
	ld bc,041a7h		;daf4
	ldir		;daf7   ; copia 16807 bytes
	ld hl,00000h		;daf9
	ld de,05eech		;dafc   ; 0x5EEC-0xA905
	ld bc,04a1ah		;daff
	ldir		;db02   ; copia 18970 bytes
	jp 0a906h		;db04   ; al juego
ranuras_basic:		; Vuelve a las ranuras del BASIC
	ld a,(0fa75h)		;db07   ; las del BASIC
	out (0a8h),a		;db0a
	ei			;db0c
	ret			;db0d
toda_ram:		; Pone RAM en las cuatro paginas
	di			;db0e
	ld a,(0fa76h)		;db0f   ; las subranuras
	ld (0ffffh),a		;db12
	ld a,(0fa77h)		;db15   ; las ranuras
	out (0a8h),a		;db18
	ret			;db1a

; ----------------------------------------------------------------------
; DATOS sobra_un_byte: Un byte detras del ret
;   0xdb1b..0xdb1c  (1 bytes)
DATA_sobra_un_byte:
	defb 001h	; db1b
