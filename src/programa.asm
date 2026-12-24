; Dizzy Balloon (Pony Inc., 1985) para MSX, en cinta: el programa del juego, el segundo fichero DB, 191 lineas
; El mismo programa, solo en texto: src/programa.bas
; Generado por tools/programa.py
;
; Guardado como texto (SAVE con ,A): cada linea acaba en 0x0D y 0x0A.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A    lo que devuelven las USR; en la demostracion, el mando
;   A$   la tecla pulsada
;   AD   la direccion desde donde se cuentan los POKE
;   AS   otra direccion
;   D    el mando; en la linea 1100, las bombas
;   D0   nadie la llena
;   D1   nadie la llena
;   D2   nadie la llena
;   D3   nadie la llena
;   DE   DEMO: 1 si se ha pedido la demostracion
;   I    cuentas
;   J    cuentas
;   K    cuentas
;   M    los hombres con que se empieza, menos uno
;   M1$  la musica de NICE PLAY!
;   M2$  lo mismo
;   M3$  lo mismo
;   M4$  lo mismo
;   M5$  lo mismo
;   M6$  lo mismo
;   M7$  lo mismo
;   M8$  lo mismo
;   M9$  lo mismo
;   ME   MET: los hombres, con el que juega
;   PO   las bombas que se dan en cada nivel
;   R    por que ha vuelto la partida: 1 pausa, 32 rendirse, 64 muerto, 128 ha salido
;   S    el nivel
;   S0   el nivel de antes del elegido
;   SD   el numero de la velocidad
;   SE   1 si el nivel es nuevo
;   SP   la pausa de cada paso
;   SS   si toca Dramin
;   T    el ladrillo del techo
;   WA   nadie la pone a 1
;   Z0   donde empieza el hombre en la demostracion, el byte bajo
;   Z1   el alto
;   Z2   donde empieza el Bokepin, el byte bajo
;   Z3   el alto
;   Z4   hacia donde va


; ===== LA CARGA =====

; 10 CLEAR100,&HD7A0
;     Cien bytes para textos y la memoria desde 0xD7A0 fuera del alcance del BASIC
	defb 031h,030h,020h,043h,04ch,045h,041h,052h,031h,030h,030h,02ch,026h,048h,044h,037h,041h,030h,00dh,00ah	;0000

; 20 SCREEN2:COLOR,,13:BLOAD"cas:",R:BLOAD"cas:",R:BLOAD"cas:"
;     Pantalla grafica con el borde morado y los tres ficheros que faltan: los dos primeros se arrancan solos (suben los textos y los dibujos a la VRAM); el tercero, el juego, se queda en la memoria
	defb 032h,030h,020h,053h,043h,052h,045h,045h,04eh,032h,03ah,043h,04fh,04ch,04fh,052h,02ch,02ch,031h,033h,03ah,042h,04ch,04fh	;0014
	defb 041h,044h,022h,063h,061h,073h,03ah,022h,02ch,052h,03ah,042h,04ch,04fh,041h,044h,022h,063h,061h,073h,03ah,022h,02ch,052h	;002c
	defb 03ah,042h,04ch,04fh,041h,044h,022h,063h,061h,073h,03ah,022h,00dh,00ah	;0044

; 40 DEFUSR1=&HDA00:DEFUSR2=&HEDF4:DEFUSR3=&HEE0A:DEFUSR4=&HEE1D:DEFUSR5=&HEB4C:DEFUSR6=&HEB00
;     Las rutinas: 1, la partida; 2, el record; 3, los puntos; 4, el numero de nivel; 5, borrar el tablero de la pantalla; 6, pintar un dibujo de 2 x 2
	defb 034h,030h,020h,044h,045h,046h,055h,053h,052h,031h,03dh,026h,048h,044h,041h,030h,030h,03ah,044h,045h,046h,055h,053h,052h	;0052
	defb 032h,03dh,026h,048h,045h,044h,046h,034h,03ah,044h,045h,046h,055h,053h,052h,033h,03dh,026h,048h,045h,045h,030h,041h,03ah	;006a
	defb 044h,045h,046h,055h,053h,052h,034h,03dh,026h,048h,045h,045h,031h,044h,03ah,044h,045h,046h,055h,053h,052h,035h,03dh,026h	;0082
	defb 048h,045h,042h,034h,043h,03ah,044h,045h,046h,055h,053h,052h,036h,03dh,026h,048h,045h,042h,030h,030h,00dh,00ah	;009a

; 50 DEFUSR7=&HDB8A:DEFUSR8=&HEE15:DEFUSR9=&HDBAD
;     Las rutinas 7 y 8, sacar las cifras de las bombas y pintarlas; 9, vaciar el tablero de la memoria
	defb 035h,030h,020h,044h,045h,046h,055h,053h,052h,037h,03dh,026h,048h,044h,042h,038h,041h,03ah,044h,045h,046h,055h,053h,052h	;00b0
	defb 038h,03dh,026h,048h,045h,045h,031h,035h,03ah,044h,045h,046h,055h,053h,052h,039h,03dh,026h,048h,044h,042h,041h,044h,00dh	;00c8
	defb 00ah	;00e0

; ===== PREPARATIVOS =====

; 60 M=2:S0=1:SD=2:SP=35:PO=5
;     Con que se empieza: dos hombres (uno mas al entrar en el nivel), velocidad 2 con su pausa de 35, y cinco bombas
	defb 036h,030h,020h,04dh,03dh,032h,03ah,053h,030h,03dh,031h,03ah,053h,044h,03dh,032h,03ah,053h,050h,03dh,033h,035h,03ah,050h	;00e1
	defb 04fh,03dh,035h,00dh,00ah	;00f9

; 70 DEFUSR=&HDB9F:A=USR(0):GOSUB290
;     Toda la memoria del juego a 0xFF y el tablero vacio
	defb 037h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,044h,042h,039h,046h,03ah,041h,03dh,055h,053h,052h,028h,030h	;00fe
	defb 029h,03ah,047h,04fh,053h,055h,042h,032h,039h,030h,00dh,00ah	;0116

; 80 GOSUB270
;     El marcador a cero
	defb 038h,030h,020h,047h,04fh,053h,055h,042h,032h,037h,030h,00dh,00ah	;0122

; ===== EL HILO DE LA PARTIDA =====

; 90 GOSUB1760:GOSUB410:IFDEMO=1THEN90
;     La demostracion, hasta que alguien pulsa, y el menu; si en el menu se pide otra vez la demostracion, vuelta a empezar
	defb 039h,030h,020h,047h,04fh,053h,055h,042h,031h,037h,036h,030h,03ah,047h,04fh,053h,055h,042h,034h,031h,030h,03ah,049h,046h	;012f
	defb 044h,045h,04dh,04fh,03dh,031h,054h,048h,045h,04eh,039h,030h,00dh,00ah	;0147

; 100 GOSUB1090
;     Prepara el primer nivel
	defb 031h,030h,030h,020h,047h,04fh,053h,055h,042h,031h,030h,039h,030h,00dh,00ah	;0155

; 110 GOSUB820
;     La pantalla baja para entrar en el nivel
	defb 031h,031h,030h,020h,047h,04fh,053h,055h,042h,038h,032h,030h,00dh,00ah	;0164

; 120 GOSUB950
;     Tablero limpio y todos en su sitio
	defb 031h,032h,030h,020h,047h,04fh,053h,055h,042h,039h,035h,030h,00dh,00ah	;0172

; 130 AD=&HF2BA:POKEAD,&HAC:POKEAD+1,&HF2:POKEAD+2,&H20:POKE&HF2DA,0
;     El hombre, de pie abajo en el centro (0xF2AC), sin saltar
	defb 031h,033h,030h,020h,041h,044h,03dh,026h,048h,046h,032h,042h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h,041h	;0180
	defb 043h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,046h,032h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h	;0198
	defb 02ch,026h,048h,032h,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h,032h,044h,041h,02ch,030h,00dh,00ah	;01b0

; 140 POKE&HF27C,0:POKE&HF29C,0
;     Ni bomba ni explosion
	defb 031h,034h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,032h,037h,043h,02ch,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h	;01c4
	defb 032h,039h,043h,02ch,030h,00dh,00ah	;01dc

; 150 A$=INKEY$:IFA$<>""THEN150
;     Espera a que se suelte el teclado
	defb 031h,035h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03ch,03eh,022h,022h,054h,048h	;01e3
	defb 045h,04eh,031h,035h,030h,00dh,00ah	;01fb

; 160 POKE&HF21F,0
;     El globo, sin nadie encima
	defb 031h,036h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,032h,031h,046h,02ch,030h,00dh,00ah	;0202

; 170 AD=&HF01A:A=USR1(0):R=PEEK(&HF01A)
;     Juega hasta que pase algo; que, en R
	defb 031h,037h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,031h,041h,03ah,041h,03dh,055h,053h,052h,031h,028h,030h,029h,03ah	;0214
	defb 052h,03dh,050h,045h,045h,04bh,028h,026h,048h,046h,030h,031h,041h,029h,00dh,00ah	;022c

; 180 BEEP:IFR=0THEN170
;     Si no es nada, sigue
	defb 031h,038h,030h,020h,042h,045h,045h,050h,03ah,049h,046h,052h,03dh,030h,054h,048h,045h,04eh,031h,037h,030h,00dh,00ah	;023c

; 190 IFR<>1THEN230
;     1 es la tecla ESC: la pausa
	defb 031h,039h,030h,020h,049h,046h,052h,03ch,03eh,031h,054h,048h,045h,04eh,032h,033h,030h,00dh,00ah	;0253

; 200 A$=INKEY$:IFA$<>""THEN200
;     Espera a que se suelte
	defb 032h,030h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03ch,03eh,022h,022h,054h,048h	;0266
	defb 045h,04eh,032h,030h,030h,00dh,00ah	;027e

