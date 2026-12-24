; Dizzy Balloon (Pony Inc., 1985) para MSX, en cinta: la presentacion de Philips, el primer fichero DB, 101 lineas
; El mismo programa, solo en texto: src/cargador.bas
; Generado por tools/programa.py
;
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0.

	org 08001h


; ===== PREPARATIVOS =====
; Carga en 0xD000 los sprites y la rutina que los sube, sin arrancarla
l10:	defw l10_fin,10		;8001   10
	defb 0cfh,022h,043h,041h,053h,03ah,022h	;8005   BLOAD"CAS:"
	defb 000h
l10_fin:
; USR0, la rutina de los sprites; USR1 y USR2, dos de la BIOS: apagar la pantalla (0x41) y encenderla (0x44)
l20:	defw l20_fin,20		;800d   20
	defb 097h,0ddh,011h,0efh,00ch,000h,0d1h,03ah	;8011   DEFUSR0=&HD100:
	defb 097h,0ddh,012h,0efh,00ch,041h,000h,03ah	;8019   DEFUSR1=&H41:
	defb 097h,0ddh,013h,0efh,00ch,044h,000h	;8021   DEFUSR2=&H44
	defb 000h
l20_fin:
; El paso de un sprite al de al lado
l30:	defw l30_fin,30		;8029   30
	defb 04ah,0efh,00fh,010h	;802d   J=16
	defb 000h
l30_fin:
; Todo en negro, SCREEN 2 con sprites de 16 x 16; los sube y apaga la pantalla para que no se vea dibujar
l40:	defw l40_fin,40		;8032   40
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8036   COLOR15,1,1:
	defb 0c5h,020h,013h,02ch,013h,03ah	;803e   SCREEN 2,2:
	defb 041h,0efh,0ddh,011h,028h,011h,029h,03ah	;8044   A=USR0(0):
	defb 041h,0efh,0ddh,012h,028h,011h,029h	;804c   A=USR1(0)
	defb 000h
l40_fin:
; Cien puntos al azar de colores al azar: las estrellas. RND cambia con el reloj del ordenador
l50:	defw l50_fin,50		;8054   50
	defb 082h,049h,0efh,012h,0d9h,00fh,064h,03ah	;8058   FORI=1TO100:
	defb 058h,0efh,0ffh,088h,028h,0cbh,029h,0f3h,01ch,000h,001h,03ah	;8060   X=RND(TIME)*256:
	defb 059h,0efh,0ffh,088h,028h,0cbh,029h,0f3h,00fh,0c0h,03ah	;806c   Y=RND(TIME)*192:
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,0ffh,088h,028h,0cbh,029h,0f3h,00fh,00fh,03ah	;8077   PSET(X,Y),RND(TIME)*15:
	defb 083h	;8087   NEXT
	defb 000h
l50_fin:
; Dibuja el rotulo
l55:	defw l55_fin,55		;8089   55
	defb 08dh,00eh,0b4h,000h	;808d   GOSUB180
	defb 000h
l55_fin:
; Suena el ruido, enciende la pantalla y pone a cero la posicion de la bola; K no se usa
l60:	defw l60_fin,60		;8092   60
	defb 08dh,00eh,0d0h,007h,03ah	;8096   GOSUB2000:
	defb 041h,0efh,0ddh,013h,028h,011h,029h,03ah	;809b   A=USR2(0):
	defb 049h,0efh,011h,03ah	;80a3   I=0:
	defb 04bh,0efh,00fh,014h	;80a7   K=20
	defb 000h
l60_fin:
; Los sprites, azules
l65:	defw l65_fin,65		;80ac   65
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;80b0   FORI=0TO7:
	defb 0c6h,00ch,003h,01bh,0f1h,049h,0f3h,015h,02ch,015h,03ah	;80b7   VPOKE&H1B03+I*4,4:
	defb 083h	;80c2   NEXT
	defb 000h
l65_fin:

; ===== LA BOLA =====
; La bola cruza en diagonal hasta el centro, dibujada dos veces en cada paso; luego sigue en la 1000
l70:	defw l70_fin,70		;80c4   70
	defb 082h,049h,0efh,011h,0d9h,00fh,070h,03ah	;80c8   FORI=0TO112:
	defb 08dh,00eh,050h,000h,03ah	;80d0   GOSUB80:
	defb 083h,049h,03ah	;80d5   NEXTI:
	defb 089h,00eh,0e8h,003h	;80d8   GOTO1000
	defb 000h
l70_fin:
; La bola son cuatro sprites. Arriba a la izquierda, en (I,I), con el primer dibujo
l80:	defw l80_fin,80		;80dd   80
	defb 0c6h,00ch,000h,01bh,02ch,049h,03ah	;80e1   VPOKE&H1B00,I:
	defb 0c6h,00ch,001h,01bh,02ch,049h,03ah	;80e8   VPOKE&H1B01,I:
	defb 0c6h,00ch,002h,01bh,02ch,011h	;80ef   VPOKE&H1B02,0
	defb 000h
l80_fin:
; Abajo a la izquierda
l90:	defw l90_fin,90		;80f6   90
	defb 0c6h,00ch,004h,01bh,02ch,049h,0f1h,04ah,03ah	;80fa   VPOKE&H1B04,I+J:
	defb 0c6h,00ch,005h,01bh,02ch,049h,03ah	;8103   VPOKE&H1B05,I:
	defb 0c6h,00ch,006h,01bh,02ch,019h	;810a   VPOKE&H1B06,8
	defb 000h
