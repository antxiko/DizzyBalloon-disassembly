; ==========================================================================
; Dizzy Balloon (Pony Inc., 1985) para MSX, en cinta: el codigo maquina del juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d7a0


; ----------------------------------------------------------------------
; DATOS texto_velocidad: "HIT 1-3 KEY", en numeros de dibujo (60 es el blanco,
;   61-6A las cifras, 6B-84 las letras, 88 la admiracion). Linea 620
;   0xd7a0..0xd7b0  (16 bytes)

; ----------------------------------------------------------------------
; ===== DIZZY BALLOON: EL CODIGO MAQUINA DEL JUEGO =====
; El BASIC (src/programa.asm) lleva el hilo de la partida y llama aqui con USR. Un paso del juego es una vuelta del bucle de 0xDA00.
;
; EL TABLERO. 0xF000 mas 32 por fila, igual que la pantalla: la casilla de 0xF0xx se ve en la VRAM 0xD800 mas abajo. Se juega en
; las columnas 1 a 24 de las filas 1 a 22; la fila 1 es el techo. Las cosas ocupan 2 x 2 casillas. En cada casilla:
; 00 nada; 01 y 02 nada, pero hay que borrarla de la pantalla; 10-13 la explosion, por cuartos; 14-15 el charco del huevo;
; 2x el hombre; 3x la bomba; 4x Flatter; 5x Dramin; 6x su huevo; 7x Bokepin; 8x Gyolon; 9x la bola de fuego; A3-A0 la planta
; (brote, capullo, flor, marchita); Bx el globo; F0 un cascote que cae; F1 y F2 los ladrillos del techo (de un golpe y de dos);
; FF una seta, o lo de fuera del tablero. De 0x20 en adelante no se puede pasar. Con 10-15 se muere.
;
; LAS VARIABLES van en las seis casillas que sobran a la derecha de cada fila (columnas 26 a 31):
; F01A que ha pasado: bit 0 ESC, 5 RETURN, 6 muerto, 7 ha salido; F01B-F01C el reloj, que baja uno por paso; F01D-F01E por donde
; va el azar de la demostracion; F01F el ultimo numero al azar; F03A-F03B los puntos, en decenas; F03C-F03D el record; F03E la
; nivel; F03F los hombres; F05A-F05F las cifras de los puntos; F07A-F07B las del nivel; F07C-F07D las de las bombas; F07E la
; explosion ha matado a alguien; F07F el que se mueve ha chocado; F09A-F09B que casilla se pinta; F09C-F09D su sitio en la VRAM;
; F09E-F09F un sitio de paso; F0BB-F0BC con que dibujo; F0DA el mando (3 o mas: juega el guion); F0DB el disparo; F0DC la
; direccion (0 nada, 1 arriba y siguen como las agujas del reloj, 8 arriba a la izquierda); F0DD que hay que hacer sonar, un
; bit por sonido; F0DE la pausa de cada paso; F0DF el numero de la velocidad; F0FA-F0FD copia de cuatro casillas; F0FF cuanto
; falta para la bola de fuego; F2DA lo que queda de salto; F2DB hacia donde; F2DC si es de los largos; F2DF las bombas;
; F2FA-F2FB por donde va el guion; F2FC-F2FF para copiar las hojas del menu.
; LOS BICHOS Y LAS COSAS, seis bytes cada uno: donde esta (dos bytes), que se ve (0 si no hay), hacia donde va o su cuenta, y dos
; mas, que son lo que falta para que salga o, en los que se apoyan en otro, donde esta la ficha de ese otro:
; F11A la bola de fuego; F13A el huevo; F15A el charco; F17A Dramin; F19A la ficha de trabajo, donde se copia la del que toca;
; F1BA Gyolon; F1DA y F1FA los Bokepin; F21A el globo; F23A y F25A los Flatter; F27A la bomba; F29A la explosion; F2BA el hombre.
; ----------------------------------------------------------------------
DATA_texto_velocidad:
	defb 072h,073h,07eh,060h,062h,08fh,064h,060h,075h,06fh,083h,0ffh,0ffh,0ffh,0ffh,0ffh	; d7a0  rs~`b.d`uo......