; 210 A$=INKEY$:IFA$=""THEN210
;     Y a que se pulse cualquier tecla
	defb 032h,031h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03dh,022h,022h,054h,048h,045h	;0285
	defb 04eh,032h,031h,030h,00dh,00ah	;029d

; 220 GOTO170
;     Sigue jugando donde estaba
	defb 032h,032h,030h,020h,047h,04fh,054h,04fh,031h,037h,030h,00dh,00ah	;02a3

; 230 IFRAND128THENGOSUB1560:GOSUB1080:GOSUB1320:GOTO110
;     128: ha salido por el techo. El premio, el nivel siguiente y, cada cuatro, la felicitacion
	defb 032h,033h,030h,020h,049h,046h,052h,041h,04eh,044h,031h,032h,038h,054h,048h,045h,04eh,047h,04fh,053h,055h,042h,031h,035h	;02b0
	defb 036h,030h,03ah,047h,04fh,053h,055h,042h,031h,030h,038h,030h,03ah,047h,04fh,053h,055h,042h,031h,033h,032h,030h,03ah,047h	;02c8
	defb 04fh,054h,04fh,031h,031h,030h,00dh,00ah	;02e0

; 240 IFRAND64THENGOSUB1190:IF MET=0THEN90
;     64: lo han matado. Un hombre menos; si no quedan, a la demostracion
	defb 032h,034h,030h,020h,049h,046h,052h,041h,04eh,044h,036h,034h,054h,048h,045h,04eh,047h,04fh,053h,055h,042h,031h,031h,039h	;02e8
	defb 030h,03ah,049h,046h,020h,04dh,045h,054h,03dh,030h,054h,048h,045h,04eh,039h,030h,00dh,00ah	;0300

; 250 IFRAND32THENGOSUB1720:GOSUB1190:IFMET=0THEN90
;     32 es la tecla RETURN, rendirse: el hombre cierra los ojos y se pierde igual
	defb 032h,035h,030h,020h,049h,046h,052h,041h,04eh,044h,033h,032h,054h,048h,045h,04eh,047h,04fh,053h,055h,042h,031h,037h,032h	;0312
	defb 030h,03ah,047h,04fh,053h,055h,042h,031h,031h,039h,030h,03ah,049h,046h,04dh,045h,054h,03dh,030h,054h,048h,045h,04eh,039h	;032a
	defb 030h,00dh,00ah	;0342

; 260 GOTO120
;     Otra vez el mismo nivel
	defb 032h,036h,030h,020h,047h,04fh,054h,04fh,031h,032h,030h,00dh,00ah	;0345

; ===== PONER A CERO =====

; 270 S0=0:AD=&HF01D:POKEAD,1:POKEAD+1,0:A=USR2(0):A=USR3(0):A=USR4(0):RETURN
;     El azar de la demostracion, al principio; escribe el record, los puntos y el nivel
	defb 032h,037h,030h,020h,053h,030h,03dh,030h,03ah,041h,044h,03dh,026h,048h,046h,030h,031h,044h,03ah,050h,04fh,04bh,045h,041h	;0352
	defb 044h,02ch,031h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,030h,03ah,041h,03dh,055h,053h,052h,032h,028h,030h,029h	;036a
	defb 03ah,041h,03dh,055h,053h,052h,033h,028h,030h,029h,03ah,041h,03dh,055h,053h,052h,034h,028h,030h,029h,03ah,052h,045h,054h	;0382
	defb 055h,052h,04eh,00dh,00ah	;039a

; 280 FORI=0TO5:POKEAD+I,0:NEXT:RETURN
;     Seis bytes a cero desde AD
	defb 032h,038h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,035h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,049h,02ch,030h	;039f
	defb 03ah,04eh,045h,058h,054h,03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	;03b7

; 290 AD=&HF03A:GOSUB280:AD=&HF05A:GOSUB280:AD=&HF07A:GOSUB280:AD=&HF2DA:GOSUB280:RETURN
;     A cero los puntos, el record, el nivel, sus cifras y el salto
	defb 032h,039h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,033h,041h,03ah,047h,04fh,053h,055h,042h,032h,038h,030h,03ah,041h	;03c5
	defb 044h,03dh,026h,048h,046h,030h,035h,041h,03ah,047h,04fh,053h,055h,042h,032h,038h,030h,03ah,041h,044h,03dh,026h,048h,046h	;03dd
	defb 030h,037h,041h,03ah,047h,04fh,053h,055h,042h,032h,038h,030h,03ah,041h,044h,03dh,026h,048h,046h,032h,044h,041h,03ah,047h	;03f5
	defb 04fh,053h,055h,042h,032h,038h,030h,03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	;040d

; 300 GOSUB870
;     Prepara una demostracion: todos en su sitio
	defb 033h,030h,030h,020h,047h,04fh,053h,055h,042h,038h,037h,030h,00dh,00ah	;041d

; 310 AD=&HF0DA:GOSUB280:AD=&HF13A:GOSUB280:AD=&HF15A:GOSUB280:AD=&HF27A:GOSUB280
;     A cero el mando, el huevo, el charco y la bomba
	defb 033h,031h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,044h,041h,03ah,047h,04fh,053h,055h,042h,032h,038h,030h,03ah,041h	;042b
	defb 044h,03dh,026h,048h,046h,031h,033h,041h,03ah,047h,04fh,053h,055h,042h,032h,038h,030h,03ah,041h,044h,03dh,026h,048h,046h	;0443
	defb 031h,035h,041h,03ah,047h,04fh,053h,055h,042h,032h,038h,030h,03ah,041h,044h,03dh,026h,048h,046h,032h,037h,041h,03ah,047h	;045b
	defb 04fh,053h,055h,042h,032h,038h,030h,00dh,00ah	;0473

; 320 AD=&HF29A:GOSUB280:POKE&HF29B,&HF2
;     Y la explosion; el segundo byte con algo es que la bomba se puede pintar
	defb 033h,032h,030h,020h,041h,044h,03dh,026h,048h,046h,032h,039h,041h,03ah,047h,04fh,053h,055h,042h,032h,038h,030h,03ah,050h	;047c
	defb 04fh,04bh,045h,026h,048h,046h,032h,039h,042h,02ch,026h,048h,046h,032h,00dh,00ah	;0494

; 330 AD=&HF17A:POKEAD,&H6C:POKEAD+1,&HF0:POKEAD+2,&H0:POKEAD+3,0
;     Dramin, en la fila 3 (0xF06C) pero sin salir
	defb 033h,033h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,037h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h,036h	;04a4
	defb 043h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,046h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h	;04bc
	defb 02ch,026h,048h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,033h,02ch,030h,00dh,00ah	;04d4

; 340 AD=&HF1BA:POKEAD+2,0:POKEAD+4,255:POKEAD+5,0
;     Gyolon, sin salir hasta dentro de 255 pasos
	defb 033h,034h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,042h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h,02ch,030h	;04e5
	defb 03ah,050h,04fh,04bh,045h,041h,044h,02bh,034h,02ch,032h,035h,035h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,035h,02ch,030h	;04fd
	defb 00dh,00ah	;0515

; 350 A=USR9(0)
;     Vacia el tablero
	defb 033h,035h,030h,020h,041h,03dh,055h,053h,052h,039h,028h,030h,029h,00dh,00ah	;0517

; 360 AD=&HF021:FORI=0TO23:POKEAD+I,&HF1:NEXT
;     El techo: 24 ladrillos de los que se rompen a la primera
	defb 033h,036h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,032h,031h,03ah,046h,04fh,052h,049h,03dh,030h,054h,04fh,032h,033h	;0526
	defb 03ah,050h,04fh,04bh,045h,041h,044h,02bh,049h,02ch,026h,048h,046h,031h,03ah,04eh,045h,058h,054h,00dh,00ah	;053e

; 370 A=USR5(0)
;     Limpia la pantalla
	defb 033h,037h,030h,020h,041h,03dh,055h,053h,052h,035h,028h,030h,029h,00dh,00ah	;0553

; 380 RETURN
;     Vuelve
	defb 033h,038h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;0562

; 390 POKE&HF09C,D0:POKE&HF09D,D1:POKE&HF0BB,D2:POKE&HF0BC,D3
;     No la llama nadie: pone donde y que se pinta, con D0 a D3, que nadie llena
	defb 033h,039h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,030h,039h,043h,02ch,044h,030h,03ah,050h,04fh,04bh,045h,026h,048h	;056e
	defb 046h,030h,039h,044h,02ch,044h,031h,03ah,050h,04fh,04bh,045h,026h,048h,046h,030h,042h,042h,02ch,044h,032h,03ah,050h,04fh	;0586
	defb 04bh,045h,026h,048h,046h,030h,042h,043h,02ch,044h,033h,00dh,00ah	;059e

; 400 A=USR6(0):RETURN
;     Y lo pinta
	defb 034h,030h,030h,020h,041h,03dh,055h,053h,052h,036h,028h,030h,029h,03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	;05ab

; ===== EL MENU =====

; 410 A$=INKEY$:IFA$<>""THEN410
;     EL MENU. Espera a que se suelte el teclado
	defb 034h,031h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03ch,03eh,022h,022h,054h,048h	;05c1
	defb 045h,04eh,034h,031h,030h,00dh,00ah	;05d9

; 420 A=USR5(0)
;     Limpia la pantalla
	defb 034h,032h,030h,020h,041h,03dh,055h,053h,052h,035h,028h,030h,029h,00dh,00ah	;05e0

; 430 LOCATE0,0:BEEP:DEMO=0
;     Pitido; todavia no se ha pedido la demostracion
	defb 034h,033h,030h,020h,04ch,04fh,043h,041h,054h,045h,030h,02ch,030h,03ah,042h,045h,045h,050h,03ah,044h,045h,04dh,04fh,03dh	;05ef
	defb 030h,00dh,00ah	;0607