l90_fin:
; Arriba a la derecha
l100:	defw l100_fin,100		;8111   100
	defb 0c6h,00ch,008h,01bh,02ch,049h,03ah	;8115   VPOKE&H1B08,I:
	defb 0c6h,00ch,009h,01bh,02ch,049h,0f1h,04ah,03ah	;811c   VPOKE&H1B09,I+J:
	defb 0c6h,00ch,00ah,01bh,02ch,015h	;8125   VPOKE&H1B0A,4
	defb 000h
l100_fin:
; Abajo a la derecha
l110:	defw l110_fin,110		;812c   110
	defb 0c6h,00ch,00ch,01bh,02ch,049h,0f1h,04ah,03ah	;8130   VPOKE&H1B0C,I+J:
	defb 0c6h,00ch,00dh,01bh,02ch,049h,0f1h,04ah,03ah	;8139   VPOKE&H1B0D,I+J:
	defb 0c6h,00ch,00eh,01bh,02ch,00fh,00ch	;8142   VPOKE&H1B0E,12
	defb 000h
l110_fin:
; Los cuatro con el segundo dibujo: asi parece que gira
l120:	defw l120_fin,120		;814a   120
	defb 0c6h,00ch,002h,01bh,02ch,00fh,010h,03ah	;814e   VPOKE&H1B02,16:
	defb 0c6h,00ch,006h,01bh,02ch,00fh,018h,03ah	;8156   VPOKE&H1B06,24:
	defb 0c6h,00ch,00ah,01bh,02ch,00fh,014h,03ah	;815e   VPOKE&H1B0A,20:
	defb 0c6h,00ch,00eh,01bh,02ch,00fh,01ch,03ah	;8166   VPOKE&H1B0E,28:
	defb 08eh	;816e   RETURN
	defb 000h
l120_fin:

; ===== EL ROTULO: PHILIPS MSX =====
; Aqui empieza el rotulo: PHILIPS MSX
l180:	defw l180_fin,180		;8170   180
	defb 08fh,020h,050h,048h,049h,04ch,049h,050h,053h	;8174   REM PHILIPS
	defb 000h
l180_fin:
; El numero pi, para los arcos
l190:	defw l190_fin,190		;817e   190
	defb 050h,049h,0efh,0ffh,094h,028h,022h,033h,02eh,031h,034h,031h,035h,039h,032h,036h,022h,029h	;8182   PI=VAL("3.1415926")
	defb 000h
l190_fin:
; Donde empieza la primera letra
l200:	defw l200_fin,200		;8195   200
	defb 058h,0efh,00fh,00ah,03ah	;8199   X=10:
	defb 059h,0efh,00fh,014h	;819e   Y=20
	defb 000h
l200_fin:
; La P: el punto de partida
l210:	defw l210_fin,210		;81a3   210
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;81a7   PSET(X,Y),15
	defb 000h
l210_fin:
; La P: el palo, el arco de fuera, el hueco y el arco de dentro, y la rellena
l220:	defw l220_fin,220		;81b1   220
	defb 0beh,020h,022h,044h,033h,032h,052h,036h,055h,031h,034h,052h,038h,022h,03ah	;81b5   DRAW "D32R6U14R8":
	defb 0bch,028h,00fh,00eh,0f1h,058h,02ch,01ah,0f1h,059h,029h,02ch,01ah,02ch,00fh,00fh,02ch,01dh,041h,015h,000h,000h,0f3h,050h	;81c4   CIRCLE(14+X,9+Y),9,15,1.5*PI,.5*PI:
	defb 049h,02ch,01dh,040h,050h,000h,000h,0f3h,050h,049h,03ah	;81dc
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,00eh,02ch,059h,029h,02ch,00fh,00fh,03ah	;81e7   LINE(X,Y)-(X+14,Y),15:
	defb 0c2h,028h,058h,0f1h,00fh,00ch,02ch,059h,0f1h,00fh,00ch,029h,02ch,00fh,00fh,03ah	;81fa   PSET(X+12,Y+12),15:
	defb 0beh,022h,04ch,036h,055h,036h,052h,036h,022h,03ah	;820a   DRAW"L6U6R6":
	defb 0bch,028h,058h,0f1h,00fh,00ch,02ch,059h,0f1h,01ah,029h,02ch,014h,02ch,00fh,00fh,02ch,01dh,041h,015h,000h,000h,0f3h,050h	;8214   CIRCLE(X+12,Y+9),3,15,1.5*PI,.5*PI:
	defb 049h,02ch,01dh,040h,050h,000h,000h,0f3h,050h,049h,03ah	;822c
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;8237   PAINT(X+1,Y+1),15
	defb 000h
l220_fin:
; 28 puntos a la derecha
l230:	defw l230_fin,230		;8245   230
	defb 058h,0efh,058h,0f1h,00fh,01ch	;8249   X=X+28
	defb 000h
l230_fin:
; La H: el punto de partida
l240:	defw l240_fin,240		;8250   240
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;8254   PSET(X,Y),15
	defb 000h