; ----------------------------------------------------------------------
; DATOS texto_felicitacion: "NICE PLAY!". Linea 1470
;   0xd7b0..0xd7e0  (48 bytes)
DATA_texto_felicitacion:
	defb 078h,073h,06dh,06fh,060h,07ah,076h,06bh,083h,088h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d7b0  xsmo`zvk........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d7c0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d7d0  ................

; ----------------------------------------------------------------------
; DATOS restos: Nadie lo mira como dato, pero la demostracion saca de aqui los
;   primeros numeros al azar: 0xDAD0 lee hacia atras desde 0xD7FF
;   0xd7e0..0xd800  (32 bytes)
DATA_restos:
	defb 021h,01bh,03ah,0cah,0cah,007h,0c8h,0f8h,0c9h,016h,0e8h,025h,0dch,0e8h,02bh,069h	; d7e0  !.:........%..+i
	defb 06dh,04dh,00fh,076h,002h,067h,014h,034h,052h,020h,045h,020h,02dh,027h,027h,0deh	; d7f0  mM.v.g.4R E -''.

; ----------------------------------------------------------------------
; DATOS guion: Las teclas de la demostracion, una cada dos pasos: a la derecha
;   la direccion, a la izquierda el disparo. FF acaba una parte
;   0xd800..0xda00  (512 bytes)
DATA_guion:
	defb 000h,001h,006h,006h,006h,006h,000h,010h,007h,007h,007h,007h,007h,007h,007h,000h	; d800  ................
	defb 008h,006h,006h,006h,006h,006h,006h,006h,006h,000h,003h,006h,006h,006h,006h,006h	; d810  ................
	defb 006h,006h,006h,006h,006h,000h,005h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d820  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,0ffh	; d830  ................
	defb 006h,006h,006h,000h,005h,000h,007h,007h,007h,007h,007h,007h,007h,007h,006h,006h	; d840  ................
	defb 006h,006h,006h,006h,006h,000h,007h,007h,007h,000h,005h,000h,003h,003h,003h,003h	; d850  ................
	defb 003h,003h,006h,006h,006h,000h,007h,006h,006h,006h,006h,006h,000h,007h,007h,005h	; d860  ................
	defb 006h,000h,003h,003h,003h,003h,003h,003h,006h,006h,006h,006h,006h,006h,000h,010h	; d870  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d880  ................
	defb 006h,006h,000h,010h,000h,007h,007h,003h,000h,002h,006h,006h,006h,006h,006h,000h	; d890  ................
	defb 007h,007h,007h,007h,007h,007h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d8a0  ................
	defb 006h,006h,006h,006h,006h,000h,008h,006h,006h,006h,000h,007h,000h,005h,003h,003h	; d8b0  ................
	defb 003h,003h,003h,002h,002h,002h,006h,000h,007h,000h,002h,006h,006h,006h,006h,000h	; d8c0  ................
	defb 003h,007h,008h,006h,000h,005h,006h,006h,006h,006h,000h,017h,006h,006h,006h,000h	; d8d0  ................
	defb 011h,006h,006h,006h,006h,006h,006h,006h,006h,000h,001h,006h,006h,006h,006h,006h	; d8e0  ................
	defb 006h,006h,006h,006h,006h,006h,006h,000h,010h,006h,006h,006h,006h,006h,006h,006h	; d8f0  ................
	defb 006h,000h,010h,003h,000h,007h,007h,007h,007h,010h,007h,003h,003h,000h,003h,003h	; d900  ................
	defb 003h,003h,003h,006h,006h,006h,000h,003h,006h,006h,006h,000h,002h,006h,006h,006h	; d910  ................
	defb 003h,003h,003h,003h,003h,000h,003h,003h,003h,005h,007h,007h,007h,007h,007h,007h	; d920  ................
	defb 006h,006h,006h,000h,007h,007h,007h,007h,006h,006h,006h,006h,000h,007h,007h,006h	; d930  ................
	defb 006h,006h,006h,006h,000h,005h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d940  ................
	defb 003h,003h,003h,003h,006h,006h,006h,000h,001h,006h,006h,006h,006h,006h,006h,0ffh	; d950  ................
	defb 006h,006h,006h,006h,006h,006h,006h,000h,010h,006h,000h,007h,007h,007h,006h,006h	; d960  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d970  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d980  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,000h	; d990  ................
	defb 007h,007h,010h,006h,006h,000h,003h,003h,003h,002h,003h,006h,006h,006h,006h,006h	; d9a0  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d9b0  ................
	defb 006h,006h,003h,003h,000h,005h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d9c0  ................
	defb 006h,006h,006h,006h,000h,013h,006h,006h,006h,006h,000h,000h,000h,005h,006h,006h	; d9d0  ................
	defb 006h,006h,006h,003h,003h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; d9e0  ................
	defb 006h,006h,006h,006h,006h,006h,006h,003h,000h,000h,000h,006h,006h,005h,000h,0ffh	; d9f0  ................

; ======================================================================
; CODIGO 0xda00..0xdabf  (191 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== UN PASO DEL JUEGO (USR1) =====
; ----------------------------------------------------------------------
partida:		; Se queda dando vueltas hasta que hay algo que contar al BASIC (F01A)
	ld hl,0f0ddh		;da00   ; Ningun sonido pendiente
	xor a			;da03   ; A cero
	ld (hl),a			;da04
	ld hl,0f01ah		;da05   ; Y nada que contar
	ld (hl),a			;da08
	ld hl,(0f01bh)		;da09   ; El reloj baja uno por paso; todo va a su compas
	dec hl			;da0c
	ld (0f01bh),hl		;da0d   ; El reloj
	call lee_mando		;da10   ; El mando
	ld a,(0f0dah)		;da13   ; Con que se juega
	cp 003h		;da16   ; De 3 en adelante es la demostracion
	jr c,paso_sigue		;da18
	call lee_guion		;da1a   ; El guion en vez del mando
	ret nc			;da1d   ; Se ha acabado esta parte del guion
paso_sigue:
	call esc_y_return		;da1e   ; ESC y RETURN
	call cascotes		;da21   ; Los cascotes caen
	call apoya_bomba		;da24   ; La bomba se pega a lo que tenga debajo
	call huevo		;da27   ; El huevo o su charco
	call apoya_hombre		;da2a   ; El hombre: ha muerto, o en que se apoya
	ld hl,0f01ah		;da2d   ; Que ha pasado
	bit 6,(hl)		;da30   ; Muerto
	jr nz,pinta_paso		;da32   ; No se mueve nadie mas, solo se pinta
	call plantas		;da34   ; Las plantas
	call bola_de_fuego		;da37   ; La bola de fuego
	call dramin		;da3a   ; Dramin
	call cara_de_dramin		;da3d   ; Su cara al soltar el huevo
	call globo		;da40   ; El globo
	call gyolon		;da43   ; Gyolon
	call los_dos_bokepin		;da46   ; Los dos Bokepin
	call los_dos_flatter		;da49   ; Los dos Flatter
	call bomba		;da4c   ; La bomba
	call explosion		;da4f   ; La explosion
	call hombre		;da52   ; El hombre
	call techo_gira		;da55   ; El techo da vueltas
	call sale_bola		;da58   ; Sale otra bola de fuego
	call adelanta_bokepin		;da5b   ; Adelanta a los Bokepin
	call lleva_globo		;da5e   ; El globo, con el mando
	call un_sonido		;da61   ; Un sonido
	jr pinta_paso		;da64
otro_paso:
	jr partida		;da66
pinta_paso:
	call borra_vaciadas		;da68   ; Borra las casillas que se han quedado vacias
	call pinta_hombre		;da6b   ; El hombre
pinta_bichos:		; Tambien al final de la partida, con las caras cambiadas
	call pinta_bola		;da6e   ; La bola de fuego
	call pinta_huevo		;da71   ; El huevo
	call pinta_dramin		;da74   ; Dramin
	call pinta_globo		;da77   ; El globo
	call pinta_gyolon		;da7a   ; Gyolon
	call pinta_bokepin_1		;da7d   ; Los Bokepin
	call pinta_bokepin_2		;da80
	call pinta_flatter_1		;da83   ; Los Flatter
	call pinta_flatter_2		;da86
	call pinta_bomba		;da89   ; La bomba
	call pinta_techo_y_explosion		;da8c   ; Los ladrillos, la explosion y el charco
	call cifras_de_bombas		;da8f   ; Las cifras de las bombas
	call pinta_bombas		;da92   ; Y a la pantalla
	ld a,(0f0dah)		;da95   ; En la demostracion
	cp 003h		;da98   ; Sin mando no se juega: es el guion
	call c,pinta_puntos		;da9a   ; no se escriben los puntos
	ld a,(0f01ah)		;da9d   ; Algo que contar al BASIC?
	and a			;daa0   ; Nada
	jr z,sin_novedad		;daa1
	and 07fh		;daa3   ; Quita el bit de haber salido
	call nz,plantas		;daa5   ; Si ha muerto o hay pausa, las plantas dan un paso mas
	ret			;daa8
sin_novedad:
	ld a,(0f0dah)		;daa9   ; En la demostracion
	cp 003h		;daac   ; 0 a 2, alguien juega
	jr c,pausa_y_otro		;daae
	call pinta_hit_space		;dab0   ; HIT SPACE KEY
	call alguien_pulsa		;dab3   ; Mira si alguien pulsa el disparo
	and a			;dab6   ; Nadie
	jr z,pausa_y_otro		;dab7
	ret			;dab9   ; Alguien: vuelve al BASIC, que saca el menu
pausa_y_otro:
	call pausa		;daba   ; La pausa, que es la velocidad del juego
	jr otro_paso		;dabd

; ----------------------------------------------------------------------
; DATOS hueco_1: Ceros
;   0xdabf..0xdad0  (17 bytes)
DATA_hueco_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; dabf  ................
	defb 000h	; dacf

; ======================================================================
; CODIGO 0xdad0..0xdafa  (42 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL AZAR =====
; ----------------------------------------------------------------------
azar:		; Sale en A y se queda en F01F
	ld a,(0f0dah)		;dad0   ; Con que se juega
	cp 003h		;dad3   ; La demostracion es 0xFF
	jr c,azar_r		;dad5   ; Jugando, el registro R; en la demostracion, bytes de la memoria
	ld hl,(0f01dh)		;dad7   ; Por donde va
	ld de,0d700h		;dada   ; Hasta 0xD700
	push hl			;dadd
	sbc hl,de		;dade   ; Ha llegado al final?
	pop hl			;dae0
	jr nz,azar_atras		;dae1   ; Todavia no ha llegado
	ld hl,0d800h		;dae3   ; Vuelta a empezar desde 0xD7FF
azar_atras:
	dec hl			;dae6   ; Hacia atras
	ld (0f01dh),hl		;dae7   ; Por donde va el azar de la demostracion
	ld a,(hl)			;daea   ; Por eso la demostracion sale siempre igual
	ld (0f01fh),a		;daeb   ; El ultimo numero al azar
	ret			;daee
azar_r:
	ld a,(0f01fh)		;daef   ; El anterior
	ld b,a			;daf2
	ld a,r		;daf3   ; R, que cambia con cada instruccion
	xor b			;daf5   ; Mezclado con el anterior
	ld (0f01fh),a		;daf6   ; El ultimo numero al azar
	ret			;daf9

; ----------------------------------------------------------------------
; DATOS hueco_2: Unos FF que sobran
;   0xdafa..0xdb00  (6 bytes)
DATA_hueco_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; dafa

; ======================================================================
; CODIGO 0xdb00..0xdbc3  (195 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS PUNTOS =====
; ----------------------------------------------------------------------
suma_nada:		; Solo saca las cifras (linea 720)
	ld de,00000h		;db00   ; Nada que sumar
	jr suma		;db03
suma_10:		; Los puntos se guardan en decenas: el ultimo cero va pintado
	ld de,00001h		;db05   ; Un Bokepin o un Flatter
	jr suma		;db08
suma_50:
	ld de,00005h		;db0a   ; Un Gyolon o una bola de fuego
	jr suma		;db0d
suma_200:
	ld de,00014h		;db0f   ; La bomba estaba apoyada en un bicho
	jr suma		;db12
suma_500:
	ld de,00032h		;db14   ; Un Dramin, o el premio del nivel
suma:
	ld hl,(0f03ah)		;db17   ; Los puntos
	add hl,de			;db1a   ; No mira si se pasa: con 65.536 decenas vuelve a cero
	ld (0f03ah),hl		;db1b   ; Los puntos
	ld hl,0f05ah		;db1e   ; Las cifras
	push hl			;db21
	ld hl,(0f03ah)		;db22   ; Se descuentan una a una
	ld de,02710h		;db25   ; Las decenas de millar
	call cuantas_veces		;db28
	ex de,hl			;db2b
	pop hl			;db2c
	ld (hl),b			;db2d   ; La cifra
	push hl			;db2e
	ex de,hl			;db2f
	ld de,003e8h		;db30   ; Los millares
	call cuantas_veces		;db33
	ex de,hl			;db36
	pop hl			;db37
	inc hl			;db38
	ld (hl),b			;db39   ; La cifra
	push hl			;db3a
	ex de,hl			;db3b
	ld de,00064h		;db3c   ; Las centenas
	call cuantas_veces		;db3f
	ex de,hl			;db42
	pop hl			;db43
	inc hl			;db44
	ld (hl),b			;db45   ; La cifra
	push hl			;db46
	ex de,hl			;db47
	ld de,0000ah		;db48   ; Las decenas
	call cuantas_veces		;db4b
	ex de,hl			;db4e
	pop hl			;db4f
	inc hl			;db50
	ld (hl),b			;db51   ; La cifra
	push hl			;db52
	ex de,hl			;db53
	ld de,00001h		;db54   ; Las unidades
	call cuantas_veces		;db57
	ex de,hl			;db5a
	pop hl			;db5b
	inc hl			;db5c
	ld (hl),b			;db5d   ; La cifra
	inc hl			;db5e
	ld b,000h		;db5f   ; Y el cero del final
	ld (hl),b			;db61
	ret			;db62
cuantas_veces:		; DE en HL: cuantas, en B; lo que sobra, en HL
	ld b,000h		;db63   ; Ninguna todavia
	and a			;db65
otra_vez:
	sbc hl,de		;db66   ; Le quita DE
	jr c,deja_el_resto		;db68   ; Ya no cabe
	inc b			;db6a   ; Una mas
	jr otra_vez		;db6b
deja_el_resto:
	add hl,de			;db6d   ; Devuelve lo quitado de mas
	ret			;db6e
nivel_siguiente:		; USR, linea 1090
	ld hl,0f03eh		;db6f   ; El nivel
	ld a,(hl)			;db72
	inc a			;db73   ; Un byte: tras el 255 viene el 0
	ld (hl),a			;db74
	ld hl,0f07ah		;db75   ; Sus dos cifras
	push hl			;db78
	ld hl,(0f03eh)		;db79   ; El nivel
	ld h,000h		;db7c   ; El nivel es de un byte
	ld de,0000ah		;db7e   ; En decenas
	call cuantas_veces		;db81   ; Del 100 en adelante la primera "cifra" pasa de 9 y se ve una letra
	ex de,hl			;db84
	pop hl			;db85
	ld (hl),b			;db86   ; Las decenas
	inc hl			;db87
	ld (hl),e			;db88   ; Las unidades
	ret			;db89
cifras_de_bombas:		; USR7
	ld hl,0f07ch		;db8a   ; Sus dos cifras
	push hl			;db8d
	ld hl,(0f2dfh)		;db8e   ; Las bombas
	ld h,000h		;db91   ; Las bombas tambien
	ld de,0000ah		;db93   ; En decenas
	call cuantas_veces		;db96
	ex de,hl			;db99
	pop hl			;db9a
	ld (hl),b			;db9b   ; Las decenas
	inc hl			;db9c
	ld (hl),e			;db9d   ; Las unidades
	ret			;db9e

; ----------------------------------------------------------------------
; ===== EL TABLERO =====
; ----------------------------------------------------------------------
memoria_a_ff:		; USR, linea 70. Lo de fuera del tablero se queda asi, y es lo que hace de pared y de suelo
	ld hl,0f000h		;db9f   ; Toda la memoria del juego
	ld bc,00300h		;dba2   ; 768 bytes
otro_ff:
	ld (hl),0ffh		;dba5   ; A FF
	inc hl			;dba7
	dec bc			;dba8
	ld a,b			;dba9
	or c			;dbaa
	jr nz,otro_ff		;dbab   ; Los 768
vacia_tablero:		; USR9
	ld de,00008h		;dbad   ; Las ocho columnas que no son tablero
	ld hl,0f041h		;dbb0   ; Desde la fila 2, columna 1
	ld a,000h		;dbb3   ; Nada
	ld b,015h		;dbb5   ; 21 filas
vacia_fila:
	push bc			;dbb7
	ld b,018h		;dbb8   ; 24 columnas
vacia_casilla:
	ld (hl),a			;dbba
	inc hl			;dbbb
	djnz vacia_casilla		;dbbc
	add hl,de			;dbbe   ; A la fila de abajo
	pop bc			;dbbf
	djnz vacia_fila		;dbc0
	ret			;dbc2

; ----------------------------------------------------------------------
; DATOS hueco_3: Ceros
;   0xdbc3..0xdbc6  (3 bytes)
DATA_hueco_3:
	defb 000h,000h,000h	; dbc3

; ======================================================================
; CODIGO 0xdbc6..0xeaf8  (3890 bytes)
; ======================================================================


pon_2x2:		; Escribe A en las cuatro casillas de HL
	and a			;dbc6
	push de			;dbc7
	ld de,00020h		;dbc8   ; Una fila
	push hl			;dbcb
	ld (hl),a			;dbcc   ; Arriba a la izquierda
	inc hl			;dbcd
	ld (hl),a			;dbce   ; Arriba a la derecha
	add hl,de			;dbcf
	ld (hl),a			;dbd0   ; Abajo a la derecha
	dec hl			;dbd1
	ld (hl),a			;dbd2   ; Abajo a la izquierda
	pop hl			;dbd3
	pop de			;dbd4
	ret			;dbd5

; ----------------------------------------------------------------------
; ===== LAS PLANTAS =====
; Un cascote que llega al suelo brota. Son doce sitios, de dos columnas cada uno. Cada etapa dura 64 pasos.
; ----------------------------------------------------------------------
plantas:
	ld a,(0f01bh)		;dbd6   ; El reloj
	and 03fh		;dbd9   ; Uno de cada 64 pasos
	ret nz			;dbdb
	ld de,0f2d9h		;dbdc   ; Hasta la columna 24 de la fila 22
	ld hl,0f2c1h		;dbdf   ; Desde la 1
otra_planta:
	ld a,(hl)			;dbe2   ; Las dos casillas del suelo, juntas
	push hl			;dbe3   ; La casilla de la planta
	inc hl			;dbe4
	ld b,(hl)			;dbe5   ; La de al lado
	pop hl			;dbe6
	or b			;dbe7   ; La que tenga algo
	cp 0a0h		;dbe8   ; Marchita del todo
	jr nz,mira_cascote		;dbea   ; Ni eso
	ld bc,000d8h		;dbec   ; Se queda con el dibujo de la marchita
	ld a,002h		;dbef   ; y las casillas en 1: al paso siguiente se borra
	jr crece		;dbf1
mira_cascote:
	cp 0f0h		;dbf3   ; Cascotes
	jr nz,mira_brote		;dbf5   ; Ni cascotes
	ld a,0a3h		;dbf7   ; Un brote
	ld (hl),a			;dbf9
	inc hl			;dbfa
	ld (hl),a			;dbfb
	dec hl			;dbfc
	ld (0f09ah),hl		;dbfd   ; Donde se pinta
	push de			;dc00   ; Las dos casillas
	push hl			;dc01
	ld hl,000e4h		;dc02   ; El dibujo del brote: solo la fila de abajo
	ld (0f0bbh),hl		;dc05   ; El dibujo
	call a_la_pantalla		;dc08   ; Su sitio en la VRAM
	call pinta_dos		;dc0b   ; Dos casillas
	pop hl			;dc0e
	pop de			;dc0f
	jr planta_siguiente		;dc10
mira_brote:
	cp 0a3h		;dc12   ; El brote pasa a capullo
	jr nz,mira_capullo		;dc14   ; Ni un brote
	ld bc,000e0h		;dc16   ; Su dibujo
	jr crece		;dc19
mira_capullo:
	cp 0a2h		;dc1b   ; El capullo se abre
	jr nz,mira_flor		;dc1d   ; Ni un capullo
	ld bc,000dch		;dc1f   ; La flor: con ella se saca el globo
	jr crece		;dc22
mira_flor:
	cp 0a1h		;dc24   ; La flor se marchita
	jr nz,planta_siguiente		;dc26   ; Ni una flor
	ld bc,000d8h		;dc28   ; Marchita
crece:
	push de			;dc2b
	push hl			;dc2c
	ld de,00020h		;dc2d   ; La planta ya ocupa dos filas
	dec a			;dc30   ; La etapa siguiente
	and a			;dc31
	sbc hl,de		;dc32   ; La fila de arriba
	ld (0f09ah),hl		;dc34   ; Donde se pinta
	ld (0f0bbh),bc		;dc37   ; El dibujo
	call pon_2x2		;dc3b   ; Sus cuatro casillas
	call a_la_pantalla		;dc3e   ; Su sitio en la VRAM
	call pinta_2x2		;dc41   ; La pinta
	pop hl			;dc44
	pop de			;dc45
planta_siguiente:
	inc hl			;dc46   ; Dos columnas mas alla
	inc hl			;dc47
	and a			;dc48
	push hl			;dc49
	sbc hl,de		;dc4a   ; Se ha acabado la fila?
	pop hl			;dc4c
	jr c,otra_planta		;dc4d   ; Queda fila
	ret			;dc4f

; ----------------------------------------------------------------------
; ===== LOS CASCOTES =====
; ----------------------------------------------------------------------
cascotes:		; Caen una fila cada dos pasos
	ld a,(0f01bh)		;dc50   ; El reloj
	and 001h		;dc53   ; Uno de cada dos pasos
	ret nz			;dc55
	ld b,015h		;dc56   ; 21 filas, de abajo arriba
	ld hl,0f2b8h		;dc58   ; Desde la fila 21, columna 24
	ld de,00020h		;dc5b   ; Una fila
otra_casilla:
	ld a,(hl)			;dc5e   ; Que hay
	cp 0f0h		;dc5f   ; Un cascote?
	jr nz,casilla_siguiente		;dc61   ; No
	ld (hl),001h		;dc63   ; Lo quita de aqui
	push hl			;dc65
	add hl,de			;dc66   ; La de debajo
	ld a,(hl)			;dc67   ; Hay algo?
	and a			;dc68   ; Un hueco es 0
	jr nz,no_cae		;dc69   ; Ocupada
	ld (hl),0f0h		;dc6b   ; Libre: cae
	pop hl			;dc6d
	jr casilla_siguiente		;dc6e
no_cae:
	pop hl			;dc70
	ld (hl),0f0h		;dc71   ; Vuelve a ponerlo
casilla_siguiente:
	dec hl			;dc73   ; Hacia la izquierda
	ld a,l			;dc74
	and 01fh		;dc75   ; Hasta la columna 0
	jr nz,otra_casilla		;dc77
	push de			;dc79
	ld de,00008h		;dc7a   ; A la fila de arriba
	sbc hl,de		;dc7d
	pop de			;dc7f
	djnz otra_casilla		;dc80   ; Las 21
	ret			;dc82

; ----------------------------------------------------------------------
; ===== ROMPER EL TECHO =====
; ----------------------------------------------------------------------
rompe_techo:		; HL, donde ha muerto alguien: el ladrillo que tiene encima, en su columna izquierda, recibe un golpe
	push hl			;dc83
	ld hl,00094h		;dc84   ; El dibujo del ladrillo de un golpe
	ld (0f0bbh),hl		;dc87   ; El dibujo
	pop hl			;dc8a
	ld a,l			;dc8b   ; La columna
	and 01fh		;dc8c   ; Las cinco cifras de la columna
	set 5,a		;dc8e   ; En la fila 1
	ld l,a			;dc90   ; La casilla del techo
	ld h,0f0h		;dc91   ; El tablero
	ld a,(hl)			;dc93   ; El ladrillo
	and a			;dc94
	ret z			;dc95   ; Ya no lo habia
	dec a			;dc96   ; Un golpe: F2 pasa a F1
	cp 0f0h		;dc97   ; Y F1 seria F0, que ahi es que se rompe
	jr nz,golpeado		;dc99   ; Quedaba uno
	ld a,001h		;dc9b   ; Un hueco, y a borrarlo
golpeado:
	ld (hl),a			;dc9d   ; Como queda
	ld de,00020h		;dc9e
	and a			;dca1
	add hl,de			;dca2   ; Debajo
	ld a,0f0h		;dca3
	ld (hl),0f0h		;dca5   ; Cae un cascote, se rompa o no
	ld (0f09ah),hl		;dca7   ; Donde se pinta
	call a_la_pantalla		;dcaa   ; Su sitio en la VRAM
	call pinta_una		;dcad   ; Pinta el cascote
	ret			;dcb0

; ----------------------------------------------------------------------
; ===== MIRAR LAS CUATRO CASILLAS =====
; ----------------------------------------------------------------------
copia_2x2:		; Las cuatro casillas de HL, a F0FA: las dos de arriba y las dos de abajo
	ld de,0f0fah		;dcb1   ; La copia
	ld bc,0001fh		;dcb4   ; Una fila menos una
	ld a,(hl)			;dcb7   ; Arriba a la izquierda
	ld (de),a			;dcb8   ; Copiada
	inc hl			;dcb9
	inc de			;dcba
	ld a,(hl)			;dcbb   ; Arriba a la derecha
	ld (de),a			;dcbc   ; Copiada
	and a			;dcbd
	add hl,bc			;dcbe   ; A la fila de abajo
	inc de			;dcbf
	ld a,(hl)			;dcc0   ; Abajo a la izquierda
	ld (de),a			;dcc1   ; Copiada
	inc hl			;dcc2
	inc de			;dcc3
	ld a,(hl)			;dcc4   ; Abajo a la derecha
	ld (de),a			;dcc5   ; Copiada
	ret			;dcc6
hay_explosion:		; A = FF si alguna es de la explosion o del charco (10 a 1F)
	call copia_2x2		;dcc7   ; Las cuatro
	ld hl,0f0fah		;dcca   ; La copia de las cuatro casillas
	ld b,004h		;dccd   ; Una a una
mira_una:
	ld a,(hl)			;dccf
	and 0f0h		;dcd0   ; Que clase de cosa es
	cp 010h		;dcd2   ; La explosion o el charco
	jr z,si_hay		;dcd4   ; Si es ella, ya esta
	inc hl			;dcd6
	djnz mira_una		;dcd7   ; Las cuatro
	xor a			;dcd9   ; Ninguna
	ret			;dcda
si_hay:
	ld a,0ffh		;dcdb   ; Si
	ret			;dcdd

; ----------------------------------------------------------------------
; ===== NADIE LA LLAMA: PONER EL TECHO =====
; Dos entradas (de un golpe y de dos) para llenar la fila 1 de ladrillos y pintarla. El juego lo hace con POKE en la linea 1140 y lo
; pinta la rutina de cada paso.
; ----------------------------------------------------------------------
techo_de_un_golpe:		; No la llama nadie
	ld hl,00094h		;dcde   ; El dibujo del ladrillo de un golpe
	ld a,0f1h		;dce1   ; Y su casilla
	jr techo		;dce3
techo_de_dos_golpes:		; No la llama nadie
	ld hl,00093h		;dce5   ; El dibujo del de dos golpes
	ld a,0f2h		;dce8   ; Y su casilla
techo:
	ld (0f0bbh),hl		;dcea   ; El dibujo
	ld hl,0f021h		;dced   ; La fila 1, columna 1
	ld (0f09ah),hl		;dcf0   ; La casilla que se pinta
	ld b,018h		;dcf3   ; 24 ladrillos
techo_casilla:
	ld (hl),a			;dcf5   ; En el tablero
	inc hl			;dcf6
	djnz techo_casilla		;dcf7
	ld hl,(0f09ah)		;dcf9   ; Desde el primero
	ld b,018h		;dcfc   ; Los 24
techo_pinta:
	push hl			;dcfe
	push bc			;dcff
	call a_la_pantalla		;dd00   ; Su sitio en la VRAM
	call pinta_una		;dd03   ; Lo pinta
	pop bc			;dd06
	pop hl			;dd07
	inc hl			;dd08   ; El siguiente
	ld (0f09ah),hl		;dd09   ; La casilla que se pinta
	djnz techo_pinta		;dd0c
	ret			;dd0e

; ----------------------------------------------------------------------
; ===== UN BICHO MUERE =====
; ----------------------------------------------------------------------
revienta:		; Se queda la estrella azul un paso y suena
	ld a,002h		;dd0f   ; Dos pasos hasta borrarse
	ld (0f09ah),hl		;dd11   ; Donde se pinta
	call pon_2x2		;dd14   ; Las cuatro casillas
	ld hl,0001ch		;dd17   ; La estrella azul
	ld (0f0bbh),hl		;dd1a   ; El dibujo
	call a_la_pantalla		;dd1d   ; Su sitio en la VRAM
	call pinta_2x2		;dd20   ; La pinta
	ld hl,0f0ddh		;dd23   ; Los sonidos
	set 7,(hl)		;dd26   ; El de reventar
	ret			;dd28

; ----------------------------------------------------------------------
; ===== LAS OCHO DIRECCIONES =====
; ----------------------------------------------------------------------
mueve:		; HL, una casilla en la direccion A: 1 arriba, 3 derecha, 5 abajo, 7 izquierda, y entre medias las diagonales
	ld de,00020h		;dd29   ; Una fila
	and a			;dd2c
	cp 008h		;dd2d   ; Arriba a la izquierda
	jr nz,mueve_7		;dd2f   ; De la 8 a la 1
	sbc hl,de		;dd31   ; Sube
	dec hl			;dd33   ; y a la izquierda
	ret			;dd34
mueve_7:
	cp 007h		;dd35   ; Izquierda
	jr nz,mueve_6		;dd37
	dec hl			;dd39
	ret			;dd3a
mueve_6:
	cp 006h		;dd3b   ; Abajo a la izquierda
	jr nz,mueve_5		;dd3d
	add hl,de			;dd3f   ; Baja
	dec hl			;dd40
	ret			;dd41
mueve_5:
	cp 005h		;dd42   ; Abajo
	jr nz,mueve_4		;dd44
	add hl,de			;dd46
	ret			;dd47
mueve_4:
	cp 004h		;dd48   ; Abajo a la derecha
	jr nz,mueve_3		;dd4a
	add hl,de			;dd4c   ; Baja
	inc hl			;dd4d
	ret			;dd4e
mueve_3:
	cp 003h		;dd4f   ; Derecha
	jr nz,mueve_2		;dd51
	inc hl			;dd53
	ret			;dd54
mueve_2:
	cp 002h		;dd55   ; Arriba a la derecha
	jr nz,mueve_1		;dd57
	sbc hl,de		;dd59   ; Sube
	inc hl			;dd5b
	ret			;dd5c
mueve_1:
	cp 001h		;dd5d   ; Arriba
	ret nz			;dd5f   ; Con 0 no se mueve
	sbc hl,de		;dd60
	ret			;dd62

; ----------------------------------------------------------------------
; ===== LA BOLA DE FUEGO (FIREBALL) =====
; ----------------------------------------------------------------------
bola_de_fuego:
	ld a,(0f11ch)		;dd63   ; Si la hay
	and a			;dd66
	ret z			;dd67
	ld a,(0f01bh)		;dd68   ; El reloj
	ld b,a			;dd6b
	and 001h		;dd6c   ; Dos dibujos que se turnan
	or 090h		;dd6e   ; El dibujo 90 o el 91
	ld (0f11ch),a		;dd70   ; La bola de fuego: su dibujo
	ld a,b			;dd73
	and 001h		;dd74   ; Se mueve uno de cada dos pasos
	ret nz			;dd76
	ld hl,(0f11ah)		;dd77   ; Donde esta
	push hl			;dd7a
	call hay_explosion		;dd7b   ; Le ha dado la explosion?
	pop hl			;dd7e
	and a			;dd7f
	jr z,bola_se_mueve		;dd80   ; No
	push hl			;dd82
	call rompe_techo		;dd83   ; Un golpe al techo
	pop hl			;dd86
	xor a			;dd87
	ld (0f11ch),a		;dd88   ; Fuera
	call revienta		;dd8b   ; La estrella
	ld a,001h		;dd8e   ; Si
	ld (0f07eh),a		;dd90   ; Esta explosion ha matado
	call suma_50		;dd93   ; 50 puntos; la hoja del menu dice 200
	ret			;dd96
bola_se_mueve:
	ld hl,(0f11ah)		;dd97   ; De donde estaba
	ld a,001h		;dd9a   ; Se borra
	call pon_2x2		;dd9c
	ld a,(0f11dh)		;dd9f   ; Los pasos que le quedan en esta direccion
	dec a			;dda2   ; Uno menos
	jr z,bola_descansa		;dda3   ; Ninguno: descansa
	ld (0f11dh),a		;dda5   ; La bola de fuego: los pasos que le quedan
	ld a,(0f11fh)		;dda8   ; Hacia donde va
	call mueve		;ddab   ; Un paso
	ld (0f09eh),hl		;ddae   ; El sitio de paso, que nadie lee
	push hl			;ddb1
	call copia_2x2		;ddb2   ; Que hay alli
	pop hl			;ddb5
	ld a,h			;ddb6
	cp 0f1h		;ddb7   ; No sube de la fila 8
	jr c,bola_gira		;ddb9   ; Demasiado alta
	ld de,0f2a0h		;ddbb   ; Ni baja de la 20
	push hl			;ddbe
	or a			;ddbf
	sbc hl,de		;ddc0   ; Por debajo?
	pop hl			;ddc2
	jr nc,bola_gira		;ddc3   ; Demasiado baja
	ld de,0f0fah		;ddc5   ; Las cuatro casillas
	ld b,004h		;ddc8
bola_mira_una:
	ld a,(de)			;ddca
	inc de			;ddcb
	cp 0ffh		;ddcc   ; Una seta o la pared
	jr z,bola_gira		;ddce
	djnz bola_mira_una		;ddd0   ; Las cuatro
	ld (0f11ah),hl		;ddd2   ; Lo demas lo atraviesa
	jr bola_se_pone		;ddd5
bola_gira:
	call azar		;ddd7   ; Otra direccion al azar
	and 007h		;ddda   ; De 1 a 8
	inc a			;dddc   ; Direcciones del 1 al 8
	ld (0f11fh),a		;dddd   ; La bola de fuego: hacia donde va
	jr bola_se_pone		;dde0
bola_descansa:
	ld hl,0f11eh		;dde2   ; Los turnos de descanso
	ld a,(hl)			;dde5
	dec a			;dde6   ; Uno menos
	ld (hl),a			;dde7
	jr nz,bola_se_pone		;dde8   ; Todavia descansa
	ld a,003h		;ddea   ; Los tres de la proxima vez
	ld (hl),a			;ddec
	call azar		;dded   ; Cuantos pasos dara: de 0 a 3
	and 003h		;ddf0   ; Con el 0, la cuenta empieza en 255 y no descansa en mucho rato
	ld (0f11dh),a		;ddf2   ; La bola de fuego: los pasos que le quedan
bola_se_pone:
	ld hl,(0f11ah)		;ddf5   ; Donde esta ahora
	ld a,(0f11ch)		;ddf8   ; La bola de fuego: su dibujo
	call pon_2x2		;ddfb   ; En el tablero
	ret			;ddfe

; ----------------------------------------------------------------------
; ===== EL HUEVO DE DRAMIN Y SU CHARCO =====
; ----------------------------------------------------------------------
llena_charco:		; Escribe A de un lado al otro del charco, en dos filas
	ld hl,(0f15ch)		;ddff   ; El lado derecho
	ld de,(0f15ah)		;de02   ; El izquierdo
	or a			;de06
	sbc hl,de		;de07   ; Cuanto mide
	ld b,l			;de09
	inc b			;de0a   ; El ancho cuenta los dos lados
	ex de,hl			;de0b
	push bc			;de0c
charco_arriba:
	ld (hl),a			;de0d   ; La fila de arriba
	inc hl			;de0e
	djnz charco_arriba		;de0f
	pop bc			;de11
	ld de,00020h		;de12   ; A la de abajo
	ld hl,(0f15ah)		;de15   ; El charco: el lado izquierdo
	add hl,de			;de18
charco_abajo:
	ld (hl),a			;de19   ; La fila de abajo
	inc hl			;de1a
	djnz charco_abajo		;de1b
	ret			;de1d
charco:		; Crece siete pasos y desaparece
	ld hl,(0f15ah)		;de1e   ; El lado izquierdo
	ld a,(0f15eh)		;de21   ; Lo que le queda
	and a			;de24
	jr nz,charco_crece		;de25
	ld (0f13dh),a		;de27   ; Se acabo: ni huevo ni charco
	inc a			;de2a   ; Las casillas, a borrar
	call llena_charco		;de2b
	ret			;de2e
charco_crece:
	cp 001h		;de2f   ; En el ultimo paso
	jr nz,charco_izquierda		;de31
	ld a,l			;de33
	bit 0,a		;de34   ; solo si cae en columna par
	jr nz,charco_se_pone		;de36
charco_izquierda:
	dec hl			;de38   ; Una casilla mas a la izquierda
	ld a,l			;de39
	and 01fh		;de3a   ; La columna
	jr z,charco_derecha		;de3c   ; Hasta el borde
	ld (0f15ah),hl		;de3e   ; El charco: el lado izquierdo
charco_derecha:
	ld hl,(0f15ch)		;de41   ; Una mas a la derecha
	inc hl			;de44
	ld a,l			;de45
	and 01fh		;de46   ; La columna
	cp 019h		;de48   ; Hasta el borde
	jr z,charco_se_pone		;de4a
	ld (0f15ch),hl		;de4c   ; El charco: el lado derecho
charco_se_pone:
	ld a,(0f01bh)		;de4f   ; El reloj
	and 001h		;de52   ; Dos dibujos que se turnan
	or 014h		;de54   ; El dibujo 14 o el 15
	call llena_charco		;de56   ; En el tablero: el que lo toque muere
	ld hl,0f15eh		;de59   ; El charco: los pasos que le quedan
	ld a,(hl)			;de5c
	dec a			;de5d   ; Un paso menos
	ld (hl),a			;de5e
	ld hl,0f0ddh		;de5f   ; Los sonidos
	set 5,(hl)		;de62   ; El del charco
	ret			;de64
huevo:
	ld a,(0f13dh)		;de65   ; En que fase esta: 0 no hay, 1 ya es charco, de 2 a 4 huevo
	and a			;de68
	ret z			;de69
	cp 001h		;de6a   ; El charco
	jr nz,huevo_entero		;de6c
	call charco		;de6e
	ret			;de71
huevo_entero:
	ld hl,(0f13ah)		;de72   ; Donde esta
	push hl			;de75   ; Se guarda el sitio
	call hay_explosion		;de76   ; Le ha dado la explosion?
	pop hl			;de79
	and a			;de7a
	jr z,huevo_cae		;de7b
	ld a,001h		;de7d   ; A charco: ni puntos ni golpe al techo
	ld (0f13dh),a		;de7f   ; El huevo: la fase
	call revienta		;de82   ; La estrella
	jr huevo_a_charco		;de85
huevo_cae:
	ld a,001h		;de87
	push hl			;de89
	call pon_2x2		;de8a   ; Se borra
	pop hl			;de8d
	ld de,00040h		;de8e   ; Dos filas mas abajo
	push hl			;de91
	add hl,de			;de92
	ld d,h			;de93
	ld e,l			;de94
	ld a,(hl)			;de95   ; Lo que tiene debajo
	inc hl			;de96
	ld b,(hl)			;de97   ; La otra
	pop hl			;de98
	or b			;de99
	and 0e0h		;de9a   ; Solido?
	jr z,huevo_al_aire		;de9c
	call escurre		;de9e   ; Se escurre si solo se apoya en una esquina
	jr huevo_se_pone		;dea1
huevo_al_aire:
	ld a,008h		;dea3   ; Mientras cae, la cuenta no empieza
	ld (0f13ch),a		;dea5   ; El huevo: la cuenta
	ex de,hl			;dea8
	ld de,00020h		;dea9   ; Una fila mas abajo
	sbc hl,de		;deac
huevo_se_pone:
	ld (0f13ah),hl		;deae   ; Donde esta ahora
	ld a,(0f13dh)		;deb1   ; La fase
	dec a			;deb4   ; De la fase
	dec a			;deb5
	or 060h		;deb6   ; Entero, rajado o roto
	ld (0f13eh),a		;deb8   ; El huevo: su dibujo
	call pon_2x2		;debb   ; En el tablero
	ld hl,0f13ch		;debe   ; La cuenta
	ld a,(hl)			;dec1
	dec a			;dec2   ; Uno menos
	ld (hl),a			;dec3
	ret nz			;dec4
	ld a,008h		;dec5   ; Otros ocho pasos
	ld (hl),a			;dec7
	inc hl			;dec8
	ld a,(hl)			;dec9
	dec a			;deca   ; Uno menos
	ld (hl),a			;decb   ; La fase siguiente
	cp 001h		;decc   ; Aun no se ha roto
	ret nz			;dece
huevo_a_charco:
	ld hl,(0f13ah)		;decf   ; El charco empieza donde estaba
	ld (0f15ah),hl		;ded2   ; El charco: el lado izquierdo
	inc hl			;ded5   ; y mide dos casillas
	ld (0f15ch),hl		;ded6   ; El charco: el lado derecho
	ld a,007h		;ded9   ; Siete pasos
	ld (0f15eh),a		;dedb   ; El charco: los pasos que le quedan
	ret			;dede

; ----------------------------------------------------------------------
; ===== DRAMIN =====
; ----------------------------------------------------------------------
dramin:
	ld a,(0f17ch)		;dedf   ; Si esta
	and a			;dee2
	ret z			;dee3
	ld hl,(0f17ah)		;dee4   ; Donde esta
	push hl			;dee7   ; Se guarda el sitio
	call hay_explosion		;dee8   ; Le ha dado la explosion?
	pop hl			;deeb
	and a			;deec
	jr z,dramin_aletea		;deed   ; No
	xor a			;deef
	ld (0f17ch),a		;def0   ; Fuera
	ld a,002h		;def3   ; Dos pasos hasta borrarse
	push hl			;def5
	call pon_2x2		;def6   ; Las cuatro casillas, a borrar
	pop hl			;def9
	push hl			;defa
	call rompe_techo		;defb   ; Un golpe al techo
	pop hl			;defe
	call revienta		;deff   ; La estrella
	ld a,001h		;df02   ; Si
	ld (0f07eh),a		;df04   ; Esta explosion ha matado
	call suma_500		;df07   ; 500 puntos
	ret			;df0a
dramin_aletea:
	ld a,(0f01bh)		;df0b   ; El reloj
	bit 0,a		;df0e
	jr nz,dramin_vuela		;df10   ; Uno de cada dos pasos
	bit 1,a		;df12   ; El bit 1 y el 2 del reloj eligen
	jr nz,dramin_ala_2		;df14
	ld a,051h		;df16   ; Las alas: en medio
	jr dramin_dibujo		;df18
dramin_ala_2:
	bit 2,a		;df1a   ; Con el bit 1 puesto
	jr nz,dramin_ala_3		;df1c
	ld a,050h		;df1e   ; arriba
	jr dramin_dibujo		;df20
dramin_ala_3:
	ld a,052h		;df22   ; o abajo
dramin_dibujo:
	ld (0f17ch),a		;df24   ; Dramin: su dibujo
dramin_vuela:
	ld a,(0f01bh)		;df27   ; El reloj
	and 007h		;df2a   ; Se mueve uno de cada ocho pasos
	jr nz,dramin_pone		;df2c
	push hl			;df2e
	call azar		;df2f   ; Al azar
	pop hl			;df32
	and 003h		;df33   ; y uno de cada cuatro de esos
	jr nz,dramin_se_pone		;df35
	ld a,001h		;df37
	push hl			;df39
	call pon_2x2		;df3a   ; Se borra de donde estaba
	pop hl			;df3d
	ld a,(0f17dh)		;df3e   ; Hacia donde va
	and a			;df41
	jr nz,dramin_derecha		;df42   ; 1 a la derecha, 0 a la izquierda
	dec hl			;df44   ; A la izquierda
	dec hl			;df45
dramin_derecha:
	inc hl			;df46
	ld a,l			;df47   ; La columna
	and 01fh		;df48
	cp 001h		;df4a   ; El borde izquierdo
	jr z,dramin_se_vuelve		;df4c
	ld a,l			;df4e
	and 01fh		;df4f   ; La columna
	cp 017h		;df51   ; El derecho
	jr nz,dramin_se_pone		;df53
dramin_se_vuelve:
	ld a,(0f17dh)		;df55   ; Cambia de lado
	cpl			;df58
	and 001h		;df59   ; De 0 a 1 y de 1 a 0
	ld (0f17dh),a		;df5b   ; Dramin: hacia donde va
dramin_se_pone:
	ld (0f17ah),hl		;df5e   ; Donde esta ahora
	ld a,(0f17ch)		;df61   ; Dramin: su dibujo
	call pon_2x2		;df64   ; En el tablero
	ret			;df67
dramin_pone:
	ld a,(0f01bh)		;df68   ; El reloj
	cpl			;df6b   ; Dos pasos seguidos de cada 64
	and 03eh		;df6c
	ret nz			;df6e   ; Ahora no toca
	ld a,l			;df6f
	and 001h		;df70   ; Solo en columna impar, para que el huevo caiga sobre el sitio de una planta
	ret z			;df72
	ld de,00040h		;df73   ; Las dos casillas de debajo
	add hl,de			;df76
	ld a,(hl)			;df77
	inc hl			;df78
	ld b,(hl)			;df79
	and b			;df7a   ; Libres?
	ret nz			;df7b   ; Las dos vacias
	ld a,(0f13dh)		;df7c   ; Y que no haya otro huevo
	and a			;df7f
	ret nz			;df80
	ld a,(0f15eh)		;df81   ; ni charco
	and a			;df84
	ret nz			;df85
	dec hl			;df86
	ld (0f13ah),hl		;df87   ; El huevo, debajo de Dramin
	ld hl,0f13ch		;df8a   ; El huevo: la cuenta
	ld a,003h		;df8d   ; Tres pasos hasta la fase siguiente, si no cae
	ld (hl),a			;df8f
	inc hl			;df90
	inc a			;df91   ; Huevo entero
	ld (hl),a			;df92
	inc hl			;df93
	ld a,062h		;df94   ; Su casilla
	ld (hl),a			;df96
	ld a,053h		;df97   ; La cara de haber puesto
	ld (0f17ch),a		;df99   ; Dramin: su dibujo
	ret			;df9c

; ----------------------------------------------------------------------
; ===== REBOTAR =====
; ----------------------------------------------------------------------
apunta_casilla:		; Mete en C un bit: 1 si la casilla HL esta ocupada
	rlc c		;df9d   ; Los de antes, un sitio a la izquierda
	ld a,(hl)			;df9f   ; Que hay
	and 0f0h		;dfa0   ; De 10 en adelante estorba
	jr nz,apunta_ocupada		;dfa2   ; Ocupada
	res 0,c		;dfa4   ; Libre
	ret			;dfa6
apunta_ocupada:
	set 0,c		;dfa7
	ret			;dfa9
rebota:		; Entra con la direccion en E y el sitio nuevo en HL; sale la direccion en A, y F07F distinto de 0 si ha chocado
	ld c,000h		;dfaa   ; Sin apuntar
	push hl			;dfac   ; La esquina
	call apunta_casilla		;dfad   ; Arriba a la izquierda: acabara en el bit 3
	inc hl			;dfb0
	call apunta_casilla		;dfb1   ; Arriba a la derecha: el 2
	push de			;dfb4
	ld de,00020h		;dfb5   ; A la fila de abajo
	add hl,de			;dfb8
	pop de			;dfb9
	call apunta_casilla		;dfba   ; Abajo a la derecha: el 1
	dec hl			;dfbd
	call apunta_casilla		;dfbe   ; Abajo a la izquierda: el 0
	pop hl			;dfc1
	ld b,000h		;dfc2   ; Cuantos cuartos de vuelta hay que girar el dibujo
	ld a,e			;dfc4   ; para que la direccion quede como si fuera 1 o 2
	cp 003h		;dfc5   ; 1 o 2
	jr c,gira		;dfc7   ; 1 y 2: ninguno
	cp 005h		;dfc9   ; 3 o 4
	jr c,cuartos_uno		;dfcb   ; 3 y 4: uno
	cp 007h		;dfcd   ; 5 o 6
	jr c,cuartos_dos		;dfcf   ; 5 y 6: dos
	inc b			;dfd1   ; 7 y 8: tres
cuartos_dos:
	inc b			;dfd2   ; Tercero
cuartos_uno:
	inc b			;dfd3   ; Segundo
gira:
	ld a,b			;dfd4
	and a			;dfd5
	jr z,mira_choque		;dfd6   ; No hay que girarlo
gira_un_cuarto:
	rlc c		;dfd8   ; Un cuarto de vuelta: cada esquina pasa a la siguiente
	bit 4,c		;dfda   ; La que se sale por la izquierda
	jr nz,gira_entra		;dfdc
	res 0,c		;dfde   ; vuelve a entrar por la derecha
	jr gira_otro		;dfe0
gira_entra:
	set 0,c		;dfe2
gira_otro:
	djnz gira_un_cuarto		;dfe4
mira_choque:
	ld a,c			;dfe6
	and 00fh		;dfe7   ; Las cuatro esquinas
	ld b,000h		;dfe9   ; Sin girar
	push af			;dfeb
	xor a			;dfec
	ld (0f07fh),a		;dfed   ; Todavia no ha chocado
	pop af			;dff0
	and a			;dff1
	jr z,gira_lo_que_toque		;dff2   ; Nada delante
	ld (0f07fh),a		;dff4   ; Ha chocado
	bit 0,e		;dff7   ; Recta o diagonal?
	jr z,diagonal		;dff9
	bit 3,a		;dffb   ; Recta: la esquina de delante a la izquierda
	jr z,recta_derecha		;dffd
	bit 2,a		;dfff   ; y la de delante a la derecha
	jr z,recta_una		;e001
	jr recta_dos		;e003   ; Las dos: media vuelta
recta_derecha:
	inc b			;e005   ; Solo la derecha: tres cuartos
recta_dos:
	inc b			;e006   ; Dos cuartos
recta_una:
	inc b			;e007   ; Solo la izquierda: un cuarto
	jr gira_lo_que_toque		;e008
diagonal:
	and 00bh		;e00a   ; En diagonal, la de atras no cuenta
	jr z,diagonal_dos		;e00c
	bit 3,a		;e00e   ; La de la izquierda
	jr z,diagonal_tres		;e010
	bit 1,a		;e012   ; La de la derecha
	jr z,diagonal_una		;e014
	jr diagonal_dos		;e016
diagonal_tres:
	inc b			;e018   ; Tres
diagonal_dos:
	inc b			;e019   ; Dos
diagonal_una:
	inc b			;e01a
gira_lo_que_toque:
	ld a,b			;e01b   ; Cuartos de vuelta
	ld b,000h		;e01c
	cp 003h		;e01e   ; De cuartos a direcciones: dos por cuarto
	jr z,mas_seis		;e020
	cp 002h		;e022   ; Dos cuartos
	jr z,mas_cuatro		;e024
	cp 001h		;e026   ; Un cuarto
	jr z,mas_dos		;e028
	jr direccion_nueva		;e02a   ; Recto, sin choque
mas_seis:
	inc b			;e02c   ; Seis
	inc b			;e02d
mas_cuatro:
	inc b			;e02e   ; Cuatro
	inc b			;e02f
mas_dos:
	inc b			;e030   ; Dos
	inc b			;e031
direccion_nueva:
	ld a,e			;e032
	add a,b			;e033   ; La de antes mas el giro
	cp 009h		;e034   ; De la 8 se pasa a la 1
	jr c,mira_arriba		;e036
	ld b,008h		;e038
	sub b			;e03a   ; Lo que sobra de 8
mira_arriba:
	ld d,a			;e03b
	push hl			;e03c
	push de			;e03d
	ld de,0f0a0h		;e03e   ; Las cuatro primeras filas
	or a			;e041
	sbc hl,de		;e042
	pop de			;e044
	pop hl			;e045
	jr nc,rebota_suena		;e046   ; Mas abajo, vale la que ha salido
	ld (0f07fh),a		;e048   ; Arriba del todo, aunque no haya chocado,
	push hl			;e04b
	push de			;e04c
	call azar		;e04d   ; al azar
	pop de			;e050
	pop hl			;e051
	and 003h		;e052
	bit 0,a		;e054   ; La mitad de las veces
	jr nz,arriba_otra		;e056
	ld d,005h		;e058   ; hacia abajo
	jr rebota_suena		;e05a
arriba_otra:
	bit 1,a		;e05c
	jr nz,arriba_derecha		;e05e
	ld d,006h		;e060   ; Una de cada cuatro, abajo a la izquierda
	jr rebota_suena		;e062
arriba_derecha:
	ld d,004h		;e064   ; Y otra, abajo a la derecha
rebota_suena:
	ld a,(0f07fh)		;e066   ; Ha chocado?
	and a			;e069
	jr z,rebota_fin		;e06a
	push hl			;e06c
	ld hl,0f0ddh		;e06d   ; Los sonidos
	set 0,(hl)		;e070   ; El del rebote
	pop hl			;e072
rebota_fin:
	ld a,d			;e073   ; La direccion
	ret			;e074

; ----------------------------------------------------------------------
; ===== GYOLON =====
; ----------------------------------------------------------------------
gyolon:
	ld a,(0f03eh)		;e075   ; El nivel
	and 003h		;e078   ; Solo en el 4, el 8, el 12...
	cp 000h		;e07a   ; El resto de dividir entre 4
	ret nz			;e07c
	ld a,(0f1bch)		;e07d   ; Esta fuera?
	and a			;e080
	jr nz,gyolon_fuera		;e081
	ld hl,(0f1beh)		;e083   ; Lo que falta para que salga
	ld a,h			;e086   ; Ya
	or l			;e087   ; Ya es cero?
	jr z,gyolon_sale		;e088
	dec hl			;e08a
	ld (0f1beh),hl		;e08b   ; Un paso menos
	ret			;e08e
gyolon_sale:
	call azar		;e08f   ; De que lado
	and 001h		;e092
	jr nz,gyolon_por_la_derecha		;e094
	ld hl,0f0a1h		;e096   ; Fila 5, columna 1
	ld a,008h		;e099   ; y sube a la izquierda
	jr gyolon_cabe		;e09b
gyolon_por_la_derecha:
	ld hl,0f0b7h		;e09d   ; Fila 5, columna 23
	ld a,002h		;e0a0   ; y sube a la derecha
gyolon_cabe:
	ld (0f1bah),hl		;e0a2   ; Donde
	ld (0f1bdh),a		;e0a5   ; Hacia donde
	call copia_2x2		;e0a8   ; Lo que hay alli
	ld hl,0f0fah		;e0ab   ; La copia de las cuatro casillas
	ld b,004h		;e0ae   ; Las cuatro casillas
gyolon_mira_una:
	ld a,(hl)			;e0b0   ; Que hay
	and 0e0h		;e0b1   ; Algo por el que no se pasa
	ret nz			;e0b3   ; Lo vuelve a intentar al paso siguiente
	inc hl			;e0b4
	djnz gyolon_mira_una		;e0b5
	ld a,081h		;e0b7   ; Sale
	ld (0f1bch),a		;e0b9   ; Gyolon: su dibujo
	ld hl,00180h		;e0bc   ; Para la proxima vez, 384 pasos
	ld (0f1beh),hl		;e0bf   ; Se apunta ya
	ld hl,0f0ddh		;e0c2   ; Los sonidos
	bit 1,(hl)		;e0c5   ; Tenia que ser set 1,(hl): asi no suena nada al salir
	ret			;e0c7
gyolon_fuera:
	ld hl,(0f1bah)		;e0c8   ; Donde esta
	push hl			;e0cb   ; Se guarda el sitio
	call hay_explosion		;e0cc   ; Le ha dado la explosion?
	pop hl			;e0cf
	and a			;e0d0
	jr z,gyolon_ojos		;e0d1   ; No
	xor a			;e0d3
	ld (0f1bch),a		;e0d4   ; Fuera
	push hl			;e0d7
	call rompe_techo		;e0d8   ; Un golpe al techo
	pop hl			;e0db
	call revienta		;e0dc   ; La estrella
	ld a,001h		;e0df   ; Si
	ld (0f07eh),a		;e0e1   ; Esta explosion ha matado
	call suma_50		;e0e4   ; 50 puntos; la hoja del menu dice 200
	ret			;e0e7
gyolon_ojos:
	ld a,(0f01bh)		;e0e8   ; El reloj
	bit 0,a		;e0eb   ; Uno de cada dos pasos
	jr nz,gyolon_vuela		;e0ed   ; En los impares no cambia
	bit 2,a		;e0ef   ; El bit 2 y el 3 del reloj eligen
	jr nz,gyolon_ojo_2		;e0f1
	ld a,081h		;e0f3   ; El ojo en el centro
	jr gyolon_dibujo		;e0f5
gyolon_ojo_2:
	bit 3,a		;e0f7   ; Con el bit 2 puesto
	jr nz,gyolon_ojo_3		;e0f9
	ld a,080h		;e0fb   ; a un lado
	jr gyolon_dibujo		;e0fd
gyolon_ojo_3:
	ld a,082h		;e0ff   ; o al otro
gyolon_dibujo:
	ld (0f1bch),a		;e101   ; Gyolon: su dibujo
gyolon_vuela:
	ld a,(0f01bh)		;e104   ; El reloj
	and 000h		;e107   ; Con 0 se mueve en todos los pasos; con otro numero iria mas despacio
	ret nz			;e109
	ld a,001h		;e10a   ; De donde estaba
	push hl			;e10c
	call pon_2x2		;e10d   ; Se borra
	pop hl			;e110
	ld a,(0f1bdh)		;e111   ; Hacia donde va
	push af			;e114   ; Se guarda la de antes
	call mueve		;e115   ; Un paso
	pop af			;e118
	ld e,a			;e119
	push hl			;e11a
	call rebota		;e11b   ; Con que choca
	pop hl			;e11e
	ld (0f1bdh),a		;e11f   ; La direccion que sale
	ld a,(0f07fh)		;e122   ; Ha chocado?
	and a			;e125
	jr z,gyolon_avanza		;e126
	ld a,083h		;e128   ; Si: cierra el ojo y no se mueve
	ld (0f1bch),a		;e12a   ; Gyolon: su dibujo
	jr gyolon_se_pone		;e12d
gyolon_avanza:
	ld (0f1bah),hl		;e12f   ; Donde esta ahora
gyolon_se_pone:
	ld hl,(0f1bah)		;e132   ; Gyolon: donde esta
	ld a,(0f1bch)		;e135   ; Gyolon: su dibujo
	call pon_2x2		;e138   ; En el tablero
	ret			;e13b

; ----------------------------------------------------------------------
; ===== LOS BOKEPIN =====
; ----------------------------------------------------------------------
bokepin:		; Con la ficha de uno de los dos en F19A
	ld a,(0f19ch)		;e13c   ; Esta fuera?
	and a			;e13f
	jr nz,bokepin_fuera		;e140
	ld hl,(0f19eh)		;e142   ; Lo que falta para que salga
	ld a,h			;e145   ; Ya
	or l			;e146   ; Ya es cero?
	jr z,bokepin_sale		;e147
	dec hl			;e149   ; Un paso menos
	ld (0f19eh),hl		;e14a   ; La ficha de trabajo: lo que falta, o en quien se apoya
	ret			;e14d
bokepin_sale:
	call azar		;e14e   ; De que lado
	and 001h		;e151
	jr nz,bokepin_por_la_derecha		;e153
	ld hl,0f0c2h		;e155   ; Fila 6, columna 2
	jr bokepin_cabe		;e158
bokepin_por_la_derecha:
	ld hl,0f0d6h		;e15a   ; Fila 6, columna 22
bokepin_cabe:
	ld (0f19ah),hl		;e15d   ; Donde
	push hl			;e160
	call azar		;e161   ; Hacia donde: arriba o abajo a la derecha
	pop hl			;e164
	and 002h		;e165
	inc a			;e167
	inc a			;e168
	ld (0f19dh),a		;e169   ; 2 o 4
	call copia_2x2		;e16c   ; Lo que hay alli
	ld hl,0f0fah		;e16f   ; La copia de las cuatro casillas
	ld b,004h		;e172   ; Las cuatro casillas
bokepin_mira_una:
	ld a,(hl)			;e174   ; Que hay
	and 0e0h		;e175   ; Algo por el que no se pasa
	ret nz			;e177   ; Lo vuelve a intentar al paso siguiente
	inc hl			;e178
	djnz bokepin_mira_una		;e179
	ld a,081h		;e17b   ; Sale, con un 81, que es de Gyolon: hasta el paso siguiente se le ve la cara del final
	ld (0f19ch),a		;e17d   ; La ficha de trabajo: el dibujo
	ld hl,00020h		;e180   ; Para la proxima vez, 32 pasos
	ld (0f19eh),hl		;e183   ; La ficha de trabajo: lo que falta, o en quien se apoya
	ld hl,0f0ddh		;e186   ; Los sonidos
	bit 1,(hl)		;e189   ; Otra vez bit por set: no suena al salir
	ret			;e18b
bokepin_fuera:
	ld hl,(0f19ah)		;e18c   ; Donde esta
	push hl			;e18f   ; Se guarda el sitio
	call hay_explosion		;e190   ; Le ha dado la explosion?
	pop hl			;e193
	and a			;e194
	jr z,bokepin_ojos		;e195   ; No
	xor a			;e197
	ld (0f19ch),a		;e198   ; Fuera
	push hl			;e19b
	call rompe_techo		;e19c   ; Un golpe al techo
	pop hl			;e19f
	call revienta		;e1a0   ; La estrella
	ld a,001h		;e1a3   ; Si
	ld (0f07eh),a		;e1a5   ; Esta explosion ha matado
	call suma_10		;e1a8   ; 10 puntos
	ret			;e1ab
bokepin_ojos:
	ld a,(0f01bh)		;e1ac   ; El reloj
	bit 0,a		;e1af   ; Uno de cada dos pasos
	jr nz,bokepin_vuela		;e1b1
	bit 1,a		;e1b3   ; El bit 1 y el 2 del reloj eligen
	jr nz,bokepin_ojos_2		;e1b5
	ld a,071h		;e1b7   ; Los ojos al frente
	jr bokepin_dibujo		;e1b9
bokepin_ojos_2:
	bit 2,a		;e1bb   ; Con el bit 1 puesto
	jr nz,bokepin_ojos_3		;e1bd
	ld a,070h		;e1bf   ; a un lado
	jr bokepin_dibujo		;e1c1
bokepin_ojos_3:
	ld a,072h		;e1c3   ; o al otro
bokepin_dibujo:
	ld (0f19ch),a		;e1c5   ; La ficha de trabajo: el dibujo
bokepin_vuela:
	ld a,(0f01bh)		;e1c8   ; El reloj
	and 001h		;e1cb   ; Se mueve uno de cada dos pasos
	ret nz			;e1cd
	ld a,001h		;e1ce   ; De donde estaba
	push hl			;e1d0
	call pon_2x2		;e1d1   ; Se borra
	pop hl			;e1d4
	ld a,(0f19dh)		;e1d5   ; Hacia donde va
	push af			;e1d8   ; Se guarda la de antes
	call mueve		;e1d9   ; Un paso
	pop af			;e1dc
	ld e,a			;e1dd
	push hl			;e1de
	call rebota		;e1df   ; Con que choca
	pop hl			;e1e2
	ld (0f19dh),a		;e1e3   ; La direccion que sale
	ld a,(0f07fh)		;e1e6   ; Ha chocado?
	and a			;e1e9
	jr z,bokepin_avanza		;e1ea
	ld a,073h		;e1ec   ; Si: aprieta los ojos
	ld (0f19ch),a		;e1ee   ; La ficha de trabajo: el dibujo
	ld a,(0f19dh)		;e1f1   ; Hacia donde sale
	cp 003h		;e1f4   ; A la derecha
	jr nz,bokepin_izquierda		;e1f6
	inc hl			;e1f8   ; Una columna
	jr bokepin_baja		;e1f9
bokepin_izquierda:
	cp 007h		;e1fb   ; A la izquierda
	jr nz,bokepin_se_pone		;e1fd
	dec hl			;e1ff   ; Una columna
bokepin_baja:
	ld de,00040h		;e200   ; Dos filas mas abajo
	or a			;e203
	add hl,de			;e204
	ld a,(hl)			;e205   ; Libre?
	inc hl			;e206
	ld b,(hl)			;e207   ; Las dos de debajo
	dec hl			;e208
	or b			;e209
	jr nz,bokepin_se_pone		;e20a   ; No hay sitio
	ld de,00020h		;e20c   ; Si lo esta, se queda una fila mas abajo: baja al rebotar de lado
	or a			;e20f
	sbc hl,de		;e210
bokepin_avanza:
	ld (0f19ah),hl		;e212   ; Donde esta ahora
bokepin_se_pone:
	ld hl,(0f19ah)		;e215   ; La ficha de trabajo: donde esta
	ld a,(0f19ch)		;e218   ; La ficha de trabajo: el dibujo
	call pon_2x2		;e21b   ; En el tablero
	ret			;e21e
coge_ficha:		; La ficha HL, a la de trabajo
	ld de,0f19ah		;e21f   ; La de trabajo
	ld bc,00006h		;e222   ; Seis bytes
	ldir		;e225
	ret			;e227
deja_ficha:		; Y de vuelta, a DE
	ld hl,0f19ah		;e228   ; La de trabajo
	ld bc,00006h		;e22b   ; Seis bytes
	ldir		;e22e
	ret			;e230
los_dos_bokepin:
	ld hl,0f1dah		;e231   ; El primero
	call coge_ficha		;e234
	call bokepin		;e237
	ld de,0f1dah		;e23a   ; El primer Bokepin: su ficha
	call deja_ficha		;e23d
	ld hl,0f1fah		;e240   ; El segundo
	call coge_ficha		;e243
	call bokepin		;e246
	ld de,0f1fah		;e249   ; El segundo Bokepin: su ficha
	call deja_ficha		;e24c
	ret			;e24f

; ----------------------------------------------------------------------
; ===== NADIE LA LLAMA: OTRO GLOBO =====
; Se parece a la del globo de 0xEA7C y a la de los Bokepin: mueve la ficha de trabajo cada dos o cada cuatro pasos y baja al
; rebotar de lado. Se cambia a si misma el numero del and de 0xE28B.
; ----------------------------------------------------------------------
vuelo_viejo:		; No la llama nadie
	ld a,(0f19ch)		;e250   ; Si la hay
	and a			;e253
	ret z			;e254
	ld hl,0e28ch		;e255   ; El numero del and de mas abajo
	cp 040h		;e258   ; El dibujo 40
	jr nz,vuelo_deprisa		;e25a
	ld a,003h		;e25c   ; Uno de cada cuatro pasos
	jr vuelo_apunta		;e25e
vuelo_deprisa:
	ld a,001h		;e260   ; Los demas, uno de cada dos
vuelo_apunta:
	ld (hl),a			;e262   ; Se escribe dentro de la instruccion
	ld hl,(0f19ah)		;e263   ; Donde esta
	call hay_explosion		;e266   ; Le ha dado la explosion?
	and a			;e269
	jr nz,vuelo_revienta		;e26a
	ld hl,0f0fah		;e26c   ; Las cuatro casillas
	ld b,004h		;e26f
vuelo_mira_una:
	ld a,(hl)			;e271
	and 0f0h		;e272
	inc hl			;e274
	cp 090h		;e275   ; La bola de fuego tambien lo revienta
	jr z,vuelo_revienta		;e277
	djnz vuelo_mira_una		;e279
	jr vuelo_se_mueve		;e27b
vuelo_revienta:
	xor a			;e27d
	ld (0f19ch),a		;e27e   ; Fuera
	ld hl,(0f19ah)		;e281   ; La ficha de trabajo: donde esta
	call revienta		;e284   ; La estrella
	ret			;e287
vuelo_se_mueve:
	ld a,(0f01bh)		;e288   ; El reloj
	and 003h		;e28b   ; El numero que se cambia
	ret nz			;e28d
	ld hl,(0f19ah)		;e28e   ; La ficha de trabajo: donde esta
	ld a,001h		;e291
	push hl			;e293
	call pon_2x2		;e294   ; Se borra
	pop hl			;e297
	ld a,(0f19dh)		;e298   ; La ficha de trabajo: hacia donde va
	push af			;e29b
	call mueve		;e29c   ; Un paso
	pop af			;e29f
	ld e,a			;e2a0
	push hl			;e2a1
	call rebota		;e2a2   ; Con que choca
	pop hl			;e2a5
	ld (0f19dh),a		;e2a6   ; La ficha de trabajo: hacia donde va
	ld a,(0f07fh)		;e2a9   ; Ha chocado?
	and a			;e2ac
	jr z,vuelo_avanza		;e2ad
	ld a,(0f19dh)		;e2af   ; Hacia donde sale
	cp 003h		;e2b2
	jr nz,vuelo_izquierda		;e2b4
	inc hl			;e2b6   ; A la derecha
	jr vuelo_baja		;e2b7
vuelo_izquierda:
	cp 007h		;e2b9
	jr nz,vuelo_se_pone		;e2bb
	dec hl			;e2bd   ; A la izquierda
vuelo_baja:
	ld de,00040h		;e2be   ; Dos filas mas abajo
	or a			;e2c1
	add hl,de			;e2c2
	ld a,(hl)			;e2c3   ; Libre?
	inc hl			;e2c4
	ld b,(hl)			;e2c5
	dec hl			;e2c6
	or b			;e2c7
	jr nz,vuelo_se_pone		;e2c8
	ld de,00020h		;e2ca   ; Una fila mas abajo
	or a			;e2cd
	sbc hl,de		;e2ce
vuelo_avanza:
	ld (0f19ah),hl		;e2d0   ; La ficha de trabajo: donde esta
vuelo_se_pone:
	ld hl,(0f19ah)		;e2d3   ; La ficha de trabajo: donde esta
	ld a,(0f19ch)		;e2d6   ; La ficha de trabajo: el dibujo
	call pon_2x2		;e2d9   ; En el tablero
	ret			;e2dc

; ----------------------------------------------------------------------
; ===== EN QUE SE APOYA =====
; ----------------------------------------------------------------------
en_que_se_apoya:		; De la ficha de trabajo: si tiene justo debajo un Gyolon, un Bokepin, el globo o un Flatter, apunta su ficha
	xor a			;e2dd   ; Sin nadie debajo
	ld (0f19fh),a		;e2de   ; La ficha de trabajo: en quien se apoya
	ld hl,(0f19ah)		;e2e1   ; Donde esta
	ld de,00040h		;e2e4   ; Dos filas mas abajo
	add hl,de			;e2e7
	ex de,hl			;e2e8
	ld hl,0f1bah		;e2e9   ; Desde la ficha de Gyolon
	ld b,006h		;e2ec   ; Seis: Gyolon, los Bokepin, el globo y los Flatter
mira_ficha:
	push hl			;e2ee
	inc hl			;e2ef
	inc hl			;e2f0
	ld a,(hl)			;e2f1   ; Esta fuera?
	pop hl			;e2f2
	and a			;e2f3
	jr z,ficha_siguiente		;e2f4
	push hl			;e2f6
	push de			;e2f7
	push bc			;e2f8   ; Quedan
	ld c,(hl)			;e2f9   ; Donde esta ese
	inc hl			;e2fa
	ld b,(hl)			;e2fb
	ld h,b			;e2fc   ; La direccion del otro
	ld l,c			;e2fd
	pop bc			;e2fe
	or a			;e2ff
	sbc hl,de		;e300   ; Justo debajo?
	pop de			;e302
	pop hl			;e303
	jr z,se_apoya		;e304
ficha_siguiente:
	push de			;e306
	ld de,00020h		;e307   ; Las fichas van de fila en fila
	or a			;e30a
	add hl,de			;e30b
	pop de			;e30c
	djnz mira_ficha		;e30d
	ret			;e30f
se_apoya:
	ld (0f19eh),hl		;e310   ; Ira a donde vaya el
	ret			;e313

; ----------------------------------------------------------------------
; ===== LOS FLATTER =====
; ----------------------------------------------------------------------
flatter:		; Con la ficha de uno de los dos en F19A
	ld a,(0f03eh)		;e314   ; El nivel
	and 003h		;e317   ; Solo en el 3, el 7, el 11...
	cp 003h		;e319
	ret nz			;e31b
	ld a,(0f19ch)		;e31c   ; Esta fuera?
	and a			;e31f
	jr nz,flatter_fuera		;e320
	ld hl,(0f19eh)		;e322   ; Lo que falta para que salga
	ld a,h			;e325   ; Ya
	or l			;e326   ; Ya es cero?
	jr z,flatter_sale		;e327
	dec hl			;e329   ; Un paso menos
	ld (0f19eh),hl		;e32a   ; La ficha de trabajo: lo que falta, o en quien se apoya
	ret			;e32d
flatter_sale:
	call azar		;e32e   ; De que lado
	and 001h		;e331
	jr nz,flatter_por_la_derecha		;e333
	ld hl,0f0a2h		;e335   ; Fila 5, columna 2
	ld a,001h		;e338   ; hacia la derecha
	jr flatter_cabe		;e33a
flatter_por_la_derecha:
	ld hl,0f0b6h		;e33c   ; Fila 5, columna 22
	ld a,000h		;e33f   ; hacia la izquierda
flatter_cabe:
	ld (0f19ah),hl		;e341   ; Donde
	ld (0f19dh),a		;e344   ; Hacia donde
	call copia_2x2		;e347   ; Lo que hay alli
	ld hl,0f0fah		;e34a   ; La copia de las cuatro casillas
	ld b,004h		;e34d   ; Las cuatro casillas
flatter_mira_una:
	ld a,(hl)			;e34f   ; Que hay
	and 0e0h		;e350   ; Algo por el que no se pasa
	ret nz			;e352   ; Lo vuelve a intentar al paso siguiente
	inc hl			;e353
	djnz flatter_mira_una		;e354
	ld a,041h		;e356   ; Sale
	ld (0f19ch),a		;e358   ; La ficha de trabajo: el dibujo
	ld hl,00300h		;e35b   ; Para la proxima vez, 768 pasos
	ld (0f19eh),hl		;e35e   ; La ficha de trabajo: lo que falta, o en quien se apoya
	ld hl,0f0ddh		;e361   ; Los sonidos
	bit 1,(hl)		;e364   ; Tambien aqui bit por set
	ret			;e366
flatter_fuera:
	ld hl,(0f19ah)		;e367   ; Donde esta
	push hl			;e36a   ; Se guarda el sitio
	call hay_explosion		;e36b   ; Le ha dado la explosion?
	pop hl			;e36e
	and a			;e36f
	jr z,flatter_gira		;e370   ; No
	xor a			;e372
	ld (0f19ch),a		;e373   ; Fuera
	push hl			;e376
	call rompe_techo		;e377   ; Un golpe al techo
	pop hl			;e37a
	call revienta		;e37b   ; La estrella
	ld a,001h		;e37e   ; Si
	ld (0f07eh),a		;e380   ; Esta explosion ha matado
	call suma_10		;e383   ; 10 puntos; la hoja del menu dice 50
	ret			;e386
flatter_gira:
	ld a,(0f01bh)		;e387   ; El reloj
	ld b,a			;e38a
	and 003h		;e38b   ; Cuatro dibujos, uno por paso
	or 040h		;e38d   ; De 40 a 43
	ld (0f19ch),a		;e38f   ; La ficha de trabajo: el dibujo
	ld a,b			;e392
	bit 3,a		;e393   ; Ocho pasos se mueve en todos
	jr nz,flatter_vuela		;e395
	bit 0,a		;e397   ; y otros ocho, uno de cada dos
	ret z			;e399
flatter_vuela:
	ld hl,(0f19ah)		;e39a   ; La ficha de trabajo: donde esta
	ld a,001h		;e39d   ; De donde estaba
	push hl			;e39f
	call pon_2x2		;e3a0   ; Se borra
	pop hl			;e3a3
	ld a,l			;e3a4
	and 01fh		;e3a5   ; La columna
	cp 001h		;e3a7   ; El borde izquierdo
	jr z,flatter_se_vuelve		;e3a9
	ld a,l			;e3ab
	and 01fh		;e3ac
	cp 017h		;e3ae   ; El derecho
	jr nz,flatter_avanza		;e3b0
flatter_se_vuelve:
	push hl			;e3b2
	ld hl,0f19dh		;e3b3   ; Cambia de lado
	ld a,(hl)			;e3b6
	cpl			;e3b7   ; Al reves
	ld (hl),a			;e3b8
	pop hl			;e3b9
	ld de,00020h		;e3ba   ; y baja una fila
	add hl,de			;e3bd
flatter_avanza:
	ld a,(0f19dh)		;e3be   ; Hacia donde va
	bit 0,a		;e3c1   ; A la derecha
	jr nz,flatter_derecha		;e3c3
	dec hl			;e3c5   ; A la izquierda
	dec hl			;e3c6
flatter_derecha:
	inc hl			;e3c7
	push hl			;e3c8
	ld bc,0f2c0h		;e3c9   ; Hasta la fila 21
	or a			;e3cc
	sbc hl,bc		;e3cd
	pop hl			;e3cf
	jr c,flatter_se_pone		;e3d0
	or a			;e3d2
	sbc hl,de		;e3d3   ; Que no la pase: no mira si hay algo en medio
flatter_se_pone:
	ld (0f19ah),hl		;e3d5   ; Donde esta ahora
	ld a,(0f19ch)		;e3d8   ; La ficha de trabajo: el dibujo
	call pon_2x2		;e3db   ; En el tablero
	ret			;e3de
los_dos_flatter:
	ld hl,0f23ah		;e3df   ; El primero
	call coge_ficha		;e3e2
	call flatter		;e3e5
	ld de,0f23ah		;e3e8   ; El primer Flatter: su ficha
	call deja_ficha		;e3eb
	ld hl,0f25ah		;e3ee   ; El segundo
	call coge_ficha		;e3f1
	call flatter		;e3f4
	ld de,0f25ah		;e3f7   ; El segundo Flatter: su ficha
	call deja_ficha		;e3fa
	ret			;e3fd

; ----------------------------------------------------------------------
; ===== LA BOMBA =====
; ----------------------------------------------------------------------
apoya_bomba:
	ld a,(0f27ch)		;e3fe   ; Si la hay
	and a			;e401
	ret z			;e402
	ld hl,(0f27ah)		;e403   ; Donde esta
	ld a,001h		;e406   ; Se borra
	call pon_2x2		;e408
	ld hl,0f27ah		;e40b   ; Su ficha, a la de trabajo
	ld de,0f19ah		;e40e   ; La ficha de trabajo: donde esta
	ld bc,00006h		;e411
	ldir		;e414
	call en_que_se_apoya		;e416   ; Se apoya en alguien?
	ld hl,0f19ah		;e419   ; Y de vuelta
	ld de,0f27ah		;e41c   ; La bomba: donde esta
	ld bc,00006h		;e41f
	ldir		;e422
	ret			;e424
hay_solido:		; A = FF si por alguna de las cuatro casillas de HL no se puede pasar
	call copia_2x2		;e425
	ld hl,0f0fah		;e428   ; La copia de las cuatro casillas
	ld b,004h		;e42b   ; Las cuatro
solido_una:
	ld a,(hl)			;e42d
	and 0e0h		;e42e   ; De 20 en adelante
	jr nz,solido_si		;e430   ; Una basta
	inc hl			;e432
	djnz solido_una		;e433
	xor a			;e435
	ret			;e436
solido_si:
	ld a,0ffh		;e437
	ret			;e439

; ----------------------------------------------------------------------
; ===== LA EXPLOSION =====
; Cuatro pasos: 2 x 2, 4 x 4, 6 x 6 y a borrar. Escribe sobre todo lo que haya, setas incluidas, menos en el techo.
; ----------------------------------------------------------------------
explosion:
	ld a,(0f29ch)		;e43a   ; Lo que le queda
	and a			;e43d
	ret z			;e43e
	ld hl,0f0ddh		;e43f   ; Los sonidos
	set 6,(hl)		;e442   ; El de la explosion
	cp 001h		;e444   ; El ultimo paso
	jr nz,explosion_mide		;e446
	inc a			;e448   ; mide lo mismo que el anterior: lo borra
explosion_mide:
	rlca			;e449   ; El lado es 10 menos el doble de lo que queda
	ld b,a			;e44a   ; El doble de lo que queda
	ld a,00ah		;e44b
	and a			;e44d
	sub b			;e44e
	ld d,a			;e44f
	ld hl,(0f29ah)		;e450   ; Su esquina de arriba a la izquierda
	ld a,h			;e453
	and a			;e454   ; Aun sin sitio
	jr nz,explosion_filas		;e455
	ld hl,(0f27ah)		;e457   ; Donde estaba la bomba
	ld (0f29ah),hl		;e45a   ; La explosion: su esquina
explosion_filas:
	ld b,d			;e45d
explosion_fila:
	push bc			;e45e
	ld b,d			;e45f
	push hl			;e460
explosion_casilla:
	push hl			;e461
	push de			;e462
	ld de,0f2e0h		;e463   ; Por debajo de la fila 22
	or a			;e466
	sbc hl,de		;e467
	pop de			;e469
	pop hl			;e46a
	jr nc,explosion_siguiente		;e46b   ; Fuera
	push hl			;e46d
	push de			;e46e
	ld de,0f040h		;e46f   ; Por encima de la 2: el techo no lo toca
	or a			;e472
	sbc hl,de		;e473
	pop de			;e475
	pop hl			;e476
	jr c,explosion_siguiente		;e477   ; Fuera
	ld a,l			;e479
	and 01fh		;e47a   ; La columna 0
	jr z,explosion_siguiente		;e47c   ; Fuera
	ld c,a			;e47e
	ld a,l			;e47f
	and 01fh		;e480   ; De la 25 en adelante
	cp 019h		;e482   ; La columna 25
	ld a,c			;e484
	jr nc,explosion_siguiente		;e485
	ld a,(0f29ch)		;e487   ; Lo que queda
	cp 001h		;e48a   ; En el ultimo paso escribe 1: a borrar
	jr z,explosion_escribe		;e48c
	push hl			;e48e
	push de			;e48f
	ld de,(0f27ah)		;e490   ; Donde estaba la bomba
	ld a,e			;e494   ; La fila entera
	and 01fh		;e495   ; Su columna
	ld c,a			;e497
	ld a,e			;e498   ; El final de su fila
	or 01fh		;e499
	ld e,a			;e49b
	ld a,l			;e49c
	and 01fh		;e49d   ; La columna de esta casilla
	sub c			;e49f   ; A que lado cae
	jr z,cuarto_izquierda		;e4a0   ; La misma columna cuenta como izquierda
	jr c,cuarto_izquierda		;e4a2
	or a			;e4a4   ; Contra el final de la fila de la bomba
	sbc hl,de		;e4a5   ; Por encima o por debajo
	jr nc,cuarto_abajo_derecha		;e4a7
	ld a,002h		;e4a9   ; Arriba a la derecha
	jr cuarto_listo		;e4ab
cuarto_abajo_derecha:
	ld a,003h		;e4ad   ; Abajo a la derecha
	jr cuarto_listo		;e4af
cuarto_izquierda:
	or a			;e4b1
	sbc hl,de		;e4b2
	jr nc,cuarto_abajo_izquierda		;e4b4
	ld a,000h		;e4b6   ; Arriba a la izquierda
	jr cuarto_listo		;e4b8
cuarto_abajo_izquierda:
	ld a,001h		;e4ba   ; Abajo a la izquierda
cuarto_listo:
	or 010h		;e4bc   ; De 10 a 13
	pop de			;e4be
	pop hl			;e4bf
explosion_escribe:
	ld (hl),a			;e4c0   ; En el tablero, sin mirar que habia
explosion_siguiente:
	inc hl			;e4c1
	djnz explosion_casilla		;e4c2   ; La casilla de al lado
	pop hl			;e4c4
	ld bc,00020h		;e4c5   ; A la fila siguiente
	add hl,bc			;e4c8
	pop bc			;e4c9
	djnz explosion_fila		;e4ca   ; La fila siguiente
	ld hl,(0f29ah)		;e4cc   ; La esquina, una casilla arriba y otra a la izquierda
	dec hl			;e4cf
	ld bc,00020h		;e4d0
	or a			;e4d3
	sbc hl,bc		;e4d4
	ld a,(0f29ch)		;e4d6   ; Menos en el penultimo paso, que ya no crece
	cp 002h		;e4d9   ; En el penultimo
	jr z,explosion_acaba		;e4db
	ld (0f29ah),hl		;e4dd   ; La explosion: su esquina
explosion_acaba:
	ld hl,0f29ch		;e4e0   ; La explosion: lo que le queda
	ld a,(hl)			;e4e3
	dec a			;e4e4   ; Un paso menos
	ld (hl),a			;e4e5   ; Queda apuntado
	and a			;e4e6
	ret nz			;e4e7
	ld a,(0f07eh)		;e4e8   ; Ha matado a alguien?
	and a			;e4eb
	jr z,deja_seta		;e4ec   ; No ha matado a nadie
	ld a,(0f27fh)		;e4ee   ; La bomba estaba apoyada en un bicho o en el globo?
	and a			;e4f1
	ret z			;e4f2   ; No lo estaba
	call suma_200		;e4f3   ; 200 puntos mas
	ret			;e4f6
deja_seta:
	ld hl,(0f27ah)		;e4f7   ; No ha matado a nadie: donde estaba la bomba
	ld a,0ffh		;e4fa   ; queda una seta, que es solida
	push hl			;e4fc   ; El sitio de la seta
	call pon_2x2		;e4fd
	pop hl			;e500
	ld de,0005ch		;e501   ; Su dibujo
	call pinta_en		;e504
	ret			;e507
bomba:
	ld a,(0f27ch)		;e508   ; Si la hay
	and a			;e50b
	ret z			;e50c
	ld hl,0f0ddh		;e50d   ; Los sonidos
	set 4,(hl)		;e510   ; El tictac
	ld hl,0f29eh		;e512   ; Lanzada con el disparo?
	ld a,(hl)			;e515
	and a			;e516
	jr z,bomba_suelta		;e517
	inc hl			;e519   ; Los pasos que le quedan subiendo
	ld a,(hl)			;e51a
	dec a			;e51b   ; Uno menos
	ld (hl),a			;e51c
	and a			;e51d   ; Se acabo
	jr z,bomba_deja_de_subir		;e51e
	push hl			;e520
	ld hl,(0f27ah)		;e521   ; Donde esta
	ld de,0f080h		;e524   ; Mas arriba de la fila 4 no sube
	sbc hl,de		;e527
	pop hl			;e529
	jr nc,bomba_sube		;e52a
bomba_deja_de_subir:
	dec hl			;e52c
	xor a			;e52d
	ld (hl),a			;e52e   ; Desde ahora, como las demas
	jr bomba_suelta		;e52f
bomba_sube:
	ld hl,(0f27ah)		;e531   ; Donde esta
	ld de,00020h		;e534
	sbc hl,de		;e537   ; La fila de encima
	ld a,(hl)			;e539   ; Lo que hay en ella
	inc hl			;e53a
	ld b,(hl)			;e53b
	dec hl			;e53c
	sbc hl,de		;e53d   ; Y otra: sube dos, y en 0xE5AD cae una
	ld (0f27ah),hl		;e53f   ; Donde esta ahora
	or b			;e542   ; Las dos casillas nuevas
	and 0f0h		;e543   ; Ha tocado algo?
	jr nz,bomba_estalla		;e545   ; Si: estalla ya
	jr bomba_dibujo		;e547
bomba_suelta:
	ld hl,(0f27ah)		;e549   ; La bomba: donde esta
	call hay_explosion		;e54c   ; Otra explosion la hace estallar
	and a			;e54f
	jr nz,bomba_a_cero		;e550
	ld hl,0f0fah		;e552   ; Las cuatro casillas
	ld b,004h		;e555
bomba_mira_una:
	ld a,(hl)			;e557
	and 0f0h		;e558
	cp 090h		;e55a   ; La bola de fuego tambien
	jr z,bomba_a_cero		;e55c
	inc hl			;e55e
	djnz bomba_mira_una		;e55f
	jr bomba_dibujo		;e561
bomba_a_cero:
	xor a			;e563
	ld (0f27dh),a		;e564   ; Sin tiempo
bomba_dibujo:
	ld a,(0f27dh)		;e567   ; El tiempo es el dibujo: la esfera del reloj
	or 030h		;e56a
	ld (0f27ch),a		;e56c   ; La bomba: su dibujo
	ld a,(0f01bh)		;e56f   ; El reloj
	and 003h		;e572   ; Cada cuatro pasos
	jr nz,bomba_sitio		;e574
	ld hl,0f27dh		;e576   ; El tiempo
	ld a,(hl)			;e579
	and a			;e57a
	jr nz,bomba_un_punto_menos		;e57b   ; Le queda
bomba_estalla:
	ld a,004h		;e57d   ; Cuatro pasos de explosion
	ld (0f29ch),a		;e57f   ; La explosion: lo que le queda
	xor a			;e582
	ld (0f27ch),a		;e583   ; Ya no hay bomba
	ld (0f07eh),a		;e586   ; Aun no ha matado a nadie
	ld (0f29bh),a		;e589   ; Que la explosion se busque el sitio
	jr bomba_pinta		;e58c
bomba_un_punto_menos:
	dec a			;e58e
	ld (hl),a			;e58f
bomba_sitio:
	ld hl,(0f27eh)		;e590   ; En quien se apoya
	ld a,h			;e593
	and a			;e594   ; En nadie
	jr nz,bomba_sobre_alguien		;e595
	ld hl,(0f27ah)		;e597   ; Donde esta
	push hl			;e59a
	ld de,00040h		;e59b   ; Dos filas mas abajo
	or a			;e59e
	add hl,de			;e59f
	ld a,(hl)			;e5a0
	inc hl			;e5a1
	ld b,(hl)			;e5a2
	pop hl			;e5a3
	or b			;e5a4   ; Las dos de debajo
	and 0e0h		;e5a5   ; Hay suelo?
	jr nz,bomba_en_el_suelo		;e5a7
	ld de,00020h		;e5a9   ; No: baja una fila
	or a			;e5ac
	add hl,de			;e5ad
bomba_en_el_suelo:
	push hl			;e5ae
	call hay_solido		;e5af   ; Cabe?
	pop hl			;e5b2   ; El sitio
	and a			;e5b3
	jr z,bomba_va		;e5b4
	jr bomba_se_aparta		;e5b6
bomba_sobre_alguien:
	ld e,(hl)			;e5b8   ; Donde esta el otro
	inc hl			;e5b9
	ld d,(hl)			;e5ba   ; El otro
	ex de,hl			;e5bb
	ld de,00040h		;e5bc   ; Justo encima
	or a			;e5bf
	sbc hl,de		;e5c0   ; Dos filas
	push hl			;e5c2
	call hay_solido		;e5c3   ; Cabe?
	pop hl			;e5c6
	and a			;e5c7
	jr z,bomba_va		;e5c8
	push hl			;e5ca
	ld hl,0f0ddh		;e5cb   ; Los sonidos
	set 0,(hl)		;e5ce   ; El del rebote: ha chocado con algo mientras la llevan
	pop hl			;e5d0
bomba_se_aparta:
	inc hl			;e5d1   ; Una columna a la derecha
	push hl			;e5d2
	call hay_solido		;e5d3   ; Cabe?
	pop hl			;e5d6
	and a			;e5d7
	jr z,bomba_va		;e5d8
	dec hl			;e5da   ; Una a la izquierda
	dec hl			;e5db
	push hl			;e5dc
	call hay_solido		;e5dd   ; Cabe?
	pop hl			;e5e0
	and a			;e5e1
	jr nz,bomba_atrapada		;e5e2
bomba_va:
	ld (0f27ah),hl		;e5e4   ; Donde esta ahora
bomba_atrapada:
	ld hl,(0f27ah)		;e5e7   ; Donde esta
	push hl			;e5ea
	call copia_2x2		;e5eb   ; Lo que hay
	ld hl,0f0fah		;e5ee   ; La copia de las cuatro casillas
	ld b,004h		;e5f1   ; Las cuatro casillas
bomba_mira_hueco:
	ld a,(hl)			;e5f3
	and 0e0h		;e5f4   ; Alguna libre?
	jr z,bomba_se_pone		;e5f6
	inc hl			;e5f8
	djnz bomba_mira_hueco		;e5f9
	ld hl,0f27dh		;e5fb   ; Todas tapadas: sin tiempo
	ld a,(hl)			;e5fe
	and a			;e5ff
	jr z,bomba_se_pone		;e600
	ld a,000h		;e602   ; Se queda sin tiempo
	ld (hl),a			;e604
bomba_se_pone:
	pop hl			;e605
	ld a,(0f29bh)		;e606   ; Si acaba de estallar, no se pinta
	and a			;e609
	ret z			;e60a
bomba_pinta:
	ld a,(0f27ch)		;e60b   ; En el tablero
	call pon_2x2		;e60e
	ret			;e611
cara_de_dramin:		; No mira si Dramin sigue vivo: si lo matan en ese momento, vuelve
	ld a,(0f13dh)		;e612   ; Con el huevo entero
	cp 004h		;e615   ; La fase 4
	ret nz			;e617
	ld hl,(0f13ah)		;e618   ; y todavia por las filas 3 a 7
	ld de,0f0ffh		;e61b   ; Lo que falta para la bola de fuego
	or a			;e61e
	sbc hl,de		;e61f
	ret nc			;e621   ; No: mas abajo ya no
	ld a,054h		;e622   ; Dramin mira hacia abajo
	ld (0f17ch),a		;e624   ; Dramin: su dibujo
	ret			;e627

; ----------------------------------------------------------------------
; ===== EL HOMBRE =====
; ----------------------------------------------------------------------
apoya_hombre:
	ld a,(0f2bch)		;e628   ; Si esta
	and a			;e62b
	ret z			;e62c
	ld hl,(0f2bah)		;e62d   ; Donde esta
	push hl			;e630
	call hay_explosion		;e631   ; Le ha dado una explosion o el charco?
	pop hl			;e634
	and a			;e635
	jr z,hombre_vivo		;e636
	ld hl,0f01ah		;e638   ; Que ha pasado
	set 6,(hl)		;e63b   ; Muerto
	ret			;e63d
hombre_vivo:
	ld a,001h		;e63e   ; Se borra
	call pon_2x2		;e640
	ld hl,0f2bah		;e643   ; Su ficha, a la de trabajo
	ld de,0f19ah		;e646   ; La ficha de trabajo: donde esta
	ld bc,00006h		;e649
	ldir		;e64c
	call en_que_se_apoya		;e64e   ; Se apoya en alguien?
	ld hl,0f19ah		;e651   ; Y de vuelta
	ld de,0f2bah		;e654   ; El hombre: donde esta
	ld bc,00006h		;e657
	ldir		;e65a
	ret			;e65c
salto:		; Hacia donde toca moverse en este paso del salto, en A; E = 0 si esta saltando
	ld hl,0f2dah		;e65d   ; Lo que queda
	ld e,0ffh		;e660
	ld a,(hl)			;e662
	and a			;e663
	ret z			;e664   ; No salta
	dec a			;e665   ; Un paso menos
	ld (hl),a			;e666
	ld e,000h		;e667
	inc hl			;e669   ; Hacia donde
	ld d,(hl)			;e66a
	ld b,a			;e66b
	inc hl			;e66c   ; Largo o corto?
	ld a,(hl)			;e66d
	and a			;e66e
	ld a,b			;e66f
	jr nz,salto_fase		;e670
	rlca			;e672   ; El corto va al doble: cinco pasos en vez de diez
salto_fase:
	cp 006h		;e673   ; Al principio, recto hacia arriba
	jr c,salto_diagonal		;e675
	ld a,001h		;e677
	ret			;e679
salto_diagonal:
	cp 004h		;e67a   ; Luego, en la direccion del salto
	jr c,salto_arriba		;e67c
	ld a,d			;e67e
	ret			;e67f
salto_arriba:
	cp 002h		;e680   ; Arriba del todo
	jr c,salto_cae		;e682
	ld a,d			;e684
	cp 001h		;e685   ; Si el salto es recto, parado
	jr nz,salto_lado		;e687
	ld a,000h		;e689
	ret			;e68b
salto_lado:
	cp 002h		;e68c   ; A la derecha
	jr nz,salto_izquierda		;e68e
	ld a,003h		;e690
	ret			;e692
salto_izquierda:
	ld a,007h		;e693   ; A la izquierda
	ret			;e695
salto_cae:
	ld a,d			;e696
	cp 001h		;e697   ; Y al final, hacia abajo
	jr nz,salto_cae_lado		;e699
	ld a,005h		;e69b
	ret			;e69d
salto_cae_lado:
	cp 002h		;e69e   ; Abajo a la derecha
	jr nz,salto_cae_izquierda		;e6a0
	ld a,004h		;e6a2   ; 4 es abajo a la derecha
	ret			;e6a4
salto_cae_izquierda:
	ld a,006h		;e6a5   ; Abajo a la izquierda
	ret			;e6a7
cae_o_descansa:		; Si no hay suelo, abajo; si acaba de dar un paso, se para uno. E = 0 en los dos casos
	ld e,0ffh		;e6a8
	ld hl,(0f2bah)		;e6aa   ; Donde esta
	ld bc,00040h		;e6ad   ; Dos filas mas abajo
	add hl,bc			;e6b0
	ld a,(hl)			;e6b1   ; Las dos casillas de los pies
	inc hl			;e6b2
	ld b,(hl)			;e6b3
	or b			;e6b4
	and 0f0h		;e6b5   ; Que hay
	cp 020h		;e6b7   ; Algo solido?
	jr nc,con_los_pies_en_el_suelo		;e6b9
	ld a,005h		;e6bb   ; Abajo
	ld e,000h		;e6bd   ; E = 0: ya se ha movido
	ret			;e6bf
con_los_pies_en_el_suelo:
	ld a,(0f2bch)		;e6c0   ; Que dibujo tiene
	and 00fh		;e6c3
	cp 003h		;e6c5   ; Andando a la izquierda
	jr z,acaba_el_paso		;e6c7
	cp 005h		;e6c9   ; o a la derecha
	ret nz			;e6cb
acaba_el_paso:
	dec a			;e6cc   ; Junta los pies
	or 020h		;e6cd
	ld (0f2bch),a		;e6cf   ; El hombre: su dibujo
	ld hl,0f0ddh		;e6d2   ; Los sonidos
	set 2,(hl)		;e6d5   ; El del segundo pie
	ld a,000h		;e6d7   ; Quieto
	ld e,000h		;e6d9   ; E = 0: ya se ha movido
	ret			;e6db
mueve_hombre:		; Un paso en la direccion A, si no hay techo ni seta
	ld hl,(0f2bah)		;e6dc   ; Donde esta
	call mueve		;e6df   ; Alli
	ld (0f09eh),hl		;e6e2   ; El sitio, por si vale
	call copia_2x2		;e6e5
	ld hl,0f0fah		;e6e8   ; Las cuatro casillas
	ld b,004h		;e6eb
hombre_mira_una:
	ld a,(hl)			;e6ed
	and 0f0h		;e6ee   ; Ladrillo, cascote, seta o pared
	cp 0f0h		;e6f0   ; De F0 en adelante
	jr z,hombre_topa		;e6f2
	inc hl			;e6f4
	djnz hombre_mira_una		;e6f5
	ld hl,(0f09eh)		;e6f7   ; Vale: aunque haya un bicho, y entonces muere al final de su turno
	ld (0f2bah),hl		;e6fa   ; Donde esta ahora
	ret			;e6fd
hombre_topa:
	ld a,021h		;e6fe   ; El dibujo de topar
	ld (0f2bch),a		;e700   ; Con los brazos en alto
	ld hl,0f2dah		;e703   ; Se acabo el salto
	ld (hl),000h		;e706
	ret			;e708

; ----------------------------------------------------------------------
; ===== ABAJO: LA BOMBA DEBAJO, O EL GLOBO =====
; ----------------------------------------------------------------------
abajo:
	ld hl,(0f2bah)		;e709   ; Donde esta
	ld de,00040h		;e70c   ; Las dos casillas de los pies
	add hl,de			;e70f
	ld d,(hl)			;e710
	inc hl			;e711
	ld e,(hl)			;e712
	ld a,d			;e713   ; Las dos tienen que ser solidas
	and e			;e714   ; Solido en las dos
	and 0e0h		;e715
	ret z			;e717   ; En una de las dos no
	ld hl,(0f2bah)		;e718   ; Sobre una flor? En columna impar, que es donde crecen
	bit 0,l		;e71b
	jr z,pone_bomba		;e71d
	ld bc,0f280h		;e71f   ; y por encima de la fila 20: la flor ocupa la 21 y la 22
	or a			;e722
	sbc hl,bc		;e723
	jr nc,pone_bomba		;e725
	ld a,d			;e727   ; Las dos, flor abierta
	cp 0a1h		;e728   ; A1 es la flor abierta
	jr nz,pone_bomba		;e72a
	ld a,e			;e72c   ; La otra mitad
	cp 0a1h		;e72d
	jr z,al_globo		;e72f   ; El globo
pone_bomba:		; Tambien se llega con el disparo
	ld a,(0f27ch)		;e731   ; Si ya hay una bomba
	ld b,a			;e734
	ld a,(0f29ch)		;e735   ; o una explosion
	or b			;e738   ; Las dos a la vez
	ret nz			;e739   ; no puede
	ld hl,(0f2bah)		;e73a   ; Donde esta
	ld de,00040h		;e73d   ; Dos filas mas arriba
	or a			;e740
	sbc hl,de		;e741
	call hay_solido		;e743   ; Cabe?
	and a			;e746   ; Hay sitio?
	ret nz			;e747
	ld a,(0f0dbh)		;e748   ; El disparo
	and a			;e74b
	jr nz,lanza_bomba		;e74c
	ld hl,(0f2bah)		;e74e   ; Sin disparo: la bomba, donde estaba el hombre
	ld d,h			;e751
	ld e,l			;e752
	ld hl,0f27ah		;e753   ; La bomba: donde esta
	ld (hl),e			;e756
	inc hl			;e757
	ld (hl),d			;e758   ; Alli
	inc hl			;e759
	ld a,038h		;e75a   ; Ocho puntos de tiempo: de 33 a 36 pasos
	ld (hl),a			;e75c
	inc hl			;e75d
	ld a,008h		;e75e
	ld (hl),a			;e760
	ld hl,(0f2bah)		;e761   ; y el hombre, encima de ella
	ld de,00040h		;e764   ; Dos filas
	or a			;e767
	sbc hl,de		;e768   ; Cabe: ya se miro
	ld (0f2bah),hl		;e76a   ; El hombre: donde esta
	xor a			;e76d   ; No esta lanzada. No gasta de las del marcador
	ld (0f29eh),a		;e76e   ; La bomba: si va subiendo
	ret			;e771
lanza_bomba:
	ld a,(0f2bfh)		;e772   ; Subido en alguien no se puede: con el disparo se lleva el globo
	and a			;e775
	ret nz			;e776
	ld hl,(0f2bah)		;e777   ; Los pies
	ld de,00040h		;e77a
	add hl,de			;e77d
	ld b,(hl)			;e77e
	inc hl			;e77f   ; Las dos casillas solidas
	ld a,(hl)			;e780
	and b			;e781
	and 0e0h		;e782   ; Solido en las dos
	ret z			;e784
	jr lanza_bomba_ya		;e785
al_globo:
	jr saca_globo		;e787
lanza_bomba_ya:
	ld hl,0f2dfh		;e789   ; Las bombas que quedan
	ld a,(hl)			;e78c
	and a			;e78d   ; Ninguna
	ret z			;e78e
	dec a			;e78f   ; Una menos
	ld (hl),a			;e790   ; Queda descontada
	ld hl,(0f2bah)		;e791   ; Donde esta
	ld de,00040h		;e794   ; Sobre su cabeza
	or a			;e797
	sbc hl,de		;e798
	ld (0f27ah),hl		;e79a   ; Alli sale
	ld hl,0f27ch		;e79d   ; La bomba: su dibujo
	ld a,038h		;e7a0   ; Entera
	ld (hl),a			;e7a2   ; Con el dibujo entero
	inc hl			;e7a3
	push hl			;e7a4
	call azar		;e7a5   ; El tiempo, al azar
	pop hl			;e7a8
	and 003h		;e7a9   ; De 3 a 6 puntos: de 13 a 28 pasos
	inc a			;e7ab
	ld b,002h		;e7ac
	add a,b			;e7ae   ; De 1 a 4, mas 2
	ld (hl),a			;e7af
	ld hl,0f29eh		;e7b0   ; La bomba: si va subiendo
	ld a,001h		;e7b3   ; Va subiendo
	ld (hl),a			;e7b5
	inc hl			;e7b6
	ld a,00ah		;e7b7   ; Diez pasos como mucho
	ld (hl),a			;e7b9
	ld hl,0f2bch		;e7ba   ; El hombre: su dibujo
	set 0,(hl)		;e7bd   ; El hombre levanta los brazos
	ret			;e7bf
saca_globo:
	ld a,(0f21ch)		;e7c0   ; Si ya habia un globo
	and a			;e7c3
	call nz,globo_a_seta		;e7c4   ; se convierte en seta
	ld hl,0f21ch		;e7c7   ; El globo: su dibujo
	ld (hl),0b0h		;e7ca   ; Un globo
	inc hl			;e7cc
	ld (hl),005h		;e7cd   ; hacia abajo
	ld hl,(0f2bah)		;e7cf   ; Donde esta el hombre
	ld de,00040h		;e7d2   ; A sus pies
	add hl,de			;e7d5
	ld (0f21ah),hl		;e7d6   ; Alli sale
	ret			;e7d9

; ----------------------------------------------------------------------
; ===== ANDAR Y SALTAR =====
; ----------------------------------------------------------------------
anda:		; A, 3 a la derecha y 7 a la izquierda. Si miraba al otro lado, primero se pone de frente
	ld hl,0f2bch		;e7da   ; Que dibujo tiene
	cp 003h		;e7dd   ; A la derecha?
	ld a,(hl)			;e7df
	jr nz,anda_izquierda		;e7e0
	cp 022h		;e7e2   ; Miraba a la izquierda: se vuelve
	jr z,se_vuelve		;e7e4
	ld d,003h		;e7e6   ; Una casilla
	ld a,025h		;e7e8   ; con el pie adelantado
	jr anda_dibujo		;e7ea
anda_izquierda:
	cp 024h		;e7ec   ; Miraba a la derecha: se vuelve
	jr z,se_vuelve		;e7ee
	ld d,007h		;e7f0   ; Una casilla
	ld a,023h		;e7f2   ; con el pie adelantado
	jr anda_dibujo		;e7f4
se_vuelve:
	ld d,000h		;e7f6   ; Sin moverse
	ld a,020h		;e7f8   ; De frente
anda_dibujo:
	ld (hl),a			;e7fa
	ld a,d			;e7fb
	ld hl,(0f2bah)		;e7fc   ; Donde esta
	call mueve		;e7ff   ; Alli
	push hl			;e802
	call hay_solido		;e803   ; Cabe?
	pop hl			;e806
	and a			;e807
	jr nz,anda_suena		;e808
	ld (0f2bah),hl		;e80a   ; Donde esta ahora
anda_suena:
	ld hl,0f0ddh		;e80d   ; Los sonidos
	set 3,(hl)		;e810   ; El del primer pie
	ret			;e812
empieza_salto:
	ld e,a			;e813   ; La direccion
	ld hl,(0f2bah)		;e814   ; Donde esta
	ld bc,00020h		;e817   ; Una fila mas arriba
	or a			;e81a   ; Una fila
	sbc hl,bc		;e81b
	push de			;e81d   ; Se guarda hacia donde
	call hay_solido		;e81e   ; Cabe?
	pop de			;e821
	and a			;e822
	ret nz			;e823
	ld a,(0f2bch)		;e824   ; Que dibujo tiene
	cp 020h		;e827   ; De frente salta a cualquier lado
	jr z,salta		;e829
	cp 022h		;e82b   ; Mirando a la izquierda
	jr nz,mira_a_la_derecha		;e82d
	ld a,e			;e82f
	cp 002h		;e830   ; no salta a la derecha
	ret z			;e832
	jr salta		;e833
mira_a_la_derecha:
	ld a,e			;e835
	cp 008h		;e836   ; ni al reves
	ret z			;e838
salta:
	ld a,e			;e839
	ld (0f2dbh),a		;e83a   ; Hacia donde
	ld a,(0f2bdh)		;e83d   ; Lo que se pulsaba en el paso anterior
	and a			;e840
	jr nz,salto_largo		;e841
	xor a			;e843
	ld e,005h		;e844   ; Parado: cinco pasos
	jr salto_apunta		;e846
salto_largo:
	ld a,001h		;e848   ; Con la palanca ya empujada: diez, el doble de alto y de largo
	ld e,00ah		;e84a
salto_apunta:
	ld hl,0f2dch		;e84c   ; El salto: largo o corto
	ld (hl),a			;e84f   ; Largo o corto
	dec hl			;e850
	dec hl			;e851
	ld (hl),e			;e852   ; Los pasos
	ld hl,0f0ddh		;e853   ; Los sonidos
	set 1,(hl)		;e856   ; El del salto
	ret			;e858
aparta_hombre:		; Si un bicho se le ha metido encima de lado, lo empuja: solo mata si no hay sitio o si viene de arriba
	ld hl,(0f2bah)		;e859   ; Donde esta
	call copia_2x2		;e85c   ; A la copia
	ld hl,0f0fah		;e85f   ; La copia de las cuatro casillas
	ld a,(hl)			;e862   ; Arriba a la izquierda
	and 0e0h		;e863   ; De 20 en adelante no se puede pasar
	jr z,arriba_izquierda_libre		;e865
	inc hl			;e867
	ld a,(hl)			;e868   ; Arriba a la derecha
	and 0e0h		;e869   ; Lo mismo
	jr z,aparta_derecha		;e86b
	ld a,005h		;e86d   ; Las dos de arriba tapadas: abajo
	jr aparta		;e86f
aparta_derecha:
	ld a,003h		;e871   ; Solo la izquierda: a la derecha
	jr aparta		;e873
arriba_izquierda_libre:
	inc hl			;e875
	ld a,(hl)			;e876   ; Arriba a la derecha
	and 0e0h		;e877   ; Lo mismo
	jr z,arriba_libre		;e879
	ld a,007h		;e87b   ; Solo la derecha: a la izquierda
	jr aparta		;e87d
arriba_libre:
	inc hl			;e87f
	ld a,(hl)			;e880   ; Abajo a la derecha
	and 0e0h		;e881   ; Lo mismo
	jr z,mira_abajo_izquierda		;e883
	inc hl			;e885
	ld a,(hl)			;e886   ; Abajo a la izquierda
	and 0e0h		;e887   ; Lo mismo
	jr z,aparta_derecha_2		;e889
	ld a,001h		;e88b   ; Las dos de abajo: arriba
	jr aparta		;e88d
aparta_derecha_2:
	ld a,003h		;e88f   ; A la derecha
	jr aparta		;e891
mira_abajo_izquierda:
	inc hl			;e893
	ld a,(hl)			;e894   ; Abajo a la izquierda
	and 0e0h		;e895   ; Lo mismo
	jr z,nada_encima		;e897
	ld a,007h		;e899   ; A la izquierda
	jr aparta		;e89b
nada_encima:
	ld a,000h		;e89d   ; No hay que moverlo
aparta:
	ld e,a			;e89f   ; La direccion
	and a			;e8a0
	jr z,aparta_mueve		;e8a1
	ld a,021h		;e8a3   ; El dibujo de topar
	ld (0f2bch),a		;e8a5   ; El hombre: su dibujo
	xor a			;e8a8
	ld (0f2dah),a		;e8a9   ; Se acabo el salto
aparta_mueve:
	ld a,e			;e8ac
	ld hl,(0f2bah)		;e8ad   ; Donde esta
	call mueve		;e8b0   ; Alli
	push hl			;e8b3
	call hay_solido		;e8b4   ; Cabe?
	pop hl			;e8b7   ; El sitio
	and a			;e8b8
	ret nz			;e8b9
	ld (0f2bah),hl		;e8ba   ; Donde esta ahora
	ret			;e8bd
escurre:		; HL, una casilla a un lado si solo se apoya en una esquina y tiene hueco. Vale para el hombre y para el huevo
	push hl			;e8be
	ld de,00040h		;e8bf
	add hl,de			;e8c2   ; Las cuatro casillas de debajo: la de cada pie y una mas a cada lado
	dec hl			;e8c3
	ld b,(hl)			;e8c4   ; La de antes
	inc hl			;e8c5
	ld c,(hl)			;e8c6   ; El pie izquierdo
	inc hl			;e8c7
	ld d,(hl)			;e8c8   ; El pie derecho
	inc hl			;e8c9
	ld e,(hl)			;e8ca   ; La de despues
	pop hl			;e8cb
	ld a,c			;e8cc   ; El pie izquierdo
	and 0e0h		;e8cd   ; Solido?
	jr z,pie_izquierdo_en_el_aire		;e8cf
	ld a,d			;e8d1   ; en el aire no; el derecho
	and 0e0h		;e8d2   ; Solido?
	ret nz			;e8d4
	ld a,e			;e8d5   ; y la de mas alla
	and 0e0h		;e8d6   ; Solido?
	ret nz			;e8d8
	inc hl			;e8d9   ; Solo se apoya el izquierdo: a la derecha
	ret			;e8da
pie_izquierdo_en_el_aire:
	ld a,d			;e8db   ; El derecho
	and 0e0h		;e8dc   ; Solido?
	ret z			;e8de
	ld a,b			;e8df   ; Y la de antes del izquierdo
	and 0e0h		;e8e0   ; Solido?
	ret nz			;e8e2
	dec hl			;e8e3   ; Solo se apoya el derecho: a la izquierda
	ret			;e8e4
hombre:		; El turno del hombre
	ld a,(0f2bch)		;e8e5   ; Si esta
	and a			;e8e8
	ret z			;e8e9
	ld hl,(0f2beh)		;e8ea   ; En quien se apoya
	ld a,h			;e8ed
	and a			;e8ee   ; En nadie
	jr z,hombre_mira		;e8ef
	ld e,(hl)			;e8f1   ; Donde esta ese
	inc hl			;e8f2
	ld d,(hl)			;e8f3
	ex de,hl			;e8f4
	ld de,00040h		;e8f5   ; Encima de el
	or a			;e8f8
	sbc hl,de		;e8f9
	push hl			;e8fb
	call hay_solido		;e8fc   ; Cabe?
	pop hl			;e8ff
	and a			;e900
	jr nz,hombre_mira		;e901
	ld (0f2bah),hl		;e903   ; Va con el
hombre_mira:
	call aparta_hombre		;e906   ; Por si algo se le ha metido encima
	ld hl,(0f2bah)		;e909   ; Donde esta
	call hay_explosion		;e90c   ; Una explosion o el charco?
	and a			;e90f
	jr nz,hombre_muere		;e910
	ld hl,0f0fah		;e912   ; Las cuatro casillas
	ld b,004h		;e915
hombre_mira_bicho:
	ld a,(hl)			;e917
	and 0f0h		;e918   ; Que clase de cosa es
	jr z,hombre_mira_otra		;e91a   ; Nada
	cp 050h		;e91c   ; Dramin
	jr z,hombre_muere		;e91e   ; 5x
	cp 070h		;e920   ; Un Bokepin
	jr z,hombre_muere		;e922   ; 7x
	cp 080h		;e924   ; Gyolon
	jr z,hombre_muere		;e926   ; 8x
	cp 090h		;e928   ; La bola de fuego
	jr z,hombre_muere		;e92a   ; 9x
	cp 090h		;e92c   ; Otra vez la bola de fuego, que ya se ha mirado. Flatter (40) no se mira: si aplasta al hombre, muere en 0xE935 por estorbo
	jr z,hombre_muere		;e92e
hombre_mira_otra:
	inc hl			;e930
	djnz hombre_mira_bicho		;e931
	jr hombre_hace		;e933
hombre_muere:
	ld hl,0f01ah		;e935   ; Que ha pasado
	set 6,(hl)		;e938   ; Muerto
	ret			;e93a
hombre_hace:
	call salto		;e93b   ; Si esta saltando, por donde va
	ld d,a			;e93e
	ld a,e			;e93f
	and a			;e940
	ld a,d			;e941
	jr z,hombre_por_el_aire		;e942   ; Si
	call cae_o_descansa		;e944   ; Si cae o acaba un paso
	ld d,a			;e947
	ld a,e			;e948
	and a			;e949
	ld a,d			;e94a
	jr nz,hombre_obedece		;e94b
hombre_por_el_aire:
	call mueve_hombre		;e94d
	jr hombre_se_pone		;e950
hombre_obedece:
	ld hl,0f2bch		;e952   ; Que dibujo tiene
	ld a,(hl)			;e955
	cp 021h		;e956   ; El de topar
	jr nz,mira_disparo		;e958
	dec a			;e95a   ; De frente
	ld (hl),a			;e95b
mira_disparo:
	ld a,(0f0dbh)		;e95c   ; El disparo
	and a			;e95f
	jr z,mira_direccion		;e960
	call pone_bomba		;e962   ; Una bomba hacia arriba
	jr hombre_escurre		;e965
mira_direccion:
	ld a,(0f0dch)		;e967   ; La direccion
	cp 005h		;e96a   ; Abajo
	jr nz,mira_derecha		;e96c
	call abajo		;e96e
	jr hombre_escurre		;e971
mira_derecha:
	cp 003h		;e973   ; A la derecha
	jr z,a_andar		;e975
	cp 007h		;e977   ; o a la izquierda
	jr nz,mira_salto		;e979
a_andar:
	call anda		;e97b
	jr hombre_escurre		;e97e
mira_salto:
	cp 001h		;e980   ; Arriba
	jr z,a_saltar		;e982
	cp 002h		;e984   ; o en diagonal hacia arriba
	jr z,a_saltar		;e986
	cp 008h		;e988   ; 8 es arriba a la izquierda
	jr nz,hombre_escurre		;e98a
a_saltar:
	call empieza_salto		;e98c
hombre_escurre:
	ld hl,(0f2bah)		;e98f   ; Donde esta
	call escurre		;e992   ; Se escurre de las esquinas
	ld (0f2bah),hl		;e995   ; Donde esta ahora
hombre_se_pone:
	ld hl,(0f2bah)		;e998   ; Donde esta
	call aparta_hombre		;e99b   ; Por si algo se le ha metido encima
	ld hl,(0f2bah)		;e99e   ; El hombre: donde esta
	push hl			;e9a1
	call hay_solido		;e9a2   ; Algo solido donde esta? Es un bicho, o esta aplastado
	pop hl			;e9a5
	and a			;e9a6
	jr nz,hombre_muere		;e9a7
	ld a,(0f2bch)		;e9a9   ; Su dibujo
	push hl			;e9ac
	call pon_2x2		;e9ad   ; En el tablero
	pop hl			;e9b0
	ld de,0f040h		;e9b1   ; Por encima de la fila 2?
	or a			;e9b4
	sbc hl,de		;e9b5
	jr nc,hombre_fin		;e9b7   ; No
	ld hl,0f01ah		;e9b9   ; Que ha pasado
	set 7,(hl)		;e9bc   ; Ha salido por el techo
hombre_fin:
	ret			;e9be

; ----------------------------------------------------------------------
; ===== EL TECHO DA VUELTAS =====
; ----------------------------------------------------------------------
techo_gira:		; Los huecos se corren una columna a la izquierda: cada 64 pasos hasta el nivel 8, cada 256 del 9 al 24, y nunca desde el 25
	ld hl,0f01ah		;e9bf   ; Que ha pasado
	ld a,(hl)			;e9c2
	and a			;e9c3
	ret nz			;e9c4   ; Solo si se sigue jugando
	inc hl			;e9c5
	ld a,(hl)			;e9c6   ; El reloj
	ld b,a			;e9c7
	and 03fh		;e9c8   ; Uno de cada 64 pasos
	ret nz			;e9ca
	ld a,(0f03eh)		;e9cb   ; El nivel
	cp 019h		;e9ce   ; Desde el 25, quieto
	ret nc			;e9d0
	cp 009h		;e9d1   ; Hasta el 8, siempre
	jr c,techo_repinta		;e9d3
	ld a,b			;e9d5   ; Del 9 al 24, solo si el byte bajo del reloj es 0
	and a			;e9d6
	ret nz			;e9d7
techo_repinta:
	ld hl,0f021h		;e9d8   ; La fila 1
	ld b,018h		;e9db   ; 24 columnas
techo_hueco:
	ld a,(hl)			;e9dd   ; Un hueco?
	and a			;e9de
	jr nz,techo_siguiente		;e9df
	inc a			;e9e1   ; Un 1, para que se borre de la pantalla
	ld (hl),a			;e9e2   ; Vale 1
techo_siguiente:
	inc hl			;e9e3
	djnz techo_hueco		;e9e4   ; Las 24
	ld a,(0f021h)		;e9e6   ; El primero
	ld hl,0f022h		;e9e9   ; Todos, uno a la izquierda
	ld de,0f021h		;e9ec
	ld bc,00017h		;e9ef   ; 23
	ldir		;e9f2
	ld (0f038h),a		;e9f4   ; Y el primero pasa al final
	ret			;e9f7

; ----------------------------------------------------------------------
; ===== SALE UNA BOLA DE FUEGO =====
; ----------------------------------------------------------------------
sale_bola:
	ld a,(0f03eh)		;e9f8   ; El nivel
	and 003h		;e9fb   ; Solo en el 2, el 6, el 10...
	cp 002h		;e9fd   ; El resto de dividir entre 4
	ret nz			;e9ff
	ld hl,(0f01bh)		;ea00   ; El reloj
	ld a,h			;ea03
	and 001h		;ea04   ; Uno de cada cuatro cuartos de vuelta del reloj:
	ret z			;ea06
	ld a,l			;ea07   ; con el bit 8 y el bit 7 puestos
	and 080h		;ea08
	ret z			;ea0a
	ld a,(0f11ch)		;ea0b   ; Ya hay una
	and a			;ea0e
	ret nz			;ea0f
	ld hl,0f0ffh		;ea10   ; Lo que falta
	ld a,(hl)			;ea13
	and a			;ea14
	jr z,bola_lado		;ea15   ; Ya
	dec a			;ea17   ; Un paso menos
	ld (hl),a			;ea18
	ret			;ea19
bola_lado:
	call azar		;ea1a   ; De que lado
	and 001h		;ea1d
	jr nz,bola_derecha		;ea1f
	ld hl,0f161h		;ea21   ; Fila 11, columna 1
	jr bola_cabe		;ea24
bola_derecha:
	ld hl,0f177h		;ea26   ; Fila 11, columna 23
bola_cabe:
	push hl			;ea29
	call hay_solido		;ea2a   ; Cabe?
	pop hl			;ea2d
	and a			;ea2e
	ret nz			;ea2f   ; No: otra vez sera
	ld (0f11ah),hl		;ea30   ; Alli sale
	ld hl,0f11ch		;ea33   ; La bola de fuego: su dibujo
	ld (hl),090h		;ea36   ; Con su dibujo
	inc hl			;ea38
	ld a,003h		;ea39   ; Tres pasos, tres descansos y hacia la derecha
	ld (hl),a			;ea3b
	inc hl			;ea3c
	ld (hl),a			;ea3d
	inc hl			;ea3e
	ld (hl),a			;ea3f
	ld a,010h		;ea40   ; La siguiente, a la cuenta de 16
	ld (0f0ffh),a		;ea42   ; Lo que falta para la bola de fuego
	ret			;ea45
adelanta_bokepin:		; Si han muerto los dos, el primero no tarda mas de 16 pasos
	ld a,(0f1dch)		;ea46   ; El primero
	ld b,a			;ea49
	ld a,(0f1fch)		;ea4a   ; El segundo
	or b			;ea4d
	ret nz			;ea4e   ; Queda alguno
	ld a,(0f1deh)		;ea4f   ; Lo que le falta al primero
	cp 012h		;ea52   ; Ya es poco
	ret c			;ea54
	ld a,010h		;ea55   ; 16 pasos
	ld (0f1deh),a		;ea57   ; El primer Bokepin: lo que falta
	ret			;ea5a

; ----------------------------------------------------------------------
; ===== EL GLOBO =====
; ----------------------------------------------------------------------
lleva_globo:		; Con el disparo y una direccion, el globo en el que va el hombre va hacia alli. Desde el nivel 17 no obedece
	ld a,(0f03eh)		;ea5b   ; El nivel
	cp 011h		;ea5e   ; Desde el 17
	ret nc			;ea60
	ld bc,(0f0dbh)		;ea61   ; El disparo y la direccion, de una vez
	ld hl,(0f2beh)		;ea65   ; En quien se apoya el hombre
	ld a,h			;ea68
	and a			;ea69
	ret z			;ea6a   ; En nadie
	ld a,c			;ea6b   ; Sin disparo
	and a			;ea6c
	ret z			;ea6d
	ld a,b			;ea6e   ; Sin direccion
	and a			;ea6f
	ret z			;ea70
	inc hl			;ea71   ; El dibujo de su ficha
	inc hl			;ea72
	ld a,(hl)			;ea73   ; Lo que se ve de el
	and 0f0h		;ea74
	cp 0b0h		;ea76   ; El globo?
	ret nz			;ea78
	inc hl			;ea79
	ld (hl),b			;ea7a   ; Hacia donde va
	ret			;ea7b
vuela_globo:		; Con su ficha en F19A
	ld a,(0f19ch)		;ea7c   ; Si lo hay
	and a			;ea7f
	ret z			;ea80
	ld hl,(0f19ah)		;ea81   ; Donde esta
	call hay_explosion		;ea84   ; Le ha dado una explosion?
	and a			;ea87
	jr nz,globo_revienta		;ea88
	ld hl,0f0fah		;ea8a   ; Las cuatro casillas
	ld b,004h		;ea8d
globo_mira_una:
	ld a,(hl)			;ea8f
	and 0f0h		;ea90
	inc hl			;ea92   ; La siguiente
	cp 090h		;ea93   ; La bola de fuego tambien lo revienta
	jr z,globo_revienta		;ea95
	djnz globo_mira_una		;ea97
	jr globo_se_mueve		;ea99
globo_revienta:
	xor a			;ea9b
	ld (0f19ch),a		;ea9c   ; Fuera
	ld hl,(0f19ah)		;ea9f   ; La ficha de trabajo: donde esta
	call revienta		;eaa2   ; La estrella
	ret			;eaa5
globo_se_mueve:
	ld a,(0f01bh)		;eaa6   ; El reloj
	and 001h		;eaa9   ; Uno de cada dos pasos
	ret nz			;eaab
	ld hl,(0f19ah)		;eaac   ; De donde estaba
	ld a,001h		;eaaf   ; Se borra
	push hl			;eab1
	call pon_2x2		;eab2
	pop hl			;eab5
	ld a,(0f19dh)		;eab6   ; Hacia donde va
	push af			;eab9   ; Se guarda la de antes
	call mueve		;eaba   ; Un paso
	pop af			;eabd
	ld e,a			;eabe
	push hl			;eabf
	call rebota		;eac0   ; Con que choca
	pop hl			;eac3
	ld (0f19dh),a		;eac4   ; La ficha de trabajo: hacia donde va
	ld a,(0f07fh)		;eac7   ; Ha chocado?
	and a			;eaca
	jr nz,globo_se_pone		;eacb
	ld (0f19ah),hl		;eacd   ; Donde esta ahora
globo_se_pone:
	ld hl,(0f19ah)		;ead0   ; Se vuelve a poner
	ld a,(0f19ch)		;ead3   ; La ficha de trabajo: el dibujo
	call pon_2x2		;ead6   ; En el tablero
	ret			;ead9
globo:
	ld hl,0f21ah		;eada   ; Su ficha, a la de trabajo
	call coge_ficha		;eadd
	call vuela_globo		;eae0
	ld de,0f21ah		;eae3   ; Y de vuelta
	call deja_ficha		;eae6
	ret			;eae9

; ----------------------------------------------------------------------
; ===== LA PAUSA =====
; ----------------------------------------------------------------------
pausa:		; Tantas veces 255 vueltas de nada como diga F0DE: 25, 35 o 50
	ld hl,0f0deh		;eaea   ; La velocidad
	ld b,(hl)			;eaed
pausa_larga:
	push bc			;eaee
	ld b,0ffh		;eaef   ; 255 vueltas
pausa_corta:
	and a			;eaf1
	djnz pausa_corta		;eaf2   ; Sin hacer nada
	pop bc			;eaf4
	djnz pausa_larga		;eaf5
	ret			;eaf7

; ----------------------------------------------------------------------
; DATOS hueco_4: Ceros
;   0xeaf8..0xeb00  (8 bytes)
DATA_hueco_4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eaf8  ........

; ======================================================================
; CODIGO 0xeb00..0xeb3f  (63 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PINTAR =====
; ----------------------------------------------------------------------
pinta_2x2:		; USR6. El dibujo F0BB y los tres siguientes, en la VRAM de F09C
	ld hl,(0f09ch)		;eb00   ; Donde
	ld de,(0f0bbh)		;eb03   ; Que dibujo
	ld bc,0001fh		;eb07   ; Una fila menos una
	ld a,e			;eb0a
	call 0004dh		;eb0b   ; BIOS WRTVRM - Writes data in VRAM | Arriba a la izquierda
	inc hl			;eb0e   ; Al lado
	inc e			;eb0f
	ld a,e			;eb10
	call 0004dh		;eb11   ; BIOS WRTVRM - Writes data in VRAM | Arriba a la derecha
	add hl,bc			;eb14   ; A la fila de abajo
	inc e			;eb15   ; El dibujo siguiente
	ld a,e			;eb16
	call 0004dh		;eb17   ; BIOS WRTVRM - Writes data in VRAM | Abajo a la izquierda
	inc hl			;eb1a
	inc e			;eb1b
	ld a,e			;eb1c
	call 0004dh		;eb1d   ; BIOS WRTVRM - Writes data in VRAM | Abajo a la derecha
	ret			;eb20
pinta_dos:		; Dos seguidas
	ld hl,(0f09ch)		;eb21   ; Donde
	ld de,(0f0bbh)		;eb24   ; Que dibujo
	ld a,e			;eb28
	call 0004dh		;eb29   ; BIOS WRTVRM - Writes data in VRAM | La primera
	inc hl			;eb2c   ; Al lado
	inc e			;eb2d
	ld a,e			;eb2e
	call 0004dh		;eb2f   ; BIOS WRTVRM - Writes data in VRAM | Y la de al lado
	ret			;eb32
pinta_una:		; Una sola
	ld hl,(0f09ch)		;eb33   ; Donde
	ld de,(0f0bbh)		;eb36   ; Que dibujo
	ld a,e			;eb3a
	call 0004dh		;eb3b   ; BIOS WRTVRM - Writes data in VRAM
	ret			;eb3e

; ----------------------------------------------------------------------
; DATOS hueco_5: Un FF que sobra
;   0xeb3f..0xeb40  (1 bytes)
DATA_hueco_5:
	defb 0ffh	; eb3f

; ======================================================================
; CODIGO 0xeb40..0xee7f  (831 bytes)
; ======================================================================


a_la_pantalla:		; El sitio de la VRAM de la casilla F09A, a F09C
	ld hl,(0f09ah)		;eb40   ; La casilla
	ld a,h			;eb43
	and a			;eb44
	sub 0d8h		;eb45   ; De F0 a 18: la tabla de nombres
	ld h,a			;eb47
	ld (0f09ch),hl		;eb48   ; Su sitio
	ret			;eb4b
borra_pantalla:		; USR5
	ld hl,01801h		;eb4c   ; La fila 0, columna 1
	ld c,060h		;eb4f   ; El blanco
	ld b,017h		;eb51   ; 23 filas
	ld de,00008h		;eb53   ; Las columnas que no son tablero
borra_fila:
	push bc			;eb56
	ld b,018h		;eb57   ; 24 columnas
borra_columna:
	ld a,c			;eb59
	call 0004dh		;eb5a   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;eb5d
	djnz borra_columna		;eb5e   ; Las 24
	add hl,de			;eb60   ; A la fila siguiente
	pop bc			;eb61
	djnz borra_fila		;eb62   ; Las 23
	ret			;eb64
borra_vaciadas:		; Las casillas que valen 2 pasan a 1 y las que valen 1, a 0 y a blanco en la pantalla
	ld hl,00060h		;eb65   ; El blanco
	ld (0f0bbh),hl		;eb68   ; El dibujo
	ld b,016h		;eb6b   ; 22 filas, desde abajo
	ld hl,0f2d8h		;eb6d   ; La fila 22, columna 24
vaciada:
	ld a,(hl)			;eb70
	and a			;eb71   ; Que hay
	jr z,vaciada_siguiente		;eb72   ; Ya vacia
	cp 003h		;eb74   ; De 3 en adelante hay algo
	jr nc,vaciada_siguiente		;eb76
	dec a			;eb78   ; Una menos
	ld (hl),a			;eb79
	and a			;eb7a
	jr nz,vaciada_siguiente		;eb7b
	ld (0f09ah),hl		;eb7d   ; Donde se pinta
	push bc			;eb80
	push hl			;eb81
	call a_la_pantalla		;eb82   ; Su sitio en la VRAM
	call pinta_una		;eb85   ; La borra
	pop hl			;eb88
	pop bc			;eb89
vaciada_siguiente:
	dec hl			;eb8a   ; Hacia la izquierda
	ld a,l			;eb8b
	and 01fh		;eb8c   ; Hasta la columna 0
	jr nz,vaciada		;eb8e
	ld de,00008h		;eb90
	sbc hl,de		;eb93   ; A la fila de arriba
	djnz vaciada		;eb95   ; Las 22
	ret			;eb97
pinta_techo_y_explosion:		; Los ladrillos, los cascotes, la explosion y el charco se pintan en todos los pasos
	ld b,016h		;eb98   ; 22 filas, desde abajo
	ld hl,0f2d8h		;eb9a   ; La fila 22, columna 24
pinta_casilla:
	ld a,(hl)			;eb9d
	cp 010h		;eb9e   ; De 10 en adelante
	jr c,pinta_siguiente		;eba0
	cp 0f2h		;eba2   ; El ladrillo de dos golpes
	jr nz,pinta_ladrillo		;eba4
	ld de,00093h		;eba6   ; Su dibujo
	jr pinta_esa		;eba9
pinta_ladrillo:
	cp 0f1h		;ebab   ; El de un golpe
	jr nz,pinta_cascote		;ebad
	jr dibujo_ladrillo		;ebaf
pinta_cascote:
	cp 0f0h		;ebb1   ; El cascote
	jr nz,pinta_explosion		;ebb3
dibujo_ladrillo:
	ld de,00094h		;ebb5   ; Los dos se ven igual
	jr pinta_esa		;ebb8
pinta_explosion:
	ld e,a			;ebba
	and 0f0h		;ebbb
	cp 010h		;ebbd   ; 10 a 1F
	jr nz,pinta_siguiente		;ebbf
	ld a,e			;ebc1
	add a,086h		;ebc2   ; De 10-15 a los dibujos 96-9B
	ld e,a			;ebc4
pinta_esa:
	ld (0f0bbh),de		;ebc5   ; El dibujo
	ld (0f09ah),hl		;ebc9   ; Donde
	push bc			;ebcc
	push hl			;ebcd
	call a_la_pantalla		;ebce   ; Su sitio en la VRAM
	call pinta_una		;ebd1   ; La pinta
	pop hl			;ebd4
	pop bc			;ebd5
pinta_siguiente:
	dec hl			;ebd6   ; Hacia la izquierda
	ld a,l			;ebd7
	and 01fh		;ebd8   ; Hasta la columna 0
	jr nz,pinta_casilla		;ebda
	ld de,00008h		;ebdc
	sbc hl,de		;ebdf   ; A la fila de arriba
	djnz pinta_casilla		;ebe1   ; Las 22
	ret			;ebe3
pinta_en:		; El dibujo DE, 2 x 2, en la casilla HL
	ld (0f09ah),hl		;ebe4   ; La casilla
	ld (0f0bbh),de		;ebe7   ; El dibujo
	call a_la_pantalla		;ebeb   ; Su sitio en la VRAM
	call pinta_2x2		;ebee
	ret			;ebf1

; ----------------------------------------------------------------------
; ===== QUE DIBUJO TIENE CADA UNO =====
; ----------------------------------------------------------------------
pinta_bola:
	ld a,(0f11ch)		;ebf2   ; Si la hay
	and a			;ebf5
	ret z			;ebf6
	cp 090h		;ebf7
	jr nz,bola_dibujo_2		;ebf9
	ld de,000cch		;ebfb   ; Una
	jr bola_ahi		;ebfe
bola_dibujo_2:
	cp 091h		;ec00
	jr nz,bola_dibujo_3		;ec02
	ld de,000d0h		;ec04   ; la otra
	jr bola_ahi		;ec07
bola_dibujo_3:
	ld de,000d4h		;ec09   ; y la de la cara, al final de la partida
bola_ahi:
	ld hl,(0f11ah)		;ec0c   ; Donde esta
	call pinta_en		;ec0f
	ret			;ec12
pinta_huevo:
	ld hl,0f13dh		;ec13   ; La fase
	ld a,(hl)			;ec16
	cp 002h		;ec17   ; Solo si es huevo
	ret c			;ec19
	inc hl			;ec1a
	ld a,(hl)			;ec1b
	cp 062h		;ec1c
	jr nz,huevo_dibujo_2		;ec1e
	ld de,00044h		;ec20   ; Entero
	jr huevo_ahi		;ec23
huevo_dibujo_2:
	cp 061h		;ec25
	jr nz,huevo_dibujo_3		;ec27
	ld de,00048h		;ec29   ; Rajado
	jr huevo_ahi		;ec2c
huevo_dibujo_3:
	ld de,0004ch		;ec2e   ; Roto
huevo_ahi:
	ld hl,(0f13ah)		;ec31   ; Donde esta
	call pinta_en		;ec34
	ret			;ec37
pinta_dramin:
	ld a,(0f17ch)		;ec38   ; Si esta
	and a			;ec3b
	ret z			;ec3c
	cp 050h		;ec3d
	jr nz,dramin_dibujo_2		;ec3f
	ld de,000c8h		;ec41   ; Las alas arriba
	jr dramin_ahi		;ec44
dramin_dibujo_2:
	cp 051h		;ec46
	jr nz,dramin_dibujo_3		;ec48
	ld de,000cch		;ec4a   ; en medio
	jr dramin_ahi		;ec4d
dramin_dibujo_3:
	cp 052h		;ec4f
	jr nz,dramin_dibujo_4		;ec51
	ld de,000d0h		;ec53   ; abajo
	jr dramin_ahi		;ec56
dramin_dibujo_4:
	ld de,000d4h		;ec58   ; y mirando hacia abajo
dramin_ahi:
	ld hl,(0f17ah)		;ec5b   ; Donde esta
	call pinta_en		;ec5e
	ret			;ec61
pinta_gyolon:
	ld a,(0f1bch)		;ec62   ; Si esta
	and a			;ec65
	ret z			;ec66
	cp 080h		;ec67
	jr nz,gyolon_dibujo_2		;ec69
	ld de,000b4h		;ec6b   ; El ojo a un lado
	jr gyolon_ahi		;ec6e
gyolon_dibujo_2:
	cp 081h		;ec70
	jr nz,gyolon_dibujo_3		;ec72
	ld de,000b8h		;ec74   ; en el centro
	jr gyolon_ahi		;ec77
gyolon_dibujo_3:
	cp 082h		;ec79
	jr nz,gyolon_dibujo_4		;ec7b
	ld de,000bch		;ec7d   ; al otro lado
	jr gyolon_ahi		;ec80
gyolon_dibujo_4:
	cp 083h		;ec82
	jr nz,gyolon_dibujo_5		;ec84
	ld de,000c0h		;ec86   ; cerrado
	jr gyolon_ahi		;ec89
gyolon_dibujo_5:
	ld de,000c4h		;ec8b   ; y la cara del final
gyolon_ahi:
	ld hl,(0f1bah)		;ec8e   ; Donde esta
	call pinta_en		;ec91
	ret			;ec94
pinta_bokepin_1:
	ld hl,(0f1dah)		;ec95   ; El primero
	ld a,(0f1dch)		;ec98   ; El primer Bokepin: su dibujo
	jr pinta_bokepin		;ec9b
pinta_bokepin_2:
	ld hl,(0f1fah)		;ec9d   ; El segundo
	ld a,(0f1fch)		;eca0   ; El segundo Bokepin: su dibujo
pinta_bokepin:
	and a			;eca3   ; Si esta
	ret z			;eca4
	cp 070h		;eca5
	jr nz,bokepin_dibujo_2		;eca7
	ld de,000a0h		;eca9   ; Los ojos a un lado
	jr bokepin_ahi		;ecac
bokepin_dibujo_2:
	cp 071h		;ecae
	jr nz,bokepin_dibujo_3		;ecb0
	ld de,000a4h		;ecb2   ; de frente
	jr bokepin_ahi		;ecb5
bokepin_dibujo_3:
	cp 072h		;ecb7
	jr nz,bokepin_dibujo_4		;ecb9
	ld de,000a8h		;ecbb   ; al otro lado
	jr bokepin_ahi		;ecbe
bokepin_dibujo_4:
	cp 073h		;ecc0
	jr nz,bokepin_dibujo_5		;ecc2
	ld de,000ach		;ecc4   ; cerrados
	jr bokepin_ahi		;ecc7
bokepin_dibujo_5:
	ld de,000b0h		;ecc9   ; y la cara del final
bokepin_ahi:
	call pinta_en		;eccc
	ret			;eccf
pinta_flatter_1:
	ld hl,(0f23ah)		;ecd0   ; El primero
	ld a,(0f23ch)		;ecd3   ; El primer Flatter: su dibujo
	jr pinta_flatter		;ecd6
pinta_flatter_2:
	ld hl,(0f25ah)		;ecd8   ; El segundo
	ld a,(0f25ch)		;ecdb   ; El segundo Flatter: su dibujo
pinta_flatter:
	and a			;ecde   ; Si esta
	ret z			;ecdf
	cp 040h		;ece0
	jr nz,flatter_dibujo_2		;ece2
	ld de,00050h		;ece4   ; Amarillo
	jr flatter_ahi		;ece7
flatter_dibujo_2:
	cp 042h		;ece9
	jr nz,flatter_dibujo_3		;eceb
	ld de,00058h		;eced   ; gris
	jr flatter_ahi		;ecf0
flatter_dibujo_3:
	ld de,00054h		;ecf2   ; y blanco, dos de cada cuatro pasos
flatter_ahi:
	call pinta_en		;ecf5
	ret			;ecf8
pinta_bomba:
	ld a,(0f27ch)		;ecf9   ; Si la hay
	and a			;ecfc
	ret z			;ecfd
	ld de,00004h		;ecfe   ; Cuatro casillas por dibujo
	ld hl,00020h		;ed01   ; Desde el 20, la que esta a punto
	and 00fh		;ed04   ; El tiempo
	jr z,bomba_ahi		;ed06
	cp 009h		;ed08   ; Con 8 o mas, entera
	jr c,bomba_cuantos		;ed0a
	ld a,008h		;ed0c
bomba_cuantos:
	ld b,a			;ed0e
bomba_suma:
	add hl,de			;ed0f   ; Tantos dibujos mas alla
	djnz bomba_suma		;ed10   ; Cuatro por cada punto
bomba_ahi:
	ex de,hl			;ed12
	ld hl,(0f27ah)		;ed13   ; Donde esta
	call pinta_en		;ed16
	ret			;ed19
pinta_hombre:
	ld a,(0f2bch)		;ed1a   ; Si esta
	and a			;ed1d
	ret z			;ed1e
	cp 020h		;ed1f
	jr nz,hombre_dibujo_2		;ed21
	ld de,00000h		;ed23   ; De frente
	jr hombre_ahi		;ed26
hombre_dibujo_2:
	cp 021h		;ed28
	jr nz,hombre_dibujo_3		;ed2a
	ld de,00004h		;ed2c   ; Con los brazos en alto o topando
	jr hombre_ahi		;ed2f
hombre_dibujo_3:
	cp 022h		;ed31
	jr nz,hombre_dibujo_4		;ed33
	ld de,00008h		;ed35   ; A la izquierda
	jr hombre_ahi		;ed38
hombre_dibujo_4:
	cp 023h		;ed3a
	jr nz,hombre_dibujo_5		;ed3c
	ld de,0000ch		;ed3e   ; A la izquierda, con el pie adelantado
	jr hombre_ahi		;ed41
hombre_dibujo_5:
	cp 024h		;ed43
	jr nz,hombre_dibujo_6		;ed45
	ld de,00010h		;ed47   ; A la derecha
	jr hombre_ahi		;ed4a
hombre_dibujo_6:
	ld de,00014h		;ed4c   ; A la derecha, con el pie adelantado
hombre_ahi:
	ld hl,(0f2bah)		;ed4f   ; Donde esta
	call pinta_en		;ed52
	ret			;ed55
pinta_globo:
	ld a,(0f21ch)		;ed56   ; Si lo hay
	and a			;ed59
	ret z			;ed5a
	ld hl,(0f21ah)		;ed5b   ; Donde esta
	ld de,00018h		;ed5e   ; Su dibujo
	call pinta_en		;ed61
	ret			;ed64
globo_a_seta:		; El globo que habia se queda hecho una seta donde este
	ld hl,0f0ddh		;ed65   ; Los sonidos
	set 1,(hl)		;ed68   ; El del salto
	ld hl,(0f21ah)		;ed6a   ; Donde estaba
	ld de,0005ch		;ed6d   ; La seta
	call pinta_en		;ed70
	ld hl,(0f21ah)		;ed73   ; El globo: donde esta
	ld a,0ffh		;ed76   ; Solida
	call pon_2x2		;ed78
	ret			;ed7b

; ----------------------------------------------------------------------
; ===== EL FINAL DE LA PARTIDA =====
; ----------------------------------------------------------------------
caras_del_final:		; USR, linea 1280
	ld hl,0f11ch		;ed7c   ; La bola de fuego
	ld a,(hl)			;ed7f
	and a			;ed80
	jr z,cara_dramin		;ed81   ; No esta
	ld (hl),093h		;ed83   ; Ensena la cara
cara_dramin:
	ld hl,0f17ch		;ed85   ; Dramin
	ld a,(hl)			;ed88
	and a			;ed89
	jr z,cara_gyolon		;ed8a
	ld (hl),053h		;ed8c   ; Mira hacia abajo
cara_gyolon:
	ld hl,0f1bch		;ed8e   ; Gyolon
	ld a,(hl)			;ed91
	and a			;ed92
	jr z,cara_bokepin_1		;ed93
	ld (hl),084h		;ed95   ; Se rie
cara_bokepin_1:
	ld hl,0f1dch		;ed97   ; El primer Bokepin
	ld a,(hl)			;ed9a
	and a			;ed9b
	jr z,cara_bokepin_2		;ed9c
	ld (hl),074h		;ed9e   ; Se rie
cara_bokepin_2:
	ld hl,0f1fch		;eda0   ; El segundo
	ld a,(hl)			;eda3
	and a			;eda4
	jr z,cara_pinta		;eda5
	ld (hl),074h		;eda7   ; Se rie
cara_pinta:
	call pinta_bichos		;eda9   ; Los pinta a todos
	ret			;edac
hombres_de_reserva:		; USR, linea 1050. A la derecha, uno menos de los que hay
	ld de,0001ah		;edad   ; De una fila a la siguiente
	ld hl,01a3ah		;edb0   ; Fila 17, columna 26
	ld b,002h		;edb3   ; Dos filas
reserva_borra_fila:
	push bc			;edb5
	ld b,006h		;edb6   ; Seis columnas
reserva_borra:
	push bc			;edb8
	push hl			;edb9
	ld a,060h		;edba   ; En blanco
	call 0004dh		;edbc   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;edbf
	inc hl			;edc0
	pop bc			;edc1   ; Las seis
	djnz reserva_borra		;edc2
	add hl,de			;edc4
	pop bc			;edc5   ; Las dos
	djnz reserva_borra_fila		;edc6
	ld a,(0f03fh)		;edc8   ; Los hombres
	and a			;edcb
	ret z			;edcc   ; Ninguno
	cp 004h		;edcd   ; Hasta cuatro
	jr c,reserva_cuenta		;edcf
	ld a,004h		;edd1
reserva_cuenta:
	dec a			;edd3   ; El que juega no se pinta
	ld b,a			;edd4
	ld a,003h		;edd5   ; Una cuenta que luego no usa
	and a			;edd7
	sub b			;edd8
	ld c,a			;edd9
	ld hl,0f2bch		;edda   ; El dibujo del hombre
	ld (hl),020h		;eddd   ; De frente
	ld hl,0f23ah		;eddf   ; Fila 17, columna 26
	ld a,b			;ede2   ; Cuantos
	and a			;ede3
	ret z			;ede4   ; Ninguno
reserva_uno:
	ld (0f2bah),hl		;ede5   ; Lo pinta la rutina del hombre, cambiandole el sitio
	push bc			;ede8
	push hl			;ede9
	call pinta_hombre		;edea
	pop hl			;eded
	inc hl			;edee   ; El siguiente, dos columnas a la derecha
	inc hl			;edef
	pop bc			;edf0   ; Los que queden
	djnz reserva_uno		;edf1
	ret			;edf3

; ----------------------------------------------------------------------
; ===== EL MARCADOR =====
; ----------------------------------------------------------------------
pinta_record:		; USR2. Si los puntos son mas que el record, lo cambia
	ld hl,(0f03ch)		;edf4   ; El record
	ld de,(0f03ah)		;edf7   ; Los puntos
	and a			;edfb
	sbc hl,de		;edfc
	ret nc			;edfe   ; No lo son: ni siquiera lo escribe
	ex de,hl			;edff
	ld (0f03ch),hl		;ee00   ; El nuevo
	nop			;ee03
	nop			;ee04
	ld hl,0193ah		;ee05   ; Fila 9, columna 26
	jr pinta_seis_cifras		;ee08
pinta_puntos:		; USR3
	ld hl,0199ah		;ee0a   ; Fila 12, columna 26
pinta_seis_cifras:
	ld de,0f05ah		;ee0d   ; Las cifras de los puntos
	ld bc,00661h		;ee10   ; Seis; el 0 es el dibujo 61
	jr pinta_cifras		;ee13
pinta_bombas:		; USR8
	ld hl,019fbh		;ee15   ; Fila 15, columna 27
	ld de,0f07ch		;ee18   ; Sus dos cifras
	jr pinta_dos_cifras		;ee1b
pinta_nivel:		; USR4
	ld hl,019feh		;ee1d   ; Fila 15, columna 30
	ld de,0f07ah		;ee20   ; Sus dos cifras
pinta_dos_cifras:
	ld bc,00261h		;ee23   ; Dos; el 0 es el dibujo 61
pinta_cifras:
	ld a,(de)			;ee26
	add a,c			;ee27   ; La cifra, a dibujo
	call 0004dh		;ee28   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ee2b   ; La casilla siguiente
	inc de			;ee2c
	djnz pinta_cifras		;ee2d   ; Todas
	ret			;ee2f

; ----------------------------------------------------------------------
; ===== BAJAR LA PANTALLA =====
; ----------------------------------------------------------------------
baja_con_dramin:		; USR, linea 840
	ld a,(0f17ch)		;ee30   ; Dramin
	and a			;ee33
	jr z,baja_una_fila		;ee34   ; No esta
	ld hl,(0f17ah)		;ee36   ; Donde esta
	ld de,000c8h		;ee39   ; Las alas arriba
	call pinta_en		;ee3c
baja_una_fila:		; USR, linea 850. Copia cada fila de la pantalla en la de abajo
	ld hl,01aa1h		;ee3f   ; La fila 21, columna 1
	ld de,0f300h		;ee42   ; Un sitio de paso
	ld b,016h		;ee45   ; 22 filas
baja_fila:
	push bc			;ee47
	ld bc,00018h		;ee48   ; 24 columnas
	push de			;ee4b
	push hl			;ee4c
	call 00059h		;ee4d   ; BIOS LDIRMV - Block transfers to memory from VRAM | La lee
	pop hl			;ee50
	ld de,00020h		;ee51   ; Una fila mas abajo
	add hl,de			;ee54
	pop de			;ee55
	ex de,hl			;ee56
	ld bc,00018h		;ee57   ; 24 columnas
	push de			;ee5a
	push hl			;ee5b
	call 0005ch		;ee5c   ; BIOS LDIRVM - Block transfers to VRAM from memory | La escribe
	pop hl			;ee5f
	pop de			;ee60
	ex de,hl			;ee61
	push de			;ee62
	ld de,00040h		;ee63   ; Y a la de encima
	and a			;ee66
	sbc hl,de		;ee67
	pop de			;ee69
	pop bc			;ee6a
	djnz baja_fila		;ee6b   ; Las 22
	ret			;ee6d

; ----------------------------------------------------------------------
; ===== LAS HOJAS =====
; ----------------------------------------------------------------------
pinta_hit_space:		; HIT SPACE KEY, en la demostracion
	ld hl,019e7h		;ee6e   ; Fila 15, columna 7
	ld de,000dch		;ee71   ; Desde el dibujo DC
	ld b,00ch		;ee74   ; Doce casillas seguidas
hit_space_otra:
	ld a,e			;ee76
	call 0004dh		;ee77   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;ee7a   ; La casilla siguiente
	inc e			;ee7b
	djnz hit_space_otra		;ee7c   ; Las doce
	ret			;ee7e

; ----------------------------------------------------------------------
; DATOS hueco_6: Un cero
;   0xee7f..0xee80  (1 bytes)
DATA_hueco_6:
	defb 000h	; ee7f

; ======================================================================
; CODIGO 0xee80..0xefb6  (310 bytes)
; ======================================================================


hoja_menu:		; USR, linea 460
	ld hl,03800h		;ee80   ; La primera hoja
	jr hoja		;ee83
hoja_teclas:		; USR, linea 570
	ld hl,03a80h		;ee85   ; La segunda
	jr hoja		;ee88
hoja_puntos:		; USR, linea 580
	ld hl,03d00h		;ee8a   ; La tercera
hoja:		; De la VRAM a la VRAM: las tres estan guardadas donde irian los dibujos de los sprites, que el juego no usa
	ld (0f2fch),hl		;ee8d   ; De donde
	ld hl,01840h		;ee90   ; La fila 2, columna 0
	ld (0f2feh),hl		;ee93   ; A donde se copia
	ld b,014h		;ee96   ; 20 filas
hoja_fila:
	push bc			;ee98
	ld hl,(0f2fch)		;ee99   ; De donde
	ld de,0f300h		;ee9c   ; Un sitio de paso
	ld bc,00019h		;ee9f   ; 25 casillas; la primera es el borde morado
	call 00059h		;eea2   ; BIOS LDIRMV - Block transfers to memory from VRAM | La lee
	ld hl,0f300h		;eea5
	ld de,(0f2feh)		;eea8   ; A donde
	ld bc,00019h		;eeac
	call 0005ch		;eeaf   ; BIOS LDIRVM - Block transfers to VRAM from memory | La escribe
	ld de,00020h		;eeb2   ; Una fila
	ld hl,(0f2fch)		;eeb5   ; La siguiente, de donde
	add hl,de			;eeb8
	ld (0f2fch),hl		;eeb9   ; De donde se copia
	ld hl,(0f2feh)		;eebc   ; y a donde
	add hl,de			;eebf
	ld (0f2feh),hl		;eec0   ; A donde se copia
	pop bc			;eec3
	djnz hoja_fila		;eec4   ; Las 20
	ret			;eec6

; ----------------------------------------------------------------------
; ===== NADIE LA LLAMA: OTRO LETRERO ABAJO =====
; Escribe en la fila 19 veinticuatro casillas de la VRAM 0x3F80, donde ahora estan los sonidos.
; ----------------------------------------------------------------------
letrero_viejo:		; No la llama nadie
	ld hl,03f80h		;eec7   ; De donde
	ld de,0f300h		;eeca   ; Un sitio de paso
	ld bc,00018h		;eecd   ; 24 casillas
	call 00059h		;eed0   ; BIOS LDIRMV - Block transfers to memory from VRAM
	ld hl,0f300h		;eed3
	ld de,01a60h		;eed6   ; Fila 19, columna 0
	ld bc,00018h		;eed9
	call 0005ch		;eedc   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;eedf

; ----------------------------------------------------------------------
; ===== LOS SONIDOS =====
; Ocho, de 16 bytes, guardados en la VRAM desde 0x3F80. Los trece primeros van a los registros 13 a 1 del PSG. En cada paso suena uno
; solo, el primero de esta lista que haya pedido alguien, y se calla al empezar el siguiente.
; ----------------------------------------------------------------------
suena_reventar:
	ld hl,03f80h		;eee0   ; Un bicho revienta
	jr suena		;eee3
suena_explosion:
	ld hl,03f90h		;eee5   ; La explosion
	jr suena		;eee8
suena_charco:
	ld hl,03fa0h		;eeea   ; El charco
	jr suena		;eeed
suena_bomba:
	ld hl,03fb0h		;eeef   ; El tictac de la bomba
	jr suena		;eef2
suena_pie_1:
	ld hl,03fc0h		;eef4   ; El primer pie
	jr suena		;eef7
suena_pie_2:
	ld hl,03fd0h		;eef9   ; El segundo pie
	jr suena		;eefc
suena_salto:
	ld hl,03fe0h		;eefe   ; El salto
	jr suena		;ef01
suena_rebote:
	call azar		;ef03   ; Un numero al azar
	ld hl,03ffah		;ef06   ; El registro 3: la nota del canal B
	call 0004dh		;ef09   ; BIOS WRTVRM - Writes data in VRAM
	ld hl,03ff0h		;ef0c   ; El rebote
suena:
	ld de,0f320h		;ef0f   ; Un sitio de paso
	ld bc,00010h		;ef12   ; 16 bytes
	call 00059h		;ef15   ; BIOS LDIRMV - Block transfers to memory from VRAM | Los lee de la VRAM
	ld hl,0f320h		;ef18
	ld b,00dh		;ef1b   ; Del registro 13 al 1
suena_registro:
	ld a,b			;ef1d
	ld e,(hl)			;ef1e
	call 00093h		;ef1f   ; BIOS WRTPSG - Writes data to PSG-register | Al PSG
	inc hl			;ef22
	djnz suena_registro		;ef23   ; Los trece
	ret			;ef25
un_sonido:
	ld hl,0f0ddh		;ef26   ; Lo que se ha pedido en este paso
	bit 7,(hl)		;ef29
	jr z,un_sonido_2		;ef2b
	call suena_reventar		;ef2d
	ret			;ef30
un_sonido_2:
	bit 6,(hl)		;ef31
	jr z,un_sonido_3		;ef33
	call suena_explosion		;ef35
	ret			;ef38
un_sonido_3:
	bit 5,(hl)		;ef39
	jr z,un_sonido_4		;ef3b
	call suena_charco		;ef3d
	ret			;ef40
un_sonido_4:
	bit 4,(hl)		;ef41
	jr z,un_sonido_5		;ef43
	call suena_bomba		;ef45
	ret			;ef48
un_sonido_5:
	bit 3,(hl)		;ef49
	jr z,un_sonido_6		;ef4b
	call suena_pie_1		;ef4d
	ret			;ef50
un_sonido_6:
	bit 2,(hl)		;ef51
	jr z,un_sonido_7		;ef53
	call suena_pie_2		;ef55
	ret			;ef58
un_sonido_7:
	bit 1,(hl)		;ef59
	jr z,un_sonido_8		;ef5b
	call suena_salto		;ef5d
	ret			;ef60
un_sonido_8:
	bit 0,(hl)		;ef61
	ret z			;ef63
	call suena_rebote		;ef64
	ret			;ef67

; ----------------------------------------------------------------------
; ===== EL TECLADO Y LOS MANDOS =====
; ----------------------------------------------------------------------
esc_y_return:
	ld hl,0f01ah		;ef68   ; Que ha pasado
	ld a,(hl)			;ef6b
	and a			;ef6c
	ret nz			;ef6d   ; Ya habia algo
	ld a,007h		;ef6e   ; La fila 7 del teclado
	push hl			;ef70
	call 00141h		;ef71   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop hl			;ef74
	cpl			;ef75
	and 084h		;ef76   ; RETURN y ESC
	rrca			;ef78   ; Al bit 5 y al bit 0
	rrca			;ef79
	ld (hl),a			;ef7a   ; Pausa o rendirse
	ret			;ef7b
lee_mando:
	ld hl,0f0dch		;ef7c   ; La direccion del paso anterior
	ld a,(hl)			;ef7f
	ld (0f2bdh),a		;ef80   ; Se guarda: decide si el salto es largo
	xor a			;ef83
	ld (hl),a			;ef84
	call 00090h		;ef85   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Calla el PSG
	nop			;ef88
	nop			;ef89
	nop			;ef8a
	ld a,(0f0dah)		;ef8b   ; El mando
	cp 003h		;ef8e   ; En la demostracion lo lleva el guion
	ret nc			;ef90
	ld b,003h		;ef91   ; El teclado y los dos mandos
mira_mando:
	push bc			;ef93
	ld a,003h		;ef94   ; 0, 1 y 2
	sub b			;ef96
	call 000d5h		;ef97   ; BIOS GTSTCK - Returns the joystick status | Su direccion
	pop bc			;ef9a
	and a			;ef9b   ; Quieto?
	jr nz,direccion_leida		;ef9c
	djnz mira_mando		;ef9e   ; El primero que diga algo
direccion_leida:
	ld (0f0dch),a		;efa0   ; La direccion
	ld b,003h		;efa3   ; Otra vez los tres
mira_gatillo:
	push bc			;efa5
	ld a,003h		;efa6
	sub b			;efa8
	call 000d8h		;efa9   ; BIOS GTTRIG - Returns current trigger status | Su disparo
	pop bc			;efac
	and a			;efad   ; El primero que lo tenga
	jr nz,gatillo_leido		;efae
	djnz mira_gatillo		;efb0
gatillo_leido:
	ld (0f0dbh),a		;efb2   ; El disparo
	ret			;efb5

; ----------------------------------------------------------------------
; DATOS hueco_7: Ceros
;   0xefb6..0xefb8  (2 bytes)
DATA_hueco_7:
	defb 000h,000h	; efb6

; ======================================================================
; CODIGO 0xefb8..0xefd2  (26 bytes)
; ======================================================================


alguien_pulsa:		; En la demostracion: A = FF si el espacio o el boton de un mando esta apretado, y cual, en F0DA
	ld b,003h		;efb8   ; Los dos mandos y el teclado
mira_a_quien:
	ld a,b			;efba
	dec a			;efbb   ; 2, 1 y 0
	push bc			;efbc
	nop			;efbd
	call 000d8h		;efbe   ; BIOS GTTRIG - Returns current trigger status | Su disparo
	nop			;efc1
	pop bc			;efc2
	and a			;efc3   ; Apretado?
	jr nz,ha_sido_ese		;efc4
	djnz mira_a_quien		;efc6
	xor a			;efc8
	ret			;efc9
ha_sido_ese:
	ld a,b			;efca
	dec a			;efcb
	ld (0f0dah),a		;efcc   ; Deja de ser la demostracion
	ld a,0ffh		;efcf
	ret			;efd1

; ----------------------------------------------------------------------
; DATOS hueco_8: Ceros
;   0xefd2..0xefd8  (6 bytes)
DATA_hueco_8:
	defb 000h,000h,000h,000h,000h,000h	; efd2

; ======================================================================
; CODIGO 0xefd8..0xeffb  (35 bytes)
; ======================================================================


lee_guion:		; Deja en F0DB y F0DC lo que diga el guion. Sale con el acarreo a 0 cuando se acaba
	ld a,(0f01bh)		;efd8   ; El reloj
	bit 0,a		;efdb   ; En los pasos impares no lee
	jr nz,guion_sigue		;efdd
	ld hl,(0f2fah)		;efdf   ; Por donde va
	ld a,(hl)			;efe2
	inc hl			;efe3
	ld (0f2fah),hl		;efe4   ; Por donde va el guion
	ld b,a			;efe7   ; Se guarda el disparo
	and 00fh		;efe8   ; La direccion
	cp 009h		;efea   ; Con 9 o mas se acaba la parte
	ret nc			;efec
	ld a,b			;efed
	and 0f0h		;efee   ; El disparo
	ld (0f0dbh),a		;eff0   ; Con algo a la izquierda, disparo
	ld a,b			;eff3   ; La direccion
	and 00fh		;eff4
	ld (0f0dch),a		;eff6   ; De 0 a 8
guion_sigue:
	scf			;eff9   ; Queda guion
	ret			;effa

; ----------------------------------------------------------------------
; DATOS hueco_9: Ceros
;   0xeffb..0xf000  (5 bytes)
DATA_hueco_9:
	defb 000h,000h,000h,000h,000h	; effb