; 440 FORI=0TO200:NEXT
;     Una pausa
	defb 034h,034h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,032h,030h,030h,03ah,04eh,045h,058h,054h,00dh,00ah	;060a

; 450 POKE&HF0DF,SD
;     El numero de la velocidad
	defb 034h,035h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,030h,044h,046h,02ch,053h,044h,00dh,00ah	;0620

; 460 VPOKE&H392B,PEEK(&HF0DF)+&H61:DEFUSR=&HEE80:A=USR(0)
;     Lo escribe en el menu, que esta guardado en la VRAM (0x392B), y saca el menu
	defb 034h,036h,030h,020h,056h,050h,04fh,04bh,045h,026h,048h,033h,039h,032h,042h,02ch,050h,045h,045h,04bh,028h,026h,048h,046h	;0633
	defb 030h,044h,046h,029h,02bh,026h,048h,036h,031h,03ah,044h,045h,046h,055h,053h,052h,03dh,026h,048h,045h,045h,038h,030h,03ah	;064b
	defb 041h,03dh,055h,053h,052h,028h,030h,029h,00dh,00ah	;0663

; 470 D=PEEK(&HF0DA)
;     Con que se corto la demostracion: 0 el teclado, 1 o 2 un mando
	defb 034h,037h,030h,020h,044h,03dh,050h,045h,045h,04bh,028h,026h,048h,046h,030h,044h,041h,029h,00dh,00ah	;066d

; 480 IFSTRIG(D)=-1THEN710
;     Su disparo empieza la partida, en el nivel que se eligiera la ultima vez
	defb 034h,038h,030h,020h,049h,046h,053h,054h,052h,049h,047h,028h,044h,029h,03dh,02dh,031h,054h,048h,045h,04eh,037h,031h,030h	;0681
	defb 00dh,00ah	;0699

; 490 A$=INKEY$:IFA$=""THEN480
;     Espera una tecla
	defb 034h,039h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03dh,022h,022h,054h,048h,045h	;069b
	defb 04eh,034h,038h,030h,00dh,00ah	;06b3

; 500 IFA$="1"THENS0=0:GOTO710
;     1: desde el nivel 1
	defb 035h,030h,030h,020h,049h,046h,041h,024h,03dh,022h,031h,022h,054h,048h,045h,04eh,053h,030h,03dh,030h,03ah,047h,04fh,054h	;06b9
	defb 04fh,037h,031h,030h,00dh,00ah	;06d1

; 510 IFA$="2"THENS0=4:GOTO710
;     2: desde el nivel 5
	defb 035h,031h,030h,020h,049h,046h,041h,024h,03dh,022h,032h,022h,054h,048h,045h,04eh,053h,030h,03dh,034h,03ah,047h,04fh,054h	;06d7
	defb 04fh,037h,031h,030h,00dh,00ah	;06ef

; 520 IFA$="3"THENS0=16:GOTO710
;     3: desde el nivel 17
	defb 035h,032h,030h,020h,049h,046h,041h,024h,03dh,022h,033h,022h,054h,048h,045h,04eh,053h,030h,03dh,031h,036h,03ah,047h,04fh	;06f5
	defb 054h,04fh,037h,031h,030h,00dh,00ah	;070d

; 530 IFA$="7"THENDEMO=1:RETURN
;     7: otra vez la demostracion
	defb 035h,033h,030h,020h,049h,046h,041h,024h,03dh,022h,037h,022h,054h,048h,045h,04eh,044h,045h,04dh,04fh,03dh,031h,03ah,052h	;0714
	defb 045h,054h,055h,052h,04eh,00dh,00ah	;072c

; 540 IFA$="4"THEN620
;     4: la velocidad
	defb 035h,034h,030h,020h,049h,046h,041h,024h,03dh,022h,034h,022h,054h,048h,045h,04eh,036h,032h,030h,00dh,00ah	;0733

; 550 IFA$="5"ORA$="6"THEN570
;     5 y 6: las hojas de ayuda
	defb 035h,035h,030h,020h,049h,046h,041h,024h,03dh,022h,035h,022h,04fh,052h,041h,024h,03dh,022h,036h,022h,054h,048h,045h,04eh	;0748
	defb 035h,037h,030h,00dh,00ah	;0760

; 560 GOTO470
;     Con cualquier otra, a esperar
	defb 035h,036h,030h,020h,047h,04fh,054h,04fh,034h,037h,030h,00dh,00ah	;0765

; 570 IFA$="5"THENDEFUSR=&HEE85:A=USR(0)
;     5: las teclas
	defb 035h,037h,030h,020h,049h,046h,041h,024h,03dh,022h,035h,022h,054h,048h,045h,04eh,044h,045h,046h,055h,053h,052h,03dh,026h	;0772
	defb 048h,045h,045h,038h,035h,03ah,041h,03dh,055h,053h,052h,028h,030h,029h,00dh,00ah	;078a

; 580 IFA$="6"THENDEFUSR=&HEE8A:A=USR(0)
;     6: los puntos
	defb 035h,038h,030h,020h,049h,046h,041h,024h,03dh,022h,036h,022h,054h,048h,045h,04eh,044h,045h,046h,055h,053h,052h,03dh,026h	;079a
	defb 048h,045h,045h,038h,041h,03ah,041h,03dh,055h,053h,052h,028h,030h,029h,00dh,00ah	;07b2

; 590 A$=INKEY$:IFA$<>""THEN590
;     Espera a que se suelte
	defb 035h,039h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03ch,03eh,022h,022h,054h,048h	;07c2
	defb 045h,04eh,035h,039h,030h,00dh,00ah	;07da

; 600 A$=INKEY$:IFA$=""THEN600
;     Y a que se pulse otra
	defb 036h,030h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03dh,022h,022h,054h,048h,045h	;07e1
	defb 04eh,036h,030h,030h,00dh,00ah	;07f9

; 610 GOTO430
;     Vuelve al menu
	defb 036h,031h,030h,020h,047h,04fh,054h,04fh,034h,033h,030h,00dh,00ah	;07ff

; 620 BEEP:FORI=0TO10:VPOKE&H1A6B+I,PEEK(&HD7A0+I):NEXT
;     Escribe HIT 1-3 KEY, que esta en 0xD7A0
	defb 036h,032h,030h,020h,042h,045h,045h,050h,03ah,046h,04fh,052h,049h,03dh,030h,054h,04fh,031h,030h,03ah,056h,050h,04fh,04bh	;080c
	defb 045h,026h,048h,031h,041h,036h,042h,02bh,049h,02ch,050h,045h,045h,04bh,028h,026h,048h,044h,037h,041h,030h,02bh,049h,029h	;0824
	defb 03ah,04eh,045h,058h,054h,00dh,00ah	;083c

; 630 A$=INKEY$:IFA$<>""THEN630
;     Espera a que se suelte
	defb 036h,033h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03ch,03eh,022h,022h,054h,048h	;0843
	defb 045h,04eh,036h,033h,030h,00dh,00ah	;085b

; 640 A$=INKEY$:IFA$=""THEN640
;     Y a que se pulse
	defb 036h,034h,030h,020h,041h,024h,03dh,049h,04eh,04bh,045h,059h,024h,03ah,049h,046h,041h,024h,03dh,022h,022h,054h,048h,045h	;0862
	defb 04eh,036h,034h,030h,00dh,00ah	;087a

; 650 BEEP
;     Pitido
	defb 036h,035h,030h,020h,042h,045h,045h,050h,00dh,00ah	;0880

; 660 IFA$="1"THENSD=1:SP=25:GOTO700
;     Velocidad 1, la mas rapida: pausa de 25
	defb 036h,036h,030h,020h,049h,046h,041h,024h,03dh,022h,031h,022h,054h,048h,045h,04eh,053h,044h,03dh,031h,03ah,053h,050h,03dh	;088a
	defb 032h,035h,03ah,047h,04fh,054h,04fh,037h,030h,030h,00dh,00ah	;08a2

; 670 IFA$="2"THENSD=2:SP=35:GOTO700
;     Velocidad 2: 35
	defb 036h,037h,030h,020h,049h,046h,041h,024h,03dh,022h,032h,022h,054h,048h,045h,04eh,053h,044h,03dh,032h,03ah,053h,050h,03dh	;08ae
	defb 033h,035h,03ah,047h,04fh,054h,04fh,037h,030h,030h,00dh,00ah	;08c6

; 680 IFA$="3"THENSD=3:SP=50:GOTO700
;     Velocidad 3, la mas lenta: 50
	defb 036h,038h,030h,020h,049h,046h,041h,024h,03dh,022h,033h,022h,054h,048h,045h,04eh,053h,044h,03dh,033h,03ah,053h,050h,03dh	;08d2
	defb 035h,030h,03ah,047h,04fh,054h,04fh,037h,030h,030h,00dh,00ah	;08ea

; 690 GOTO630
;     Con otra tecla, a esperar
	defb 036h,039h,030h,020h,047h,04fh,054h,04fh,036h,033h,030h,00dh,00ah	;08f6

; 700 AD=&HF0DE:POKEAD,SP:POKEAD+1,SD:GOTO460
;     La guarda y vuelve al menu
	defb 037h,030h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,044h,045h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,053h,050h,03ah	;0903
	defb 050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,053h,044h,03ah,047h,04fh,054h,04fh,034h,036h,030h,00dh,00ah	;091b

; ===== EMPEZAR LA PARTIDA =====

; 710 BEEP:POKE&HF03E,S0
;     EMPIEZA LA PARTIDA. El nivel anterior al elegido; la 1090 suma uno
	defb 037h,031h,030h,020h,042h,045h,045h,050h,03ah,050h,04fh,04bh,045h,026h,048h,046h,030h,033h,045h,02ch,053h,030h,00dh,00ah	;0930