l240_fin:
; La H, de una pasada, y la rellena
l250:	defw l250_fin,250		;825e   250
	defb 0beh,022h,044h,033h,032h,052h,036h,055h,031h,034h,052h,038h,044h,031h,034h,052h,036h,055h,033h,032h,04ch,036h,044h,031h	;8262   DRAW"D32R6U14R8D14R6U32L6D12L8U12L6":
	defb 032h,04ch,038h,055h,031h,032h,04ch,036h,022h,03ah	;827a
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;8284   PAINT(X+1,Y+1),15
	defb 000h
l250_fin:
; 25 puntos a la derecha
l256:	defw l256_fin,256		;8292   256
	defb 058h,0efh,058h,0f1h,00fh,019h,03ah	;8296   X=X+25:
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;829d   PSET(X,Y),15
	defb 000h
l256_fin:
; La I
l270:	defw l270_fin,270		;82a7   270
	defb 0beh,022h,044h,033h,032h,052h,036h,055h,033h,032h,04ch,036h,022h,03ah	;82ab   DRAW"D32R6U32L6":
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;82b9   PAINT(X+1,Y+1),15
	defb 000h
l270_fin:
; 11 puntos a la derecha
l280:	defw l280_fin,280		;82c7   280
	defb 058h,0efh,058h,0f1h,00fh,00bh,03ah	;82cb   X=X+11:
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;82d2   PSET(X,Y),15
	defb 000h
l280_fin:
; La L
l290:	defw l290_fin,290		;82dc   290
	defb 0beh,022h,044h,033h,032h,052h,032h,030h,055h,036h,04ch,031h,034h,055h,032h,036h,04ch,036h,022h,03ah	;82e0   DRAW"D32R20U6L14U26L6":
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;82f4   PAINT(X+1,Y+1),15
	defb 000h
l290_fin:
; 25 puntos a la derecha
l300:	defw l300_fin,300		;8302   300
	defb 058h,0efh,058h,0f1h,00fh,019h,03ah	;8306   X=X+25:
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;830d   PSET(X,Y),15
	defb 000h
l300_fin:
; La segunda I
l310:	defw l310_fin,310		;8317   310
	defb 0beh,022h,044h,033h,032h,052h,036h,055h,033h,032h,04ch,036h,022h,03ah	;831b   DRAW"D32R6U32L6":
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;8329   PAINT(X+1,Y+1),15
	defb 000h
l310_fin:
; 11 puntos a la derecha
l320:	defw l320_fin,320		;8337   320
	defb 058h,0efh,058h,0f1h,00fh,00bh,03ah	;833b   X=X+11:
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;8342   PSET(X,Y),15
	defb 000h
l320_fin:
; La segunda P, igual que la 220
l330:	defw l330_fin,330		;834c   330
	defb 0beh,020h,022h,044h,033h,032h,052h,036h,055h,031h,034h,052h,038h,022h,03ah	;8350   DRAW "D32R6U14R8":
	defb 0bch,028h,00fh,00eh,0f1h,058h,02ch,01ah,0f1h,059h,029h,02ch,01ah,02ch,00fh,00fh,02ch,01dh,041h,015h,000h,000h,0f3h,050h	;835f   CIRCLE(14+X,9+Y),9,15,1.5*PI,.5*PI:
	defb 049h,02ch,01dh,040h,050h,000h,000h,0f3h,050h,049h,03ah	;8377
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,00eh,02ch,059h,029h,02ch,00fh,00fh,03ah	;8382   LINE(X,Y)-(X+14,Y),15:
	defb 0c2h,028h,058h,0f1h,00fh,00ch,02ch,059h,0f1h,00fh,00ch,029h,02ch,00fh,00fh,03ah	;8395   PSET(X+12,Y+12),15:
	defb 0beh,022h,04ch,036h,055h,036h,052h,036h,022h,03ah	;83a5   DRAW"L6U6R6":
	defb 0bch,028h,058h,0f1h,00fh,00ch,02ch,059h,0f1h,01ah,029h,02ch,014h,02ch,00fh,00fh,02ch,01dh,041h,015h,000h,000h,0f3h,050h	;83af   CIRCLE(X+12,Y+9),3,15,1.5*PI,.5*PI:
	defb 049h,02ch,01dh,040h,050h,000h,000h,0f3h,050h,049h,03ah	;83c7
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;83d2   PAINT(X+1,Y+1),15
	defb 000h
l330_fin:
; A la S, que se dibuja desde el centro de su arco de arriba
l340:	defw l340_fin,340		;83e0   340
	defb 058h,0efh,058h,0f1h,00fh,024h,03ah	;83e4   X=X+36:
	defb 059h,0efh,059h,0f1h,01ah	;83eb   Y=Y+9
	defb 000h
l340_fin:
; La S: el arco de fuera de arriba
l350:	defw l350_fin,350		;83f1   350
	defb 0bch,028h,058h,02ch,059h,029h,02ch,01ah,02ch,00fh,00fh,02ch,011h,02ch,01dh,041h,015h,000h,000h,0f3h,050h,049h	;83f5   CIRCLE(X,Y),9,15,0,1.5*PI
	defb 000h
l350_fin:
; El arco de dentro de abajo
l360:	defw l360_fin,360		;840c   360
	defb 0bch,028h,058h,02ch,059h,0f1h,00fh,00dh,029h,02ch,015h,02ch,00fh,00fh,02ch,01dh,041h,012h,000h,000h,0f3h,050h,049h,02ch	;8410   CIRCLE(X,Y+13),4,15,1.2*PI,.5*PI
	defb 01dh,040h,050h,000h,000h,0f3h,050h,049h	;8428
	defb 000h
l360_fin:
; El arco de fuera de abajo
l370:	defw l370_fin,370		;8431   370
	defb 0bch,028h,058h,02ch,059h,0f1h,00fh,00dh,029h,02ch,00fh,00ah,02ch,00fh,00fh,02ch,01dh,041h,011h,000h,000h,0f3h,050h,049h	;8435   CIRCLE(X,Y+13),10,15,1.1*PI,PI/2
	defb 02ch,050h,049h,0f4h,013h	;844d
	defb 000h
l370_fin:
; El arco de dentro de arriba
l380:	defw l380_fin,380		;8453   380
	defb 0bch,028h,058h,02ch,059h,029h,02ch,014h,02ch,00fh,00fh,02ch,011h,02ch,01dh,041h,015h,000h,000h,0f3h,050h,049h	;8457   CIRCLE(X,Y),3,15,0,1.5*PI
	defb 000h
l380_fin:
; Cierra la punta de arriba
l390:	defw l390_fin,390		;846e   390
	defb 0afh,028h,058h,0f1h,015h,02ch,059h,029h,0f2h,028h,058h,0f1h,01ah,02ch,059h,029h,02ch,00fh,00fh	;8472   LINE(X+4,Y)-(X+9,Y),15
	defb 000h
l390_fin:
; Cierra la punta de abajo
l400:	defw l400_fin,400		;8486   400
	defb 0afh,028h,058h,0f2h,00fh,00ah,02ch,059h,0f1h,00fh,00eh,029h,0f2h,028h,058h,0f2h,015h,02ch,059h,0f1h,00fh,00eh,029h,02ch	;848a   LINE(X-10,Y+14)-(X-4,Y+14),15
	defb 00fh,00fh	;84a2
	defb 000h
l400_fin:
; Rellena la S
l410:	defw l410_fin,410		;84a5   410
	defb 0bfh,028h,058h,02ch,059h,0f2h,016h,029h,02ch,00fh,00fh	;84a9   PAINT(X,Y-5),15
	defb 000h
l410_fin:
; 30 puntos a la derecha: la segunda palabra
l420:	defw l420_fin,420		;84b5   420
	defb 058h,0efh,058h,0f1h,00fh,01eh,03ah	;84b9   X=X+30:
	defb 059h,0efh,059h,0f2h,01ah	;84c0   Y=Y-9
	defb 000h
l420_fin:
; La M: el punto de partida
l430:	defw l430_fin,430		;84c6   430
	defb 0c2h,028h,058h,02ch,059h,029h,02ch,00fh,00fh	;84ca   PSET(X,Y),15
	defb 000h
l430_fin:
; El palo izquierdo
l440:	defw l440_fin,440		;84d4   440
	defb 0beh,022h,044h,033h,032h,052h,036h,055h,032h,032h,022h	;84d8   DRAW"D32R6U22"
	defb 000h
l440_fin:
; El pico de en medio por debajo, bajando
l450:	defw l450_fin,450		;84e4   450
	defb 0afh,028h,058h,0f1h,017h,02ch,059h,0f1h,00fh,00ah,029h,0f2h,028h,058h,0f1h,00fh,00ch,02ch,059h,0f1h,00fh,011h,029h,02ch	;84e8   LINE(X+6,Y+10)-(X+12,Y+17),15
	defb 00fh,00fh	;8500
	defb 000h
l450_fin:
; El fondo del pico
l460:	defw l460_fin,460		;8503   460
	defb 0afh,028h,058h,0f1h,00fh,00ch,02ch,059h,0f1h,00fh,011h,029h,0f2h,028h,058h,0f1h,00fh,00fh,02ch,059h,0f1h,00fh,011h,029h	;8507   LINE(X+12,Y+17)-(X+15,Y+17),15
	defb 02ch,00fh,00fh	;851f
	defb 000h
l460_fin:
; Y subiendo
l470:	defw l470_fin,470		;8523   470
	defb 0afh,028h,058h,0f1h,00fh,00fh,02ch,059h,0f1h,00fh,011h,029h,0f2h,028h,058h,0f1h,00fh,015h,02ch,059h,0f1h,00fh,00bh,029h	;8527   LINE(X+15,Y+17)-(X+21,Y+11),15
	defb 02ch,00fh,00fh	;853f
	defb 000h
l470_fin:
; Al palo derecho
l480:	defw l480_fin,480		;8543   480
	defb 0c2h,028h,058h,0f1h,00fh,016h,02ch,059h,0f1h,00fh,00ah,029h,02ch,00fh,00fh	;8547   PSET(X+22,Y+10),15
	defb 000h
l480_fin:
; El palo derecho
l490:	defw l490_fin,490		;8557   490
	defb 0beh,022h,044h,032h,032h,052h,036h,055h,033h,032h,04ch,036h,022h	;855b   DRAW"D22R6U32L6"
	defb 000h