; 720 AD=&HF03A:POKEAD,0:POKEAD+1,0:DEFUSR=&HDB00:A=USR(0):A=USR(3)
;     Los puntos a cero. El USR(3) vuelve a llamar a lo mismo: seguramente queria ser USR3(0), que los pinta
	defb 037h,032h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,033h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,030h,03ah,050h	;0948
	defb 04fh,04bh,045h,041h,044h,02bh,031h,02ch,030h,03ah,044h,045h,046h,055h,053h,052h,03dh,026h,048h,044h,042h,030h,030h,03ah	;0960
	defb 041h,03dh,055h,053h,052h,028h,030h,029h,03ah,041h,03dh,055h,053h,052h,028h,033h,029h,00dh,00ah	;0978

; 730 POKE&HF03F,M
;     Dos hombres; la 1150 suma otro
	defb 037h,033h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,030h,033h,046h,02ch,04dh,00dh,00ah	;098b

; 740 POKE&HF2DF,PO
;     Cinco bombas; la 1100 suma otras cinco
	defb 037h,034h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,032h,044h,046h,02ch,050h,04fh,00dh,00ah	;099d

; 750 A=USR7(0):A=USR8(0)
;     Las escribe
	defb 037h,035h,030h,020h,041h,03dh,055h,053h,052h,037h,028h,030h,029h,03ah,041h,03dh,055h,053h,052h,038h,028h,030h,029h,00dh	;09b0
	defb 00ah	;09c8

; 760 RETURN
;     Vuelve
	defb 037h,036h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;09c9

; ===== PREPARAR LA DEMOSTRACION =====

; 770 GOSUB300
;     PREPARA UNA PARTE DE LA DEMOSTRACION
	defb 037h,037h,030h,020h,047h,04fh,053h,055h,042h,033h,030h,030h,00dh,00ah	;09d5

; 780 AD=&HF01B:POKEAD,0:POKEAD+1,0:POKEAD+2,0:POKEAD+3,&HD8
;     El reloj a cero y el azar, a leer hacia atras desde 0xD800
	defb 037h,038h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,031h,042h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,030h,03ah,050h	;09e3
	defb 04fh,04bh,045h,041h,044h,02bh,031h,02ch,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h,02ch,030h,03ah,050h,04fh,04bh	;09fb
	defb 045h,041h,044h,02bh,033h,02ch,026h,048h,044h,038h,00dh,00ah	;0a13

; 790 AD=&HF0DE:POKEAD,SP:POKEAD+1,SD
;     La velocidad elegida
	defb 037h,039h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,044h,045h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,053h,050h,03ah	;0a1f
	defb 050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,053h,044h,00dh,00ah	;0a37

; 800 POKE&HF03E,1:POKE&HF0DA,&HFF
;     Nivel 1 y 0xFF como mando: juega el guion
	defb 038h,030h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,030h,033h,045h,02ch,031h,03ah,050h,04fh,04bh,045h,026h,048h,046h	;0a44
	defb 030h,044h,041h,02ch,026h,048h,046h,046h,00dh,00ah	;0a5c

; 810 RETURN
;     Vuelve
	defb 038h,031h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;0a66

; ===== SUBIR DE NIVEL =====

; 820 POKE&HF27A,0:POKE&HF29C,0
;     SUBIR DE NIVEL. Quita la bomba y la explosion
	defb 038h,032h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,032h,037h,041h,02ch,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h	;0a72
	defb 032h,039h,043h,02ch,030h,00dh,00ah	;0a8a

; 830 SOUND0,0:SOUND1,0:SOUND7,62:SOUND8,10
;     Un tono en el canal A
	defb 038h,033h,030h,020h,053h,04fh,055h,04eh,044h,030h,02ch,030h,03ah,053h,04fh,055h,04eh,044h,031h,02ch,030h,03ah,053h,04fh	;0a91
	defb 055h,04eh,044h,037h,02ch,036h,032h,03ah,053h,04fh,055h,04eh,044h,038h,02ch,031h,030h,00dh,00ah	;0aa9

; 840 DEFUSR=&HEE30:A=USR(0)
;     Si esta Dramin, lo repinta con su primer dibujo; y baja la pantalla una fila
	defb 038h,034h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,045h,045h,033h,030h,03ah,041h,03dh,055h,053h,052h,028h	;0abc
	defb 030h,029h,00dh,00ah	;0ad4

; 850 DEFUSR=&HEE3F:FORI=0TO20:A=USR(0):SOUND0,I*8+80:FORJ=0TO50:NEXTJ,I:SOUND7,63
;     Y otras 21, con el tono cada vez mas grave; despues, silencio
	defb 038h,035h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,045h,045h,033h,046h,03ah,046h,04fh,052h,049h,03dh,030h	;0ad8
	defb 054h,04fh,032h,030h,03ah,041h,03dh,055h,053h,052h,028h,030h,029h,03ah,053h,04fh,055h,04eh,044h,030h,02ch,049h,02ah,038h	;0af0
	defb 02bh,038h,030h,03ah,046h,04fh,052h,04ah,03dh,030h,054h,04fh,035h,030h,03ah,04eh,045h,058h,054h,04ah,02ch,049h,03ah,053h	;0b08
	defb 04fh,055h,04eh,044h,037h,02ch,036h,033h,00dh,00ah	;0b20

; 860 RETURN
;     Vuelve
	defb 038h,036h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;0b2a

; ===== PONER EL NIVEL =====

; 870 AD=&HF01A:POKEAD,0:POKEAD+1,0:POKEAD+3,0:POKEAD+5,1
;     TODOS A SU SITIO. Sin nada que contar al BASIC y el reloj a cero
	defb 038h,037h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,031h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,030h,03ah,050h	;0b36
	defb 04fh,04bh,045h,041h,044h,02bh,031h,02ch,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,033h,02ch,030h,03ah,050h,04fh,04bh	;0b4e
	defb 045h,041h,044h,02bh,035h,02ch,031h,00dh,00ah	;0b66

; 880 POKE&HF11C,0:POKE&HF13D,0:POKE&HF15E,0:POKE&HF21C,0:POKE&HF23C,0
;     Fuera la bola de fuego, el huevo, el charco, el globo y el primer Flatter
	defb 038h,038h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,031h,031h,043h,02ch,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h	;0b6f
	defb 031h,033h,044h,02ch,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h,031h,035h,045h,02ch,030h,03ah,050h,04fh,04bh,045h,026h	;0b87
	defb 048h,046h,032h,031h,043h,02ch,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h,032h,033h,043h,02ch,030h,00dh,00ah	;0b9f

; 890 POKE&HF25C,0:POKE&HF2BC,0:POKE&HF27C,0:POKE&HF29B,&HF2
;     Ni el segundo, ni el hombre, ni la bomba
	defb 038h,039h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,032h,035h,043h,02ch,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h	;0bb5
	defb 032h,042h,043h,02ch,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h,032h,037h,043h,02ch,030h,03ah,050h,04fh,04bh,045h,026h	;0bcd
	defb 048h,046h,032h,039h,042h,02ch,026h,048h,046h,032h,00dh,00ah	;0be5

; 900 AD=&HF1DA:POKEAD,&HD6:POKEAD+1,&HF0:POKEAD+2,&H70:POKEAD+3,1
;     El primer Bokepin, arriba a la derecha (0xF0D6)
	defb 039h,030h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,044h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h,044h	;0bf1
	defb 036h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,046h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h	;0c09
	defb 02ch,026h,048h,037h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,033h,02ch,031h,00dh,00ah	;0c21

; 910 POKEAD+4,255:POKEAD+5,0
;     Cuando muera tardara 255 pasos en volver
	defb 039h,031h,030h,020h,050h,04fh,04bh,045h,041h,044h,02bh,034h,02ch,032h,035h,035h,03ah,050h,04fh,04bh,045h,041h,044h,02bh	;0c33
	defb 035h,02ch,030h,00dh,00ah	;0c4b

; 920 AD=&HF1FA:POKEAD,&HC2:POKEAD+1,&HF0:POKEAD+2,&H70:POKEAD+3,1
;     El segundo, arriba a la izquierda (0xF0C2)
	defb 039h,032h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,046h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h,043h	;0c50
	defb 032h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,046h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h	;0c68
	defb 02ch,026h,048h,037h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,033h,02ch,031h,00dh,00ah	;0c80

; 930 POKEAD+4,255:POKEAD+5,0
;     Lo mismo
	defb 039h,033h,030h,020h,050h,04fh,04bh,045h,041h,044h,02bh,034h,02ch,032h,035h,035h,03ah,050h,04fh,04bh,045h,041h,044h,02bh	;0c92
	defb 035h,02ch,030h,00dh,00ah	;0caa

; 940 RETURN
;     Vuelve
	defb 039h,034h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;0caf

; 950 A=USR5(0)
;     PONER EL NIVEL. Limpia la pantalla
	defb 039h,035h,030h,020h,041h,03dh,055h,053h,052h,035h,028h,030h,029h,00dh,00ah	;0cbb

; 960 GOSUB870:A=USR9(0)
;     Todos a su sitio y el tablero vacio
	defb 039h,036h,030h,020h,047h,04fh,053h,055h,042h,038h,037h,030h,03ah,041h,03dh,055h,053h,052h,039h,028h,030h,029h,00dh,00ah	;0cca

; 970 S=PEEK(&HF03E)
;     El numero de nivel
	defb 039h,037h,030h,020h,053h,03dh,050h,045h,045h,04bh,028h,026h,048h,046h,030h,033h,045h,029h,00dh,00ah	;0ce2