l490_fin:
; La parte de arriba del pico, a la derecha
l500:	defw l500_fin,500		;8569   500
	defb 0afh,028h,058h,0f1h,00fh,016h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,00eh,02ch,059h,0f1h,01ah,029h,02ch,00fh,00fh	;856d   LINE(X+22,Y)-(X+14,Y+9),15
	defb 000h
l500_fin:
; El borde de arriba del palo izquierdo
l510:	defw l510_fin,510		;8585   510
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,017h,02ch,059h,029h,02ch,00fh,00fh	;8589   LINE(X,Y)-(X+6,Y),15
	defb 000h
l510_fin:
; La parte de arriba del pico, a la izquierda
l520:	defw l520_fin,520		;859b   520
	defb 0afh,028h,058h,0f1h,017h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,00eh,02ch,059h,0f1h,01ah,029h,02ch,00fh,00fh	;859f   LINE(X+6,Y)-(X+14,Y+9),15
	defb 000h
l520_fin:
; Rellena la M
l530:	defw l530_fin,530		;85b6   530
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;85ba   PAINT(X+1,Y+1),15
	defb 000h
l530_fin:
; A la segunda S
l540:	defw l540_fin,540		;85c8   540
	defb 058h,0efh,058h,0f1h,00fh,02bh,03ah	;85cc   X=X+43:
	defb 059h,0efh,059h,0f1h,01ah	;85d3   Y=Y+9
	defb 000h
l540_fin:
; La segunda S, igual que la primera: el arco de fuera de arriba
l550:	defw l550_fin,550		;85d9   550
	defb 0bch,028h,058h,02ch,059h,029h,02ch,01ah,02ch,00fh,00fh,02ch,011h,02ch,01dh,041h,015h,000h,000h,0f3h,050h,049h	;85dd   CIRCLE(X,Y),9,15,0,1.5*PI
	defb 000h
l550_fin:
; El arco de dentro de abajo
l560:	defw l560_fin,560		;85f4   560
	defb 0bch,028h,058h,02ch,059h,0f1h,00fh,00dh,029h,02ch,015h,02ch,00fh,00fh,02ch,01dh,041h,012h,000h,000h,0f3h,050h,049h,02ch	;85f8   CIRCLE(X,Y+13),4,15,1.2*PI,.5*PI
	defb 01dh,040h,050h,000h,000h,0f3h,050h,049h	;8610
	defb 000h
l560_fin:
; El arco de fuera de abajo
l570:	defw l570_fin,570		;8619   570
	defb 0bch,028h,058h,02ch,059h,0f1h,00fh,00dh,029h,02ch,00fh,00ah,02ch,00fh,00fh,02ch,01dh,041h,011h,000h,000h,0f3h,050h,049h	;861d   CIRCLE(X,Y+13),10,15,1.1*PI,PI/2
	defb 02ch,050h,049h,0f4h,013h	;8635
	defb 000h
l570_fin:
; El arco de dentro de arriba
l580:	defw l580_fin,580		;863b   580
	defb 0bch,028h,058h,02ch,059h,029h,02ch,014h,02ch,00fh,00fh,02ch,011h,02ch,01dh,041h,015h,000h,000h,0f3h,050h,049h	;863f   CIRCLE(X,Y),3,15,0,1.5*PI
	defb 000h
l580_fin:
; Cierra la punta de arriba
l590:	defw l590_fin,590		;8656   590
	defb 0afh,028h,058h,0f1h,015h,02ch,059h,029h,0f2h,028h,058h,0f1h,01ah,02ch,059h,029h,02ch,00fh,00fh	;865a   LINE(X+4,Y)-(X+9,Y),15
	defb 000h
l590_fin:
; Cierra la punta de abajo
l600:	defw l600_fin,600		;866e   600
	defb 0afh,028h,058h,0f2h,00fh,00ah,02ch,059h,0f1h,00fh,00eh,029h,0f2h,028h,058h,0f2h,015h,02ch,059h,0f1h,00fh,00eh,029h,02ch	;8672   LINE(X-10,Y+14)-(X-4,Y+14),15
	defb 00fh,00fh	;868a
	defb 000h
l600_fin:
; Rellena la S
l610:	defw l610_fin,610		;868d   610
	defb 0bfh,028h,058h,02ch,059h,0f2h,016h,029h,02ch,00fh,00fh	;8691   PAINT(X,Y-5),15
	defb 000h
l610_fin:
; A la X
l620:	defw l620_fin,620		;869d   620
	defb 058h,0efh,058h,0f1h,00fh,00dh,03ah	;86a1   X=X+13:
	defb 059h,0efh,059h,0f2h,01ah	;86a8   Y=Y-9
	defb 000h
l620_fin:
; La X, todo rectas: arriba a la izquierda
l630:	defw l630_fin,630		;86ae   630
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,017h,02ch,059h,029h,02ch,00fh,00fh	;86b2   LINE(X,Y)-(X+6,Y),15
	defb 000h
l630_fin:
; El lado izquierdo, hasta el centro
l640:	defw l640_fin,640		;86c4   640
	defb 0afh,028h,058h,02ch,059h,029h,0f2h,028h,058h,0f1h,017h,02ch,059h,0f1h,00fh,010h,029h,02ch,00fh,00fh	;86c8   LINE(X,Y)-(X+6,Y+16),15
	defb 000h
l640_fin:
; Y desde abajo
l650:	defw l650_fin,650		;86dd   650
	defb 0afh,028h,058h,02ch,059h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f1h,017h,02ch,059h,0f1h,00fh,010h,029h,02ch,00fh,00fh	;86e1   LINE(X,Y+32)-(X+6,Y+16),15
	defb 000h
l650_fin:
; Abajo a la izquierda
l660:	defw l660_fin,660		;86f9   660
	defb 0afh,028h,058h,02ch,059h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f1h,017h,02ch,059h,0f1h,00fh,020h,029h,02ch,00fh,00fh	;86fd   LINE(X,Y+32)-(X+6,Y+32),15
	defb 000h
l660_fin:
; El hueco de abajo, subiendo
l670:	defw l670_fin,670		;8715   670
	defb 0afh,028h,058h,0f1h,017h,02ch,059h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f1h,00fh,00ah,02ch,059h,0f1h,00fh,016h,029h,02ch	;8719   LINE(X+6,Y+32)-(X+10,Y+22),15
	defb 00fh,00fh	;8731
	defb 000h
l670_fin:
; Y bajando
l680:	defw l680_fin,680		;8734   680
	defb 0afh,028h,058h,0f1h,00fh,00ah,02ch,059h,0f1h,00fh,016h,029h,0f2h,028h,058h,0f1h,00fh,00eh,02ch,059h,0f1h,00fh,020h,029h	;8738   LINE(X+10,Y+22)-(X+14,Y+32),15
	defb 02ch,00fh,00fh	;8750
	defb 000h
l680_fin:
; Abajo a la derecha
l690:	defw l690_fin,690		;8754   690
	defb 0afh,028h,058h,0f1h,00fh,00eh,02ch,059h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f1h,00fh,014h,02ch,059h,0f1h,00fh,020h,029h	;8758   LINE(X+14,Y+32)-(X+20,Y+32),15
	defb 02ch,00fh,00fh	;8770
	defb 000h
l690_fin:
; El lado derecho, hasta el centro
l700:	defw l700_fin,700		;8774   700
	defb 0afh,028h,058h,0f1h,00fh,014h,02ch,059h,0f1h,00fh,020h,029h,0f2h,028h,058h,0f1h,00fh,00eh,02ch,059h,0f1h,00fh,010h,029h	;8778   LINE(X+20,Y+32)-(X+14,Y+16),15
	defb 02ch,00fh,00fh	;8790
	defb 000h
l700_fin:
; Y hasta arriba
l710:	defw l710_fin,710		;8794   710
	defb 0afh,028h,058h,0f1h,00fh,00eh,02ch,059h,0f1h,00fh,010h,029h,0f2h,028h,058h,0f1h,00fh,014h,02ch,059h,029h,02ch,00fh,00fh	;8798   LINE(X+14,Y+16)-(X+20,Y),15
	defb 000h
l710_fin:
; Arriba a la derecha
l720:	defw l720_fin,720		;87b1   720
	defb 0afh,028h,058h,0f1h,00fh,014h,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,00eh,02ch,059h,029h,02ch,00fh,00fh	;87b5   LINE(X+20,Y)-(X+14,Y),15
	defb 000h
l720_fin:
; El hueco de arriba, bajando
l730:	defw l730_fin,730		;87cb   730
	defb 0afh,028h,058h,0f1h,00fh,00eh,02ch,059h,029h,0f2h,028h,058h,0f1h,00fh,00ah,02ch,059h,0f1h,00fh,00ah,029h,02ch,00fh,00fh	;87cf   LINE(X+14,Y)-(X+10,Y+10),15
	defb 000h
l730_fin:
; Y subiendo
l740:	defw l740_fin,740		;87e8   740
	defb 0afh,028h,058h,0f1h,00fh,00ah,02ch,059h,0f1h,00fh,00ah,029h,0f2h,028h,058h,0f1h,017h,02ch,059h,029h,02ch,00fh,00fh	;87ec   LINE(X+10,Y+10)-(X+6,Y),15
	defb 000h
l740_fin:
; Rellena la X
l750:	defw l750_fin,750		;8804   750
	defb 0bfh,028h,058h,0f1h,012h,02ch,059h,0f1h,012h,029h,02ch,00fh,00fh	;8808   PAINT(X+1,Y+1),15
	defb 000h
l750_fin:

; ===== LAS RAYAS Y LOS LETREROS =====
; Diecisiete rayas negras
l760:	defw l760_fin,760		;8816   760
	defb 082h,049h,0efh,011h,0d9h,00fh,010h	;881a   FORI=0TO16
	defb 000h
l760_fin:
; Una si y otra no, de lado a lado: las letras quedan a rayas
l770:	defw l770_fin,770		;8822   770
	defb 0afh,028h,011h,02ch,059h,0f1h,012h,0f1h,049h,0f3h,013h,029h,0f2h,028h,00fh,0ffh,02ch,059h,0f1h,012h,0f1h,049h,0f3h,013h	;8826   LINE(0,Y+1+I*2)-(255,Y+1+I*2),1:
	defb 029h,02ch,012h,03ah	;883e
	defb 083h	;8842   NEXT
	defb 000h