; 980 IFSE=0THEN 1010
;     Si es el mismo de antes, Dramin se queda como estaba
	defb 039h,038h,030h,020h,049h,046h,053h,045h,03dh,030h,054h,048h,045h,04eh,020h,031h,030h,031h,030h,00dh,00ah	;0cf6

; 990 AD=&HF17A:SS=(S-1)AND4:IFSS=0THENPOKEAD+2,0:GOTO1010
;     Dramin no sale en los niveles 1 a 4 de cada ocho
	defb 039h,039h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,037h,041h,03ah,053h,053h,03dh,028h,053h,02dh,031h,029h,041h,04eh	;0d0b
	defb 044h,034h,03ah,049h,046h,053h,053h,03dh,030h,054h,048h,045h,04eh,050h,04fh,04bh,045h,041h,044h,02bh,032h,02ch,030h,03ah	;0d23
	defb 047h,04fh,054h,04fh,031h,030h,031h,030h,00dh,00ah	;0d3b

; 1000 POKEAD,&H6C:POKEAD+1,&HF0:POKEAD+2,&H50:POKEAD+3,0
;     Y en los otros cuatro, si
	defb 031h,030h,030h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h,036h,043h,03ah,050h,04fh,04bh,045h,041h,044h,02bh	;0d45
	defb 031h,02ch,026h,048h,046h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h,02ch,026h,048h,035h,030h,03ah,050h,04fh,04bh	;0d5d
	defb 045h,041h,044h,02bh,033h,02ch,030h,00dh,00ah	;0d75

; 1010 AD=&HF1BA:POKEAD+2,0:POKEAD+4,255:POKEAD+5,0
;     Gyolon, dentro de 255 pasos
	defb 031h,030h,031h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,042h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,032h,02ch	;0d7e
	defb 030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,034h,02ch,032h,035h,035h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,035h,02ch	;0d96
	defb 030h,00dh,00ah	;0dae

; 1020 AD=&HF23E:POKEAD,160:POKEAD+1,0
;     El primer Flatter, dentro de 160 pasos
	defb 031h,030h,032h,030h,020h,041h,044h,03dh,026h,048h,046h,032h,033h,045h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,031h,036h	;0db1
	defb 030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,030h,00dh,00ah	;0dc9

; 1030 AD=&HF25E:POKEAD,240:POKEAD+1,0
;     El segundo, dentro de 240
	defb 031h,030h,033h,030h,020h,041h,044h,03dh,026h,048h,046h,032h,035h,045h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,032h,034h	;0dd7
	defb 030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,030h,00dh,00ah	;0def

; 1040 POKE&HF0FF,80:POKE&HF11C,0
;     La primera bola de fuego, a la cuenta de 80
	defb 031h,030h,034h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,030h,046h,046h,02ch,038h,030h,03ah,050h,04fh,04bh,045h,026h	;0dfd
	defb 048h,046h,031h,031h,043h,02ch,030h,00dh,00ah	;0e15

; 1050 DEFUSR=&HEDAD:A=USR(0)
;     Pinta los hombres de reserva
	defb 031h,030h,035h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,045h,044h,041h,044h,03ah,041h,03dh,055h,053h,052h	;0e1e
	defb 028h,030h,029h,00dh,00ah	;0e36

; 1060 SE=0
;     El nivel ya no es nuevo
	defb 031h,030h,036h,030h,020h,053h,045h,03dh,030h,00dh,00ah	;0e3b

; 1070 RETURN
;     Vuelve
	defb 031h,030h,037h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;0e46

; ===== EL NIVEL SIGUIENTE =====

; 1080 BEEP
;     PASAR DE NIVEL
	defb 031h,030h,038h,030h,020h,042h,045h,045h,050h,00dh,00ah	;0e53

; 1090 DEFUSR=&HDB6F:A=USR(0):A=USR4(0)
;     Suma uno y lo escribe
	defb 031h,030h,039h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,044h,042h,036h,046h,03ah,041h,03dh,055h,053h,052h	;0e5e
	defb 028h,030h,029h,03ah,041h,03dh,055h,053h,052h,034h,028h,030h,029h,00dh,00ah	;0e76

; 1100 AD=&HF2DF:D=PEEK(AD)+PO:IFD>99THEND=99
;     Cinco bombas mas, hasta 99
	defb 031h,031h,030h,030h,020h,041h,044h,03dh,026h,048h,046h,032h,044h,046h,03ah,044h,03dh,050h,045h,045h,04bh,028h,041h,044h	;0e85
	defb 029h,02bh,050h,04fh,03ah,049h,046h,044h,03eh,039h,039h,054h,048h,045h,04eh,044h,03dh,039h,039h,00dh,00ah	;0e9d

; 1110 POKEAD,D
;     Las guarda
	defb 031h,031h,031h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,044h,00dh,00ah	;0eb2

; 1120 DEFUSR=&HDB8A:A=USR(0):A=USR7(0)
;     Saca sus cifras, dos veces: la segunda debia ser USR8, que las pinta
	defb 031h,031h,032h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,044h,042h,038h,041h,03ah,041h,03dh,055h,053h,052h	;0ec1
	defb 028h,030h,029h,03ah,041h,03dh,055h,053h,052h,037h,028h,030h,029h,00dh,00ah	;0ed9

; 1130 S=PEEK(&HF03E):T=&HF1:IF((S-1)AND8)=8THENT=&HF2
;     Los ladrillos del techo: de un golpe, o de dos en los niveles 9 a 16 de cada dieciseis
	defb 031h,031h,033h,030h,020h,053h,03dh,050h,045h,045h,04bh,028h,026h,048h,046h,030h,033h,045h,029h,03ah,054h,03dh,026h,048h	;0ee8
	defb 046h,031h,03ah,049h,046h,028h,028h,053h,02dh,031h,029h,041h,04eh,044h,038h,029h,03dh,038h,054h,048h,045h,04eh,054h,03dh	;0f00
	defb 026h,048h,046h,032h,00dh,00ah	;0f18

; 1140 AD=&HF021:FORI=0TO23:POKEAD+I,T:NEXT
;     Veinticuatro
	defb 031h,031h,034h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,032h,031h,03ah,046h,04fh,052h,049h,03dh,030h,054h,04fh,032h	;0f1e
	defb 033h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,049h,02ch,054h,03ah,04eh,045h,058h,054h,00dh,00ah	;0f36

; 1150 AD=&HF03F:MET=PEEK(AD)+1:IFMET>4THENMET=4
;     Un hombre mas, hasta cuatro
	defb 031h,031h,035h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,033h,046h,03ah,04dh,045h,054h,03dh,050h,045h,045h,04bh,028h	;0f49
	defb 041h,044h,029h,02bh,031h,03ah,049h,046h,04dh,045h,054h,03eh,034h,054h,048h,045h,04eh,04dh,045h,054h,03dh,034h,00dh,00ah	;0f61

; 1160 POKEAD,MET
;     Los guarda
	defb 031h,031h,036h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,04dh,045h,054h,00dh,00ah	;0f79

; 1170 SE=1
;     Nivel nuevo
	defb 031h,031h,037h,030h,020h,053h,045h,03dh,031h,00dh,00ah	;0f8a

; 1180 RETURN
;     Vuelve
	defb 031h,031h,038h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;0f95

; ===== UN HOMBRE MENOS =====

; 1190 SOUND13,14:SOUND12,2:SOUND9,16:SOUND7,56:SOUND3,2
;     UN HOMBRE MENOS. El sonido, en el canal B
	defb 031h,031h,039h,030h,020h,053h,04fh,055h,04eh,044h,031h,033h,02ch,031h,034h,03ah,053h,04fh,055h,04eh,044h,031h,032h,02ch	;0fa2
	defb 032h,03ah,053h,04fh,055h,04eh,044h,039h,02ch,031h,036h,03ah,053h,04fh,055h,04eh,044h,037h,02ch,035h,036h,03ah,053h,04fh	;0fba
	defb 055h,04eh,044h,033h,02ch,032h,00dh,00ah	;0fd2

; 1200 FORI=0TO255STEP2:SOUND2,I:NEXT:FORI=0TO300:NEXT:SOUND9,0
;     Cada vez mas grave, y una pausa
	defb 031h,032h,030h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,032h,035h,035h,053h,054h,045h,050h,032h,03ah,053h,04fh	;0fda
	defb 055h,04eh,044h,032h,02ch,049h,03ah,04eh,045h,058h,054h,03ah,046h,04fh,052h,049h,03dh,030h,054h,04fh,033h,030h,030h,03ah	;0ff2
	defb 04eh,045h,058h,054h,03ah,053h,04fh,055h,04eh,044h,039h,02ch,030h,00dh,00ah	;100a

; 1210 AD=&HF03F:MET=PEEK(AD)
;     Los hombres
	defb 031h,032h,031h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,033h,046h,03ah,04dh,045h,054h,03dh,050h,045h,045h,04bh,028h	;1019
	defb 041h,044h,029h,00dh,00ah	;1031

; 1220 MET=MET-1:POKEAD,MET
;     Uno menos
	defb 031h,032h,032h,030h,020h,04dh,045h,054h,03dh,04dh,045h,054h,02dh,031h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,04dh,045h	;1036
	defb 054h,00dh,00ah	;104e

; 1230 IFMETTHEN1310
;     Si quedan, ya esta
	defb 031h,032h,033h,030h,020h,049h,046h,04dh,045h,054h,054h,048h,045h,04eh,031h,033h,031h,030h,00dh,00ah	;1051

; ===== FINAL DE PARTIDA =====