l770_fin:
; Para escribir letras sobre el dibujo
l780:	defw l780_fin,780		;8844   780
	defb 0b0h,022h,047h,052h,050h,03ah,041h,022h,082h,09ch,0b3h,041h,053h,031h	;8848   OPEN"GRP:A"FOROUTPUTAS1
	defb 000h
l780_fin:
; Lleva el lapiz a (100,80) sin cambiar el punto
l790:	defw l790_fin,790		;8857   790
	defb 0c2h,028h,00fh,064h,02ch,00fh,050h,029h,02ch,0edh,028h,00fh,064h,02ch,00fh,050h,029h	;885b   PSET(100,80),POINT(100,80)
	defb 000h
l790_fin:
; Escribe PRESENTA
l800:	defw l800_fin,800		;886d   800
	defb 091h,023h,012h,02ch,022h,050h,052h,045h,053h,045h,04eh,054h,041h,022h	;8871   PRINT#1,"PRESENTA"
	defb 000h
l800_fin:
; Un resto de la plantilla: aqui va el titulo del programa
l810:	defw l810_fin,810		;8880   810
	defb 08fh,020h,041h,024h,03dh,022h,054h,049h,054h,055h,04ch,04fh,020h,044h,045h,04ch,020h,050h,052h,04fh,047h,052h,041h,04dh	;8884   REM A$="TITULO DEL PROGRAMA"
	defb 041h,022h	;889c
	defb 000h
l810_fin:
; El titulo, con una O de menos: BALLON y no BALLOON
l820:	defw l820_fin,820		;889f   820
	defb 041h,024h,0efh,022h,044h,049h,05ah,05ah,059h,020h,042h,041h,04ch,04ch,04fh,04eh,022h	;88a3   A$="DIZZY BALLON"
	defb 000h
l820_fin:
; Para que quede centrado
l830:	defw l830_fin,830		;88b5   830
	defb 058h,0efh,00fh,07fh,0f2h,0ffh,092h,028h,041h,024h,029h,0f3h,015h	;88b9   X=127-LEN(A$)*4
	defb 000h
l830_fin:
; Lo escribe abajo y vuelve
l850:	defw l850_fin,850		;88c7   850
	defb 0c2h,028h,058h,02ch,00fh,0a0h,029h,02ch,0edh,028h,058h,02ch,00fh,0a0h,029h,03ah	;88cb   PSET(X,160),POINT(X,160):
	defb 091h,023h,012h,02ch,041h,024h,03ah	;88db   PRINT#1,A$:
	defb 0b4h,012h,03ah	;88e2   CLOSE1:
	defb 08eh	;88e5   RETURN
	defb 000h
l850_fin:

; ===== LA BOLA SE VA =====
; Espera girando en el centro; suena el segundo ruido
l1000:	defw l1000_fin,1000		;88e7   1000
	defb 082h,058h,0efh,012h,0d9h,00fh,032h,03ah	;88eb   FORX=1TO50:
	defb 08dh,00eh,050h,000h,03ah	;88f3   GOSUB80:
	defb 083h,058h,03ah	;88f8   NEXTX:
	defb 048h,0efh,012h,03ah	;88fb   H=1:
	defb 049h,0efh,00fh,070h,03ah	;88ff   I=112:
	defb 08dh,00eh,0b8h,00bh	;8904   GOSUB3000
	defb 000h
l1000_fin:
; La bola sale hacia la derecha, cada vez mas deprisa, hasta la columna 240
l1010:	defw l1010_fin,1010		;8909   1010
	defb 08dh,00eh,038h,004h,03ah	;890d   GOSUB1080:
	defb 049h,0efh,049h,0f1h,048h,03ah	;8912   I=I+H:
	defb 048h,0efh,048h,0f1h,01dh,040h,020h,000h,000h,03ah	;8918   H=H+.2:
	defb 08bh,049h,0eeh,00fh,0f0h,0dah	;8922   IFI>240THEN
	defb 00eh,010h,004h	;8928   1040
	defb 03ah,0a1h,00eh,0f2h,003h	;892b   ELSE1010
	defb 000h
l1010_fin:
; Quita los sprites y a cargar el juego
l1040:	defw l1040_fin,1040		;8931   1040
	defb 082h,049h,0efh,00ch,000h,01bh,0d9h,00ch,020h,01bh,03ah	;8935   FORI=&H1B00TO&H1B20:
	defb 0c6h,049h,02ch,011h,03ah	;8940   VPOKEI,0:
	defb 083h,049h,03ah	;8945   NEXTI:
	defb 089h,00eh,008h,00ch	;8948   GOTO3080
	defb 000h
l1040_fin:
; Como la 80, solo que ya no cambia de altura
l1080:	defw l1080_fin,1080		;894d   1080
	defb 0c6h,00ch,001h,01bh,02ch,049h,03ah	;8951   VPOKE&H1B01,I:
	defb 0c6h,00ch,002h,01bh,02ch,011h	;8958   VPOKE&H1B02,0
	defb 000h
l1080_fin:
; El de abajo a la izquierda
l1090:	defw l1090_fin,1090		;895f   1090
	defb 0c6h,00ch,005h,01bh,02ch,049h,03ah	;8963   VPOKE&H1B05,I:
	defb 0c6h,00ch,006h,01bh,02ch,019h	;896a   VPOKE&H1B06,8
	defb 000h