; 1240 SOUND7,56:SOUND8,10:SOUND9,8:SOUND10,6:SOUND0,1:SOUND2,2:SOUND4,4
;     FINAL DE PARTIDA. Los tres canales
	defb 031h,032h,034h,030h,020h,053h,04fh,055h,04eh,044h,037h,02ch,035h,036h,03ah,053h,04fh,055h,04eh,044h,038h,02ch,031h,030h	;1065
	defb 03ah,053h,04fh,055h,04eh,044h,039h,02ch,038h,03ah,053h,04fh,055h,04eh,044h,031h,030h,02ch,036h,03ah,053h,04fh,055h,04eh	;107d
	defb 044h,030h,02ch,031h,03ah,053h,04fh,055h,04eh,044h,032h,02ch,032h,03ah,053h,04fh,055h,04eh,044h,034h,02ch,034h,00dh,00ah	;1095

; 1250 FORI=0TO30STEP2:SOUND1,I:SOUND3,I+3:SOUND5,I+5
;     Ocho barridos, cada vez mas graves, y otra vez los ocho: I llega a 30 y el registro solo tiene 4 bits
	defb 031h,032h,035h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,033h,030h,053h,054h,045h,050h,032h,03ah,053h,04fh,055h	;10ad
	defb 04eh,044h,031h,02ch,049h,03ah,053h,04fh,055h,04eh,044h,033h,02ch,049h,02bh,033h,03ah,053h,04fh,055h,04eh,044h,035h,02ch	;10c5
	defb 049h,02bh,035h,00dh,00ah	;10dd

; 1260 FORJ=255TO0STEP-20:SOUND0,J:SOUND2,J:SOUND4,J
;     Cada uno, de grave a agudo
	defb 031h,032h,036h,030h,020h,046h,04fh,052h,04ah,03dh,032h,035h,035h,054h,04fh,030h,053h,054h,045h,050h,02dh,032h,030h,03ah	;10e2
	defb 053h,04fh,055h,04eh,044h,030h,02ch,04ah,03ah,053h,04fh,055h,04eh,044h,032h,02ch,04ah,03ah,053h,04fh,055h,04eh,044h,034h	;10fa
	defb 02ch,04ah,00dh,00ah	;1112

; 1270 FORK=0TO9:NEXTK,J,I
;     Al compas de esta pausa
	defb 031h,032h,037h,030h,020h,046h,04fh,052h,04bh,03dh,030h,054h,04fh,039h,03ah,04eh,045h,058h,054h,04bh,02ch,04ah,02ch,049h	;1116
	defb 00dh,00ah	;112e

; 1280 DEFUSR=&HED7C:A=USR(0):A=USR2(0)
;     Los enemigos ponen la cara del final; apunta el record
	defb 031h,032h,038h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,045h,044h,037h,043h,03ah,041h,03dh,055h,053h,052h	;1130
	defb 028h,030h,029h,03ah,041h,03dh,055h,053h,052h,032h,028h,030h,029h,00dh,00ah	;1148

; 1290 SOUND1,4:SOUND3,5:SOUND5,6
;     Un acorde grave
	defb 031h,032h,039h,030h,020h,053h,04fh,055h,04eh,044h,031h,02ch,034h,03ah,053h,04fh,055h,04eh,044h,033h,02ch,035h,03ah,053h	;1157
	defb 04fh,055h,04eh,044h,035h,02ch,036h,00dh,00ah	;116f

; 1300 FORI=0TO1500:NEXT:SOUND7,63
;     Lo deja sonar y calla
	defb 031h,033h,030h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,031h,035h,030h,030h,03ah,04eh,045h,058h,054h,03ah,053h	;1178
	defb 04fh,055h,04eh,044h,037h,02ch,036h,033h,00dh,00ah	;1190

; 1310 BEEP:RETURN
;     Pitido y vuelve
	defb 031h,033h,031h,030h,020h,042h,045h,045h,050h,03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	;119a

; ===== NICE PLAY! =====

; 1320 S=PEEK(&HF03E):IFS<4THENRETURN
;     CADA CUATRO NIVELES. En los tres primeros, nada
	defb 031h,033h,032h,030h,020h,053h,03dh,050h,045h,045h,04bh,028h,026h,048h,046h,030h,033h,045h,029h,03ah,049h,046h,053h,03ch	;11ac
	defb 034h,054h,048h,045h,04eh,052h,045h,054h,055h,052h,04eh,00dh,00ah	;11c4

; 1330 IF((S-1)AND3)<>0THEN RETURN
;     Solo al pasar el 4, el 8, el 12...
	defb 031h,033h,033h,030h,020h,049h,046h,028h,028h,053h,02dh,031h,029h,041h,04eh,044h,033h,029h,03ch,03eh,030h,054h,048h,045h	;11d1
	defb 04eh,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;11e9

; 1340 GOSUB820
;     Baja la pantalla
	defb 031h,033h,034h,030h,020h,047h,04fh,053h,055h,042h,038h,032h,030h,00dh,00ah	;11f3

; 1350 AD=&HF09C:AS=&HF0BB
;     Donde se apuntan el sitio y el dibujo
	defb 031h,033h,035h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,039h,043h,03ah,041h,053h,03dh,026h,048h,046h,030h,042h,042h	;1202
	defb 00dh,00ah	;121a

; 1360 POKEAD+1,&H18:POKEAS,&HD8
;     Arriba, el corazon (0xD8)
	defb 031h,033h,036h,030h,020h,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,031h,038h,03ah,050h,04fh,04bh,045h,041h	;121c
	defb 053h,02ch,026h,048h,044h,038h,00dh,00ah	;1234

; 1370 FORI=0TO11:FORJ=1TO3
;     Doce columnas de tres
	defb 031h,033h,037h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,031h,031h,03ah,046h,04fh,052h,04ah,03dh,031h,054h,04fh	;123c
	defb 033h,00dh,00ah	;1254

; 1380 POKEAD,I*2+1+J*&H40
;     En las filas 2, 4 y 6
	defb 031h,033h,038h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,049h,02ah,032h,02bh,031h,02bh,04ah,02ah,026h,048h,034h,030h	;1257
	defb 00dh,00ah	;126f

; 1390 A=USR6(0)
;     Lo pinta
	defb 031h,033h,039h,030h,020h,041h,03dh,055h,053h,052h,036h,028h,030h,029h,00dh,00ah	;1271

; 1400 BEEP:NEXTJ,I
;     Con un pitido cada uno
	defb 031h,034h,030h,030h,020h,042h,045h,045h,050h,03ah,04eh,045h,058h,054h,04ah,02ch,049h,00dh,00ah	;1281

; 1410 POKEAD+1,&H1A:POKEAS,&HDC
;     Abajo, la flor (0xDC)
	defb 031h,034h,031h,030h,020h,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,031h,041h,03ah,050h,04fh,04bh,045h,041h	;1294
	defb 053h,02ch,026h,048h,044h,043h,00dh,00ah	;12ac

; 1420 FORI=0TO11:FORJ=0TO2
;     Otras doce columnas de tres
	defb 031h,034h,032h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,031h,031h,03ah,046h,04fh,052h,04ah,03dh,030h,054h,04fh	;12b4
	defb 032h,00dh,00ah	;12cc

; 1430 POKEAD,I*2+1+J*&H40+&H20
;     En las filas 17, 19 y 21
	defb 031h,034h,033h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,049h,02ah,032h,02bh,031h,02bh,04ah,02ah,026h,048h,034h,030h	;12cf
	defb 02bh,026h,048h,032h,030h,00dh,00ah	;12e7

; 1440 A=USR6(0)
;     La pinta
	defb 031h,034h,034h,030h,020h,041h,03dh,055h,053h,052h,036h,028h,030h,029h,00dh,00ah	;12ee

; 1450 BEEP:NEXTJ,I
;     Con su pitido
	defb 031h,034h,035h,030h,020h,042h,045h,045h,050h,03ah,04eh,045h,058h,054h,04ah,02ch,049h,00dh,00ah	;12fe

; 1460 POKEAD,&HCC:POKEAD+1,&H19:POKEAS,0:A=USR6(0)
;     El hombre, en medio
	defb 031h,034h,036h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h,043h,043h,03ah,050h,04fh,04bh,045h,041h,044h,02bh	;1311
	defb 031h,02ch,026h,048h,031h,039h,03ah,050h,04fh,04bh,045h,041h,053h,02ch,030h,03ah,041h,03dh,055h,053h,052h,036h,028h,030h	;1329
	defb 029h,00dh,00ah	;1341

; 1470 FORI=0TO9:VPOKE&H1948+I,PEEK(&HD7B0+I):NEXT
;     Escribe NICE PLAY!, que esta en 0xD7B0
	defb 031h,034h,037h,030h,020h,046h,04fh,052h,049h,03dh,030h,054h,04fh,039h,03ah,056h,050h,04fh,04bh,045h,026h,048h,031h,039h	;1344
	defb 034h,038h,02bh,049h,02ch,050h,045h,045h,04bh,028h,026h,048h,044h,037h,042h,030h,02bh,049h,029h,03ah,04eh,045h,058h,054h	;135c
	defb 00dh,00ah	;1374

; 1480 M1$="CEGECEGE":M2$="DFAFDFAF":M3$="O5"+M2$:M4$="O5"+M1$
;     La musica
	defb 031h,034h,038h,030h,020h,04dh,031h,024h,03dh,022h,043h,045h,047h,045h,043h,045h,047h,045h,022h,03ah,04dh,032h,024h,03dh	;1376
	defb 022h,044h,046h,041h,046h,044h,046h,041h,046h,022h,03ah,04dh,033h,024h,03dh,022h,04fh,035h,022h,02bh,04dh,032h,024h,03ah	;138e
	defb 04dh,034h,024h,03dh,022h,04fh,035h,022h,02bh,04dh,031h,024h,00dh,00ah	;13a6

; 1490 M5$="O2CRGRCRGR":M6$="CCCCCCCC":M7$="O2"+M6$:M8$="O3"+M6$:M9$="O6"+M6$
;     El bajo y el final
	defb 031h,034h,039h,030h,020h,04dh,035h,024h,03dh,022h,04fh,032h,043h,052h,047h,052h,043h,052h,047h,052h,022h,03ah,04dh,036h	;13b4
	defb 024h,03dh,022h,043h,043h,043h,043h,043h,043h,043h,043h,022h,03ah,04dh,037h,024h,03dh,022h,04fh,032h,022h,02bh,04dh,036h	;13cc
	defb 024h,03ah,04dh,038h,024h,03dh,022h,04fh,033h,022h,02bh,04dh,036h,024h,03ah,04dh,039h,024h,03dh,022h,04fh,036h,022h,02bh	;13e4
	defb 04dh,036h,024h,00dh,00ah	;13fc

; 1500 PLAY"O3"+M1$:PLAYM2$,M3$:PLAYM1$,M4$,M5$:PLAYM7$,M8$,M9$
;     Los cuatro compases: una voz, dos, tres y tres
	defb 031h,035h,030h,030h,020h,050h,04ch,041h,059h,022h,04fh,033h,022h,02bh,04dh,031h,024h,03ah,050h,04ch,041h,059h,04dh,032h	;1401
	defb 024h,02ch,04dh,033h,024h,03ah,050h,04ch,041h,059h,04dh,031h,024h,02ch,04dh,034h,024h,02ch,04dh,035h,024h,03ah,050h,04ch	;1419
	defb 041h,059h,04dh,037h,024h,02ch,04dh,038h,024h,02ch,04dh,039h,024h,00dh,00ah	;1431

; 1510 IFPLAY(0)=-1THEN1510:FORI=0TO999:NEXT
;     Espera a que acabe, y un poco mas
	defb 031h,035h,031h,030h,020h,049h,046h,050h,04ch,041h,059h,028h,030h,029h,03dh,02dh,031h,054h,048h,045h,04eh,031h,035h,031h	;1440
	defb 030h,03ah,046h,04fh,052h,049h,03dh,030h,054h,04fh,039h,039h,039h,03ah,04eh,045h,058h,054h,00dh,00ah	;1458

; 1520 AD=&HF03F:MET=PEEK(AD):IFMET<3THEN MET=3
;     Si quedaban menos de tres hombres, se queda con tres
	defb 031h,035h,032h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,033h,046h,03ah,04dh,045h,054h,03dh,050h,045h,045h,04bh,028h	;146c
	defb 041h,044h,029h,03ah,049h,046h,04dh,045h,054h,03ch,033h,054h,048h,045h,04eh,020h,04dh,045h,054h,03dh,033h,00dh,00ah	;1484

; 1530 POKEAD,MET
;     Los guarda
	defb 031h,035h,033h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,04dh,045h,054h,00dh,00ah	;149b

; 1540 IF PEEK(&HF03B)>&HFDTHENGOTO80
;     Con 650.240 puntos o mas se acaba: vuelve al principio sin decir nada
	defb 031h,035h,034h,030h,020h,049h,046h,020h,050h,045h,045h,04bh,028h,026h,048h,046h,030h,033h,042h,029h,03eh,026h,048h,046h	;14ac
	defb 044h,054h,048h,045h,04eh,047h,04fh,054h,04fh,038h,030h,00dh,00ah	;14c4

; 1550 POKE&HF17C,0:RETURN
;     Quita a Dramin
	defb 031h,035h,035h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,031h,037h,043h,02ch,030h,03ah,052h,045h,054h,055h,052h,04eh	;14d1
	defb 00dh,00ah	;14e9

; ===== HA SALIDO =====

; 1560 AD=&HF09C:AS=&HF2BA:POKEAD,PEEK(AS)
;     HA SALIDO POR EL TECHO. Donde esta el hombre
	defb 031h,035h,036h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,039h,043h,03ah,041h,053h,03dh,026h,048h,046h,032h,042h,041h	;14eb
	defb 03ah,050h,04fh,04bh,045h,041h,044h,02ch,050h,045h,045h,04bh,028h,041h,053h,029h,00dh,00ah	;1503

; 1570 AD=&HF0BB:FORI=0TO2
;     Tres veces
	defb 031h,035h,037h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,042h,042h,03ah,046h,04fh,052h,049h,03dh,030h,054h,04fh,032h	;1515
	defb 00dh,00ah	;152d

; 1580 PLAY"L15O6CEG"
;     Do, mi, sol
	defb 031h,035h,038h,030h,020h,050h,04ch,041h,059h,022h,04ch,031h,035h,04fh,036h,043h,045h,047h,022h,00dh,00ah	;152f

; 1590 POKEAD,&HD8:A=USR6(0)
;     El hombre se cambia por un corazon
	defb 031h,035h,039h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h,044h,038h,03ah,041h,03dh,055h,053h,052h,036h,028h	;1544
	defb 030h,029h,00dh,00ah	;155c

; 1600 FORJ=0TO80:NEXT
;     Una pausa
	defb 031h,036h,030h,030h,020h,046h,04fh,052h,04ah,03dh,030h,054h,04fh,038h,030h,03ah,04eh,045h,058h,054h,00dh,00ah	;1560

; 1610 POKEAD,0:A=USR6(0)
;     Y otra vez el hombre
	defb 031h,036h,031h,030h,020h,050h,04fh,04bh,045h,041h,044h,02ch,030h,03ah,041h,03dh,055h,053h,052h,036h,028h,030h,029h,00dh	;1576
	defb 00ah	;158e

; 1620 FORJ=0TO80:NEXTJ,I:FORI=0TO800:NEXT
;     Otra pausa, y al acabar una mas larga
	defb 031h,036h,032h,030h,020h,046h,04fh,052h,04ah,03dh,030h,054h,04fh,038h,030h,03ah,04eh,045h,058h,054h,04ah,02ch,049h,03ah	;158f
	defb 046h,04fh,052h,049h,03dh,030h,054h,04fh,038h,030h,030h,03ah,04eh,045h,058h,054h,00dh,00ah	;15a7

; 1630 MET=PEEK(&HF03F):IFMET=0THENRETURN
;     En la demostracion no hay premio
	defb 031h,036h,033h,030h,020h,04dh,045h,054h,03dh,050h,045h,045h,04bh,028h,026h,048h,046h,030h,033h,046h,029h,03ah,049h,046h	;15b9
	defb 04dh,045h,054h,03dh,030h,054h,048h,045h,04eh,052h,045h,054h,055h,052h,04eh,00dh,00ah	;15d1

; 1640 MET=MET*2:FORI=1TOMET
;     Mil puntos por cada hombre, de quinientos en quinientos
	defb 031h,036h,034h,030h,020h,04dh,045h,054h,03dh,04dh,045h,054h,02ah,032h,03ah,046h,04fh,052h,049h,03dh,031h,054h,04fh,04dh	;15e2
	defb 045h,054h,00dh,00ah	;15fa

; 1650 BEEP:DEFUSR=&HDB14:A=USR(0):A=USR3(0)
;     Quinientos puntos y los escribe
	defb 031h,036h,035h,030h,020h,042h,045h,045h,050h,03ah,044h,045h,046h,055h,053h,052h,03dh,026h,048h,044h,042h,031h,034h,03ah	;15fe
	defb 041h,03dh,055h,053h,052h,028h,030h,029h,03ah,041h,03dh,055h,053h,052h,033h,028h,030h,029h,00dh,00ah	;1616

; 1660 FORJ=0TO20:NEXTJ,I
;     Una pausa
	defb 031h,036h,036h,030h,020h,046h,04fh,052h,04ah,03dh,030h,054h,04fh,032h,030h,03ah,04eh,045h,058h,054h,04ah,02ch,049h,00dh	;162a
	defb 00ah	;1642

; 1670 FORI=1TO20:BEEP
;     Y diez mil mas
	defb 031h,036h,037h,030h,020h,046h,04fh,052h,049h,03dh,031h,054h,04fh,032h,030h,03ah,042h,045h,045h,050h,00dh,00ah	;1643

; 1680 DEFUSR=&HDB14:A=USR(0):A=USR3(0)
;     Tambien de quinientos en quinientos
	defb 031h,036h,038h,030h,020h,044h,045h,046h,055h,053h,052h,03dh,026h,048h,044h,042h,031h,034h,03ah,041h,03dh,055h,053h,052h	;1659
	defb 028h,030h,029h,03ah,041h,03dh,055h,053h,052h,033h,028h,030h,029h,00dh,00ah	;1671

; 1690 FORJ=0TO20:NEXTJ,I
;     Una pausa
	defb 031h,036h,039h,030h,020h,046h,04fh,052h,04ah,03dh,030h,054h,04fh,032h,030h,03ah,04eh,045h,058h,054h,04ah,02ch,049h,00dh	;1680
	defb 00ah	;1698

; 1700 IFWA=1THENPOKE&HF03E,0:WA=0
;     No pasa nunca, porque nadie pone WA a 1: volvia al nivel 1
	defb 031h,037h,030h,030h,020h,049h,046h,057h,041h,03dh,031h,054h,048h,045h,04eh,050h,04fh,04bh,045h,026h,048h,046h,030h,033h	;1699
	defb 045h,02ch,030h,03ah,057h,041h,03dh,030h,00dh,00ah	;16b1

; 1710 RETURN
;     Vuelve
	defb 031h,037h,031h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;16bb

; ===== RENDIRSE =====

; 1720 AD=&HF0BB:POKEAD,4
;     RENDIRSE. El dibujo 4: el hombre con los ojos cerrados
	defb 031h,037h,032h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,042h,042h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,034h,00dh	;16c8
	defb 00ah	;16e0