l1090_fin:
; El de arriba a la derecha
l1100:	defw l1100_fin,1100		;8971   1100
	defb 0c6h,00ch,009h,01bh,02ch,049h,0f1h,04ah,03ah	;8975   VPOKE&H1B09,I+J:
	defb 0c6h,00ch,00ah,01bh,02ch,015h	;897e   VPOKE&H1B0A,4
	defb 000h
l1100_fin:
; El de abajo a la derecha
l1110:	defw l1110_fin,1110		;8985   1110
	defb 0c6h,00ch,00dh,01bh,02ch,049h,0f1h,04ah,03ah	;8989   VPOKE&H1B0D,I+J:
	defb 0c6h,00ch,00eh,01bh,02ch,00fh,00ch	;8992   VPOKE&H1B0E,12
	defb 000h
l1110_fin:
; El segundo dibujo
l1120:	defw l1120_fin,1120		;899a   1120
	defb 0c6h,00ch,002h,01bh,02ch,00fh,010h,03ah	;899e   VPOKE&H1B02,16:
	defb 0c6h,00ch,006h,01bh,02ch,00fh,018h,03ah	;89a6   VPOKE&H1B06,24:
	defb 0c6h,00ch,00ah,01bh,02ch,00fh,014h,03ah	;89ae   VPOKE&H1B0A,20:
	defb 0c6h,00ch,00eh,01bh,02ch,00fh,01ch,03ah	;89b6   VPOKE&H1B0E,28:
	defb 08eh	;89be   RETURN
	defb 000h
l1120_fin:

; ===== LOS SONIDOS =====
; El primer sonido: los tres tonos
l2000:	defw l2000_fin,2000		;89c0   2000
	defb 0c4h,011h,02ch,00fh,0ffh,03ah	;89c4   SOUND0,255:
	defb 0c4h,013h,02ch,00fh,0ffh,03ah	;89ca   SOUND2,255:
	defb 0c4h,015h,02ch,00fh,0ffh	;89d0   SOUND4,255
	defb 000h
l2000_fin:
; Volumen con envolvente en los tres canales
l2005:	defw l2005_fin,2005		;89d6   2005
	defb 0c4h,019h,02ch,00fh,010h,03ah	;89da   SOUND8,16:
	defb 0c4h,01ah,02ch,00fh,010h,03ah	;89e0   SOUND9,16:
	defb 0c4h,00fh,00ah,02ch,00fh,010h	;89e6   SOUND10,16
	defb 000h
l2005_fin:
; Los tres tonos encendidos; el ruido, con periodo 15, no se llega a encender
l2010:	defw l2010_fin,2010		;89ed   2010
	defb 0c4h,018h,02ch,00fh,0f8h,03ah	;89f1   SOUND7,248:
	defb 0c4h,017h,02ch,00fh,00fh	;89f7   SOUND6,15
	defb 000h
l2010_fin:
; La envolvente dura poco
l2020:	defw l2020_fin,2020		;89fd   2020
	defb 0c4h,00fh,00ch,02ch,013h	;8a01   SOUND12,2
	defb 000h
l2020_fin:
; Y se repite sin parar, bajando y subiendo
l2030:	defw l2030_fin,2030		;8a07   2030
	defb 0c4h,00fh,00dh,02ch,00fh,00ah	;8a0b   SOUND13,10
	defb 000h
l2030_fin:
; Vuelve
l2070:	defw l2070_fin,2070		;8a12   2070
	defb 08eh	;8a16   RETURN
	defb 000h
l2070_fin:
; El segundo sonido: anade ruido, en el canal A
l3000:	defw l3000_fin,3000		;8a18   3000
	defb 0c4h,018h,02ch,00fh,0f0h,03ah	;8a1c   SOUND7,240:
	defb 0c4h,017h,02ch,00fh,01fh	;8a22   SOUND6,31
	defb 000h
l3000_fin:
; Los tres tonos
l3010:	defw l3010_fin,3010		;8a28   3010
	defb 0c4h,011h,02ch,00fh,03ch,03ah	;8a2c   SOUND0,60:
	defb 0c4h,013h,02ch,00fh,0ffh,03ah	;8a32   SOUND2,255:
	defb 0c4h,015h,02ch,00fh,0ffh	;8a38   SOUND4,255
	defb 000h
l3010_fin:
; Envolvente larga
l3020:	defw l3020_fin,3020		;8a3e   3020
	defb 0c4h,00fh,00ch,02ch,00fh,09bh	;8a42   SOUND12,155
	defb 000h
l3020_fin:
; Que baja una sola vez
l3030:	defw l3030_fin,3030		;8a49   3030
	defb 0c4h,00fh,00dh,02ch,01ah	;8a4d   SOUND13,9
	defb 000h
l3030_fin:
; Vuelve
l3070:	defw l3070_fin,3070		;8a53   3070
	defb 08eh	;8a57   RETURN
	defb 000h
l3070_fin:

; ===== A POR EL JUEGO =====
; Carga el fichero que sigue en la cinta, el programa del juego, y lo arranca
l3080:	defw l3080_fin,3080		;8a59   3080
	defb 08ah,022h,043h,041h,053h,03ah,022h	;8a5d   RUN"CAS:"
	defb 000h
l3080_fin:

; No hay mas lineas
	defw 00000h		;8a65