; 1730 AD=&HF09C:AS=&HF2BA:POKEAD,PEEK(AS):POKEAD+1,PEEK(AS+1)-&HD8
;     En su sitio
	defb 031h,037h,033h,030h,020h,041h,044h,03dh,026h,048h,046h,030h,039h,043h,03ah,041h,053h,03dh,026h,048h,046h,032h,042h,041h	;16e1
	defb 03ah,050h,04fh,04bh,045h,041h,044h,02ch,050h,045h,045h,04bh,028h,041h,053h,029h,03ah,050h,04fh,04bh,045h,041h,044h,02bh	;16f9
	defb 031h,02ch,050h,045h,045h,04bh,028h,041h,053h,02bh,031h,029h,02dh,026h,048h,044h,038h,00dh,00ah	;1711

; 1740 A=USR6(0)
;     Lo pinta
	defb 031h,037h,034h,030h,020h,041h,03dh,055h,053h,052h,036h,028h,030h,029h,00dh,00ah	;1724

; 1750 RETURN
;     Vuelve
	defb 031h,037h,035h,030h,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;1734

; ===== LA DEMOSTRACION =====

; 1760 POKE&HF2DF,50
;     LA DEMOSTRACION, en cuatro partes. Cincuenta bombas
	defb 031h,037h,036h,030h,020h,050h,04fh,04bh,045h,026h,048h,046h,032h,044h,046h,02ch,035h,030h,00dh,00ah	;1741

; 1770 AD=&HF2FA:POKEAD,&H0:POKEAD+1,&HD8
;     El guion de las teclas empieza en 0xD800
	defb 031h,037h,037h,030h,020h,041h,044h,03dh,026h,048h,046h,032h,046h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h	;1755
	defb 030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,044h,038h,00dh,00ah	;176d

; 1780 Z0=&HAC:Z1=&HF2:Z2=&HB5:Z3=&HF1:Z4=7:GOSUB1900
;     Primera parte: el hombre abajo en el centro y un Bokepin a media altura, yendo a la izquierda
	defb 031h,037h,038h,030h,020h,05ah,030h,03dh,026h,048h,041h,043h,03ah,05ah,031h,03dh,026h,048h,046h,032h,03ah,05ah,032h,03dh	;177e
	defb 026h,048h,042h,035h,03ah,05ah,033h,03dh,026h,048h,046h,031h,03ah,05ah,034h,03dh,037h,03ah,047h,04fh,053h,055h,042h,031h	;1796
	defb 039h,030h,030h,00dh,00ah	;17ae

; 1790 A=USR1(0):A=PEEK(&HF0DA):IFA<3THEN RETURN
;     La juega; si alguien ha pulsado, al menu
	defb 031h,037h,039h,030h,020h,041h,03dh,055h,053h,052h,031h,028h,030h,029h,03ah,041h,03dh,050h,045h,045h,04bh,028h,026h,048h	;17b3
	defb 046h,030h,044h,041h,029h,03ah,049h,046h,041h,03ch,033h,054h,048h,045h,04eh,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;17cb

; 1800 Z0=&HAC:Z1=&HF2:Z2=&HAC:Z3=&HF0:Z4=5:GOSUB1900
;     Segunda parte: el Bokepin sale de arriba en el centro, hacia abajo
	defb 031h,038h,030h,030h,020h,05ah,030h,03dh,026h,048h,041h,043h,03ah,05ah,031h,03dh,026h,048h,046h,032h,03ah,05ah,032h,03dh	;17e3
	defb 026h,048h,041h,043h,03ah,05ah,033h,03dh,026h,048h,046h,030h,03ah,05ah,034h,03dh,035h,03ah,047h,04fh,053h,055h,042h,031h	;17fb
	defb 039h,030h,030h,00dh,00ah	;1813

; 1810 A=USR1(0):IF PEEK(&HF2FA)=&HECTHENBEEP:GOSUB1560
;     La juega, y si ha acabado saliendo por el techo (el guion se queda en 0xD8EC), los corazones
	defb 031h,038h,031h,030h,020h,041h,03dh,055h,053h,052h,031h,028h,030h,029h,03ah,049h,046h,020h,050h,045h,045h,04bh,028h,026h	;1818
	defb 048h,046h,032h,046h,041h,029h,03dh,026h,048h,045h,043h,054h,048h,045h,04eh,042h,045h,045h,050h,03ah,047h,04fh,053h,055h	;1830
	defb 042h,031h,035h,036h,030h,00dh,00ah	;1848

; 1820 A=PEEK(&HF0DA):IFA<3THEN RETURN
;     Si alguien ha pulsado, al menu
	defb 031h,038h,032h,030h,020h,041h,03dh,050h,045h,045h,04bh,028h,026h,048h,046h,030h,044h,041h,029h,03ah,049h,046h,041h,03ch	;184f
	defb 033h,054h,048h,045h,04eh,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;1867

; 1830 Z0=&HAB:Z1=&HF2:Z2=0:GOSUB1900
;     Tercera parte: el hombre una columna mas a la izquierda y los Bokepin en su sitio de siempre
	defb 031h,038h,033h,030h,020h,05ah,030h,03dh,026h,048h,041h,042h,03ah,05ah,031h,03dh,026h,048h,046h,032h,03ah,05ah,032h,03dh	;1875
	defb 030h,03ah,047h,04fh,053h,055h,042h,031h,039h,030h,030h,00dh,00ah	;188d

; 1840 AD=&HF2FA:POKEAD,&HF0:POKEAD+1,&HD8
;     Su guion esta en 0xD8F0
	defb 031h,038h,034h,030h,020h,041h,044h,03dh,026h,048h,046h,032h,046h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h	;189a
	defb 046h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,044h,038h,00dh,00ah	;18b2

; 1850 A=USR1(0):A=PEEK(&HF0DA):IFA<3THEN RETURN
;     La juega; si alguien ha pulsado, al menu
	defb 031h,038h,035h,030h,020h,041h,03dh,055h,053h,052h,031h,028h,030h,029h,03ah,041h,03dh,050h,045h,045h,04bh,028h,026h,048h	;18c4
	defb 046h,030h,044h,041h,029h,03ah,049h,046h,041h,03ch,033h,054h,048h,045h,04eh,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;18dc

; 1860 Z0=&HAC:Z1=&HF2:Z2=0:GOSUB1900:POKE&HF1DD,6:POKE&HF1FD,4
;     Cuarta parte: los dos Bokepin salen en diagonal hacia abajo
	defb 031h,038h,036h,030h,020h,05ah,030h,03dh,026h,048h,041h,043h,03ah,05ah,031h,03dh,026h,048h,046h,032h,03ah,05ah,032h,03dh	;18f4
	defb 030h,03ah,047h,04fh,053h,055h,042h,031h,039h,030h,030h,03ah,050h,04fh,04bh,045h,026h,048h,046h,031h,044h,044h,02ch,036h	;190c
	defb 03ah,050h,04fh,04bh,045h,026h,048h,046h,031h,046h,044h,02ch,034h,00dh,00ah	;1924

; 1870 AD=&HF17A:POKEAD,&H6A:POKEAD+1,&HF0:POKEAD+2,&H50
;     Y con Dramin
	defb 031h,038h,037h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,037h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,026h,048h	;1933
	defb 036h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,026h,048h,046h,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh	;194b
	defb 032h,02ch,026h,048h,035h,030h,00dh,00ah	;1963

; 1880 A=USR1(0):A=PEEK(&HF0DA):IFA<3THEN RETURN
;     La juega; si alguien ha pulsado, al menu
	defb 031h,038h,038h,030h,020h,041h,03dh,055h,053h,052h,031h,028h,030h,029h,03ah,041h,03dh,050h,045h,045h,04bh,028h,026h,048h	;196b
	defb 046h,030h,044h,041h,029h,03ah,049h,046h,041h,03ch,033h,054h,048h,045h,04eh,020h,052h,045h,054h,055h,052h,04eh,00dh,00ah	;1983

; 1890 GOTO1760
;     Y otra vez desde la primera
	defb 031h,038h,039h,030h,020h,047h,04fh,054h,04fh,031h,037h,036h,030h,00dh,00ah	;199b

; 1900 GOSUB770:AD=&HF2BA:POKEAD,Z0:POKEAD+1,Z1:POKEAD+2,&H20
;     Prepara la parte y pone al hombre donde digan Z0 y Z1
	defb 031h,039h,030h,030h,020h,047h,04fh,053h,055h,042h,037h,037h,030h,03ah,041h,044h,03dh,026h,048h,046h,032h,042h,041h,03ah	;19aa
	defb 050h,04fh,04bh,045h,041h,044h,02ch,05ah,030h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,05ah,031h,03ah,050h,04fh	;19c2
	defb 04bh,045h,041h,044h,02bh,032h,02ch,026h,048h,032h,030h,00dh,00ah	;19da

; 1910 IFZ2=0THENRETURN
;     Sin Z2, los Bokepin se quedan en su sitio
	defb 031h,039h,031h,030h,020h,049h,046h,05ah,032h,03dh,030h,054h,048h,045h,04eh,052h,045h,054h,055h,052h,04eh,00dh,00ah	;19e7

; 1920 AD=&HF1DA:POKEAD,Z2:POKEAD+1,Z3:POKEAD+3,Z4:RETURN
;     Con el, el primero, donde digan Z2 y Z3 y hacia donde diga Z4
	defb 031h,039h,032h,030h,020h,041h,044h,03dh,026h,048h,046h,031h,044h,041h,03ah,050h,04fh,04bh,045h,041h,044h,02ch,05ah,032h	;19fe
	defb 03ah,050h,04fh,04bh,045h,041h,044h,02bh,031h,02ch,05ah,033h,03ah,050h,04fh,04bh,045h,041h,044h,02bh,033h,02ch,05ah,034h	;1a16
	defb 03ah,052h,045h,054h,055h,052h,04eh,00dh,00ah	;1a2e
