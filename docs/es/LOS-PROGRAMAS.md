# Los programas en BASIC

La cinta lleva dos. El primero es la presentación de Philips. El segundo es **medio juego**: el menú, montar cada nivel, contar los hombres, las músicas y el final. La partida la lleva el código máquina.

## El del juego, 191 líneas

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>10</b> CLEAR100,&amp;HD7A0</pre>

Cien bytes para textos y la memoria desde 0xD7A0 fuera del alcance del BASIC.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>20</b> SCREEN2:COLOR,,13:BLOAD"cas:",R:BLOAD"cas:",R:BLOAD"cas:"</pre>

Pantalla gráfica con el borde morado y los tres ficheros que faltan: los dos primeros se arrancan solos (suben los textos y los dibujos a la VRAM); el tercero, el juego, se queda en la memoria.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>40</b> DEFUSR1=&amp;HDA00:DEFUSR2=&amp;HEDF4:DEFUSR3=&amp;HEE0A:DEFUSR4=&amp;HEE1D:DEFUSR5=&amp;HEB4C:DEFUSR6=&amp;HEB00</pre>

Las rutinas: 1, la partida; 2, el récord; 3, los puntos; 4, el número de nivel; 5, borrar el tablero de la pantalla; 6, pintar un dibujo de 2 x 2.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>50</b> DEFUSR7=&amp;HDB8A:DEFUSR8=&amp;HEE15:DEFUSR9=&amp;HDBAD</pre>

Las rutinas 7 y 8, sacar las cifras de las bombas y pintarlas; 9, vaciar el tablero de la memoria.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>60</b> M=2:S0=1:SD=2:SP=35:PO=5</pre>

Con qué se empieza: dos hombres (uno más al entrar en el nivel), velocidad 2 con su pausa de 35, y cinco bombas.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>70</b> DEFUSR=&amp;HDB9F:A=USR(0):GOSUB290</pre>

Toda la memoria del juego a 0xFF y el tablero vacío.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>80</b> GOSUB270</pre>

El marcador a cero.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>90</b> GOSUB1760:GOSUB410:IFDEMO=1THEN90</pre>

La demostración, hasta que alguien pulsa, y el menú; si en el menú se pide otra vez la demostración, vuelta a empezar.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>100</b> GOSUB1090</pre>

Prepara el primer nivel.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>110</b> GOSUB820</pre>

La pantalla baja para entrar en el nivel.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>120</b> GOSUB950</pre>

Tablero limpio y todos en su sitio.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>130</b> AD=&amp;HF2BA:POKEAD,&amp;HAC:POKEAD+1,&amp;HF2:POKEAD+2,&amp;H20:POKE&amp;HF2DA,0</pre>

El hombre, de pie abajo en el centro (0xF2AC), sin saltar.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>140</b> POKE&amp;HF27C,0:POKE&amp;HF29C,0</pre>

Ni bomba ni explosión.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>150</b> A$=INKEY$:IFA$&lt;&gt;""THEN150</pre>

Espera a que se suelte el teclado.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>160</b> POKE&amp;HF21F,0</pre>

El globo, sin nadie encima.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>170</b> AD=&amp;HF01A:A=USR1(0):R=PEEK(&amp;HF01A)</pre>

Juega hasta que pase algo; qué, en R.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>180</b> BEEP:IFR=0THEN170</pre>

Si no es nada, sigue.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>190</b> IFR&lt;&gt;1THEN230</pre>

1 es la tecla ESC: la pausa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>200</b> A$=INKEY$:IFA$&lt;&gt;""THEN200</pre>

Espera a que se suelte.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>210</b> A$=INKEY$:IFA$=""THEN210</pre>

Y a que se pulse cualquier tecla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>220</b> GOTO170</pre>

Sigue jugando donde estaba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>230</b> IFRAND128THENGOSUB1560:GOSUB1080:GOSUB1320:GOTO110</pre>

128: ha salido por el techo. El premio, el nivel siguiente y, cada cuatro, la felicitación.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>240</b> IFRAND64THENGOSUB1190:IF MET=0THEN90</pre>

64: lo han matado. Un hombre menos; si no quedan, a la demostración.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>250</b> IFRAND32THENGOSUB1720:GOSUB1190:IFMET=0THEN90</pre>

32 es la tecla RETURN, rendirse: el hombre cierra los ojos y se pierde igual.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>260</b> GOTO120</pre>

Otra vez el mismo nivel.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>270</b> S0=0:AD=&amp;HF01D:POKEAD,1:POKEAD+1,0:A=USR2(0):A=USR3(0):A=USR4(0):RETURN</pre>

El azar de la demostración, al principio; escribe el récord, los puntos y el nivel.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>280</b> FORI=0TO5:POKEAD+I,0:NEXT:RETURN</pre>

Seis bytes a cero desde AD.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>290</b> AD=&amp;HF03A:GOSUB280:AD=&amp;HF05A:GOSUB280:AD=&amp;HF07A:GOSUB280:AD=&amp;HF2DA:GOSUB280:RETURN</pre>

A cero los puntos, el récord, el nivel, sus cifras y el salto.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>300</b> GOSUB870</pre>

Prepara una demostración: todos en su sitio.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>310</b> AD=&amp;HF0DA:GOSUB280:AD=&amp;HF13A:GOSUB280:AD=&amp;HF15A:GOSUB280:AD=&amp;HF27A:GOSUB280</pre>

A cero el mando, el huevo, el charco y la bomba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>320</b> AD=&amp;HF29A:GOSUB280:POKE&amp;HF29B,&amp;HF2</pre>

Y la explosión; el segundo byte con algo es que la bomba se puede pintar.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>330</b> AD=&amp;HF17A:POKEAD,&amp;H6C:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H0:POKEAD+3,0</pre>

Dramin, en la fila 3 (0xF06C) pero sin salir.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>340</b> AD=&amp;HF1BA:POKEAD+2,0:POKEAD+4,255:POKEAD+5,0</pre>

Gyolon, sin salir hasta dentro de 255 pasos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>350</b> A=USR9(0)</pre>

Vacía el tablero.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>360</b> AD=&amp;HF021:FORI=0TO23:POKEAD+I,&amp;HF1:NEXT</pre>

El techo: 24 ladrillos de los que se rompen a la primera.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>370</b> A=USR5(0)</pre>

Limpia la pantalla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>380</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>390</b> POKE&amp;HF09C,D0:POKE&amp;HF09D,D1:POKE&amp;HF0BB,D2:POKE&amp;HF0BC,D3</pre>

No la llama nadie: pone dónde y qué se pinta, con D0 a D3, que nadie llena.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>400</b> A=USR6(0):RETURN</pre>

Y lo pinta.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>410</b> A$=INKEY$:IFA$&lt;&gt;""THEN410</pre>

EL MENÚ. Espera a que se suelte el teclado.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>420</b> A=USR5(0)</pre>

Limpia la pantalla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>430</b> LOCATE0,0:BEEP:DEMO=0</pre>

Pitido; todavía no se ha pedido la demostración.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>440</b> FORI=0TO200:NEXT</pre>

Una pausa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>450</b> POKE&amp;HF0DF,SD</pre>

El número de la velocidad.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>460</b> VPOKE&amp;H392B,PEEK(&amp;HF0DF)+&amp;H61:DEFUSR=&amp;HEE80:A=USR(0)</pre>

Lo escribe en el menú, que está guardado en la VRAM (0x392B), y saca el menú.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>470</b> D=PEEK(&amp;HF0DA)</pre>

Con qué se cortó la demostración: 0 el teclado, 1 o 2 un mando.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>480</b> IFSTRIG(D)=-1THEN710</pre>

Su disparo empieza la partida, en el nivel que se eligiera la última vez.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>490</b> A$=INKEY$:IFA$=""THEN480</pre>

Espera una tecla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>500</b> IFA$="1"THENS0=0:GOTO710</pre>

1: desde el nivel 1.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>510</b> IFA$="2"THENS0=4:GOTO710</pre>

2: desde el nivel 5.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>520</b> IFA$="3"THENS0=16:GOTO710</pre>

3: desde el nivel 17.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>530</b> IFA$="7"THENDEMO=1:RETURN</pre>

7: otra vez la demostración.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>540</b> IFA$="4"THEN620</pre>

4: la velocidad.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>550</b> IFA$="5"ORA$="6"THEN570</pre>

5 y 6: las hojas de ayuda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>560</b> GOTO470</pre>

Con cualquier otra, a esperar.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>570</b> IFA$="5"THENDEFUSR=&amp;HEE85:A=USR(0)</pre>

5: las teclas.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>580</b> IFA$="6"THENDEFUSR=&amp;HEE8A:A=USR(0)</pre>

6: los puntos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>590</b> A$=INKEY$:IFA$&lt;&gt;""THEN590</pre>

Espera a que se suelte.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>600</b> A$=INKEY$:IFA$=""THEN600</pre>

Y a que se pulse otra.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>610</b> GOTO430</pre>

Vuelve al menú.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>620</b> BEEP:FORI=0TO10:VPOKE&amp;H1A6B+I,PEEK(&amp;HD7A0+I):NEXT</pre>

Escribe HIT 1-3 KEY, que está en 0xD7A0.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>630</b> A$=INKEY$:IFA$&lt;&gt;""THEN630</pre>

Espera a que se suelte.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>640</b> A$=INKEY$:IFA$=""THEN640</pre>

Y a que se pulse.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>650</b> BEEP</pre>

Pitido.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>660</b> IFA$="1"THENSD=1:SP=25:GOTO700</pre>

Velocidad 1, la más rápida: pausa de 25.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>670</b> IFA$="2"THENSD=2:SP=35:GOTO700</pre>

Velocidad 2: 35.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>680</b> IFA$="3"THENSD=3:SP=50:GOTO700</pre>

Velocidad 3, la más lenta: 50.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>690</b> GOTO630</pre>

Con otra tecla, a esperar.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>700</b> AD=&amp;HF0DE:POKEAD,SP:POKEAD+1,SD:GOTO460</pre>

La guarda y vuelve al menú.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>710</b> BEEP:POKE&amp;HF03E,S0</pre>

EMPIEZA LA PARTIDA. El nivel anterior al elegido; la 1090 suma uno.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>720</b> AD=&amp;HF03A:POKEAD,0:POKEAD+1,0:DEFUSR=&amp;HDB00:A=USR(0):A=USR(3)</pre>

Los puntos a cero. El USR(3) vuelve a llamar a lo mismo: seguramente quería ser USR3(0), que los pinta.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>730</b> POKE&amp;HF03F,M</pre>

Dos hombres; la 1150 suma otro.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>740</b> POKE&amp;HF2DF,PO</pre>

Cinco bombas; la 1100 suma otras cinco.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>750</b> A=USR7(0):A=USR8(0)</pre>

Las escribe.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>760</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>770</b> GOSUB300</pre>

PREPARA UNA PARTE DE LA DEMOSTRACIÓN.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>780</b> AD=&amp;HF01B:POKEAD,0:POKEAD+1,0:POKEAD+2,0:POKEAD+3,&amp;HD8</pre>

El reloj a cero y el azar, a leer hacia atrás desde 0xD800.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>790</b> AD=&amp;HF0DE:POKEAD,SP:POKEAD+1,SD</pre>

La velocidad elegida.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>800</b> POKE&amp;HF03E,1:POKE&amp;HF0DA,&amp;HFF</pre>

Nivel 1 y 0xFF como mando: juega el guion.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>810</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>820</b> POKE&amp;HF27A,0:POKE&amp;HF29C,0</pre>

SUBIR DE NIVEL. Quita la bomba y la explosión.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>830</b> SOUND0,0:SOUND1,0:SOUND7,62:SOUND8,10</pre>

Un tono en el canal A.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>840</b> DEFUSR=&amp;HEE30:A=USR(0)</pre>

Si está Dramin, lo repinta con su primer dibujo; y baja la pantalla una fila.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>850</b> DEFUSR=&amp;HEE3F:FORI=0TO20:A=USR(0):SOUND0,I*8+80:FORJ=0TO50:NEXTJ,I:SOUND7,63</pre>

Y otras 21, con el tono cada vez más grave; después, silencio.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>860</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>870</b> AD=&amp;HF01A:POKEAD,0:POKEAD+1,0:POKEAD+3,0:POKEAD+5,1</pre>

TODOS A SU SITIO. Sin nada que contar al BASIC y el reloj a cero.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>880</b> POKE&amp;HF11C,0:POKE&amp;HF13D,0:POKE&amp;HF15E,0:POKE&amp;HF21C,0:POKE&amp;HF23C,0</pre>

Fuera la bola de fuego, el huevo, el charco, el globo y el primer Flatter.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>890</b> POKE&amp;HF25C,0:POKE&amp;HF2BC,0:POKE&amp;HF27C,0:POKE&amp;HF29B,&amp;HF2</pre>

Ni el segundo, ni el hombre, ni la bomba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>900</b> AD=&amp;HF1DA:POKEAD,&amp;HD6:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H70:POKEAD+3,1</pre>

El primer Bokepin, arriba a la derecha (0xF0D6).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>910</b> POKEAD+4,255:POKEAD+5,0</pre>

Cuando muera tardará 255 pasos en volver.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>920</b> AD=&amp;HF1FA:POKEAD,&amp;HC2:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H70:POKEAD+3,1</pre>

El segundo, arriba a la izquierda (0xF0C2).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>930</b> POKEAD+4,255:POKEAD+5,0</pre>

Lo mismo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>940</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>950</b> A=USR5(0)</pre>

PONER EL NIVEL. Limpia la pantalla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>960</b> GOSUB870:A=USR9(0)</pre>

Todos a su sitio y el tablero vacío.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>970</b> S=PEEK(&amp;HF03E)</pre>

El número de nivel.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>980</b> IFSE=0THEN 1010</pre>

Si es el mismo de antes, Dramin se queda como estaba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>990</b> AD=&amp;HF17A:SS=(S-1)AND4:IFSS=0THENPOKEAD+2,0:GOTO1010</pre>

Dramin no sale en los niveles 1 a 4 de cada ocho.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1000</b> POKEAD,&amp;H6C:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H50:POKEAD+3,0</pre>

Y en los otros cuatro, sí.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1010</b> AD=&amp;HF1BA:POKEAD+2,0:POKEAD+4,255:POKEAD+5,0</pre>

Gyolon, dentro de 255 pasos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1020</b> AD=&amp;HF23E:POKEAD,160:POKEAD+1,0</pre>

El primer Flatter, dentro de 160 pasos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1030</b> AD=&amp;HF25E:POKEAD,240:POKEAD+1,0</pre>

El segundo, dentro de 240.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1040</b> POKE&amp;HF0FF,80:POKE&amp;HF11C,0</pre>

La primera bola de fuego, a la cuenta de 80.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1050</b> DEFUSR=&amp;HEDAD:A=USR(0)</pre>

Pinta los hombres de reserva.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1060</b> SE=0</pre>

El nivel ya no es nuevo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1070</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1080</b> BEEP</pre>

PASAR DE NIVEL.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1090</b> DEFUSR=&amp;HDB6F:A=USR(0):A=USR4(0)</pre>

Suma uno y lo escribe.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1100</b> AD=&amp;HF2DF:D=PEEK(AD)+PO:IFD&gt;99THEND=99</pre>

Cinco bombas más, hasta 99.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1110</b> POKEAD,D</pre>

Las guarda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1120</b> DEFUSR=&amp;HDB8A:A=USR(0):A=USR7(0)</pre>

Saca sus cifras, dos veces: la segunda debía ser USR8, que las pinta.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1130</b> S=PEEK(&amp;HF03E):T=&amp;HF1:IF((S-1)AND8)=8THENT=&amp;HF2</pre>

Los ladrillos del techo: de un golpe, o de dos en los niveles 9 a 16 de cada dieciséis.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1140</b> AD=&amp;HF021:FORI=0TO23:POKEAD+I,T:NEXT</pre>

Veinticuatro.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1150</b> AD=&amp;HF03F:MET=PEEK(AD)+1:IFMET&gt;4THENMET=4</pre>

Un hombre más, hasta cuatro.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1160</b> POKEAD,MET</pre>

Los guarda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1170</b> SE=1</pre>

Nivel nuevo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1180</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1190</b> SOUND13,14:SOUND12,2:SOUND9,16:SOUND7,56:SOUND3,2</pre>

UN HOMBRE MENOS. El sonido, en el canal B.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1200</b> FORI=0TO255STEP2:SOUND2,I:NEXT:FORI=0TO300:NEXT:SOUND9,0</pre>

Cada vez más grave, y una pausa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1210</b> AD=&amp;HF03F:MET=PEEK(AD)</pre>

Los hombres.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1220</b> MET=MET-1:POKEAD,MET</pre>

Uno menos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1230</b> IFMETTHEN1310</pre>

Si quedan, ya está.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1240</b> SOUND7,56:SOUND8,10:SOUND9,8:SOUND10,6:SOUND0,1:SOUND2,2:SOUND4,4</pre>

FINAL DE PARTIDA. Los tres canales.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1250</b> FORI=0TO30STEP2:SOUND1,I:SOUND3,I+3:SOUND5,I+5</pre>

Ocho barridos, cada vez más graves, y otra vez los ocho: I llega a 30 y el registro solo tiene 4 bits.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1260</b> FORJ=255TO0STEP-20:SOUND0,J:SOUND2,J:SOUND4,J</pre>

Cada uno, de grave a agudo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1270</b> FORK=0TO9:NEXTK,J,I</pre>

Al compás de esta pausa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1280</b> DEFUSR=&amp;HED7C:A=USR(0):A=USR2(0)</pre>

Los enemigos ponen la cara del final; apunta el récord.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1290</b> SOUND1,4:SOUND3,5:SOUND5,6</pre>

Un acorde grave.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1300</b> FORI=0TO1500:NEXT:SOUND7,63</pre>

Lo deja sonar y calla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1310</b> BEEP:RETURN</pre>

Pitido y vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1320</b> S=PEEK(&amp;HF03E):IFS&lt;4THENRETURN</pre>

CADA CUATRO NIVELES. En los tres primeros, nada.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1330</b> IF((S-1)AND3)&lt;&gt;0THEN RETURN</pre>

Solo al pasar el 4, el 8, el 12...

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1340</b> GOSUB820</pre>

Baja la pantalla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1350</b> AD=&amp;HF09C:AS=&amp;HF0BB</pre>

Dónde se apuntan el sitio y el dibujo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1360</b> POKEAD+1,&amp;H18:POKEAS,&amp;HD8</pre>

Arriba, el corazón (0xD8).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1370</b> FORI=0TO11:FORJ=1TO3</pre>

Doce columnas de tres.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1380</b> POKEAD,I*2+1+J*&amp;H40</pre>

En las filas 2, 4 y 6.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1390</b> A=USR6(0)</pre>

Lo pinta.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1400</b> BEEP:NEXTJ,I</pre>

Con un pitido cada uno.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1410</b> POKEAD+1,&amp;H1A:POKEAS,&amp;HDC</pre>

Abajo, la flor (0xDC).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1420</b> FORI=0TO11:FORJ=0TO2</pre>

Otras doce columnas de tres.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1430</b> POKEAD,I*2+1+J*&amp;H40+&amp;H20</pre>

En las filas 17, 19 y 21.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1440</b> A=USR6(0)</pre>

La pinta.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1450</b> BEEP:NEXTJ,I</pre>

Con su pitido.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1460</b> POKEAD,&amp;HCC:POKEAD+1,&amp;H19:POKEAS,0:A=USR6(0)</pre>

El hombre, en medio.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1470</b> FORI=0TO9:VPOKE&amp;H1948+I,PEEK(&amp;HD7B0+I):NEXT</pre>

Escribe NICE PLAY!, que está en 0xD7B0.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1480</b> M1$="CEGECEGE":M2$="DFAFDFAF":M3$="O5"+M2$:M4$="O5"+M1$</pre>

La música.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1490</b> M5$="O2CRGRCRGR":M6$="CCCCCCCC":M7$="O2"+M6$:M8$="O3"+M6$:M9$="O6"+M6$</pre>

El bajo y el final.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1500</b> PLAY"O3"+M1$:PLAYM2$,M3$:PLAYM1$,M4$,M5$:PLAYM7$,M8$,M9$</pre>

Los cuatro compases: una voz, dos, tres y tres.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1510</b> IFPLAY(0)=-1THEN1510:FORI=0TO999:NEXT</pre>

Espera a que acabe, y un poco más.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1520</b> AD=&amp;HF03F:MET=PEEK(AD):IFMET&lt;3THEN MET=3</pre>

Si quedaban menos de tres hombres, se queda con tres.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1530</b> POKEAD,MET</pre>

Los guarda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1540</b> IF PEEK(&amp;HF03B)&gt;&amp;HFDTHENGOTO80</pre>

Con 650.240 puntos o más se acaba: vuelve al principio sin decir nada.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1550</b> POKE&amp;HF17C,0:RETURN</pre>

Quita a Dramin.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1560</b> AD=&amp;HF09C:AS=&amp;HF2BA:POKEAD,PEEK(AS)</pre>

HA SALIDO POR EL TECHO. Dónde está el hombre.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1570</b> AD=&amp;HF0BB:FORI=0TO2</pre>

Tres veces.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1580</b> PLAY"L15O6CEG"</pre>

Do, mi, sol.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1590</b> POKEAD,&amp;HD8:A=USR6(0)</pre>

El hombre se cambia por un corazón.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1600</b> FORJ=0TO80:NEXT</pre>

Una pausa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1610</b> POKEAD,0:A=USR6(0)</pre>

Y otra vez el hombre.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1620</b> FORJ=0TO80:NEXTJ,I:FORI=0TO800:NEXT</pre>

Otra pausa, y al acabar una más larga.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1630</b> MET=PEEK(&amp;HF03F):IFMET=0THENRETURN</pre>

En la demostración no hay premio.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1640</b> MET=MET*2:FORI=1TOMET</pre>

Mil puntos por cada hombre, de quinientos en quinientos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1650</b> BEEP:DEFUSR=&amp;HDB14:A=USR(0):A=USR3(0)</pre>

Quinientos puntos y los escribe.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1660</b> FORJ=0TO20:NEXTJ,I</pre>

Una pausa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1670</b> FORI=1TO20:BEEP</pre>

Y diez mil más.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1680</b> DEFUSR=&amp;HDB14:A=USR(0):A=USR3(0)</pre>

También de quinientos en quinientos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1690</b> FORJ=0TO20:NEXTJ,I</pre>

Una pausa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1700</b> IFWA=1THENPOKE&amp;HF03E,0:WA=0</pre>

No pasa nunca, porque nadie pone WA a 1: volvía al nivel 1.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1710</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1720</b> AD=&amp;HF0BB:POKEAD,4</pre>

RENDIRSE. El dibujo 4: el hombre con los ojos cerrados.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1730</b> AD=&amp;HF09C:AS=&amp;HF2BA:POKEAD,PEEK(AS):POKEAD+1,PEEK(AS+1)-&amp;HD8</pre>

En su sitio.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1740</b> A=USR6(0)</pre>

Lo pinta.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1750</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1760</b> POKE&amp;HF2DF,50</pre>

LA DEMOSTRACIÓN, en cuatro partes. Cincuenta bombas.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1770</b> AD=&amp;HF2FA:POKEAD,&amp;H0:POKEAD+1,&amp;HD8</pre>

El guion de las teclas empieza en 0xD800.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1780</b> Z0=&amp;HAC:Z1=&amp;HF2:Z2=&amp;HB5:Z3=&amp;HF1:Z4=7:GOSUB1900</pre>

Primera parte: el hombre abajo en el centro y un Bokepin a media altura, yendo a la izquierda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1790</b> A=USR1(0):A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

La juega; si alguien ha pulsado, al menú.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1800</b> Z0=&amp;HAC:Z1=&amp;HF2:Z2=&amp;HAC:Z3=&amp;HF0:Z4=5:GOSUB1900</pre>

Segunda parte: el Bokepin sale de arriba en el centro, hacia abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1810</b> A=USR1(0):IF PEEK(&amp;HF2FA)=&amp;HECTHENBEEP:GOSUB1560</pre>

La juega, y si ha acabado saliendo por el techo (el guion se queda en 0xD8EC), los corazones.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1820</b> A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

Si alguien ha pulsado, al menú.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1830</b> Z0=&amp;HAB:Z1=&amp;HF2:Z2=0:GOSUB1900</pre>

Tercera parte: el hombre una columna más a la izquierda y los Bokepin en su sitio de siempre.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1840</b> AD=&amp;HF2FA:POKEAD,&amp;HF0:POKEAD+1,&amp;HD8</pre>

Su guion está en 0xD8F0.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1850</b> A=USR1(0):A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

La juega; si alguien ha pulsado, al menú.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1860</b> Z0=&amp;HAC:Z1=&amp;HF2:Z2=0:GOSUB1900:POKE&amp;HF1DD,6:POKE&amp;HF1FD,4</pre>

Cuarta parte: los dos Bokepin salen en diagonal hacia abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1870</b> AD=&amp;HF17A:POKEAD,&amp;H6A:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H50</pre>

Y con Dramin.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1880</b> A=USR1(0):A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

La juega; si alguien ha pulsado, al menú.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1890</b> GOTO1760</pre>

Y otra vez desde la primera.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1900</b> GOSUB770:AD=&amp;HF2BA:POKEAD,Z0:POKEAD+1,Z1:POKEAD+2,&amp;H20</pre>

Prepara la parte y pone al hombre donde digan Z0 y Z1.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1910</b> IFZ2=0THENRETURN</pre>

Sin Z2, los Bokepin se quedan en su sitio.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1920</b> AD=&amp;HF1DA:POKEAD,Z2:POKEAD+1,Z3:POKEAD+3,Z4:RETURN</pre>

Con él, el primero, donde digan Z2 y Z3 y hacia donde diga Z4.


## El de Philips, 101 líneas

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>10</b> BLOAD"CAS:"</pre>

Carga en 0xD000 los sprites y la rutina que los sube, sin arrancarla.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>20</b> DEFUSR0=&amp;HD100:DEFUSR1=&amp;H41:DEFUSR2=&amp;H44</pre>

USR0, la rutina de los sprites; USR1 y USR2, dos de la BIOS: apagar la pantalla (0x41) y encenderla (0x44).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>30</b> J=16</pre>

El paso de un sprite al de al lado.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>40</b> COLOR15,1,1:SCREEN 2,2:A=USR0(0):A=USR1(0)</pre>

Todo en negro, SCREEN 2 con sprites de 16 x 16; los sube y apaga la pantalla para que no se vea dibujar.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>50</b> FORI=1TO100:X=RND(TIME)*256:Y=RND(TIME)*192:PSET(X,Y),RND(TIME)*15:NEXT</pre>

Cien puntos al azar de colores al azar: las estrellas. RND cambia con el reloj del ordenador.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>55</b> GOSUB180</pre>

Dibuja el rótulo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>60</b> GOSUB2000:A=USR2(0):I=0:K=20</pre>

Suena el ruido, enciende la pantalla y pone a cero la posición de la bola; K no se usa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>65</b> FORI=0TO7:VPOKE&amp;H1B03+I*4,4:NEXT</pre>

Los sprites, azules.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>70</b> FORI=0TO112:GOSUB80:NEXTI:GOTO1000</pre>

La bola cruza en diagonal hasta el centro, dibujada dos veces en cada paso; luego sigue en la 1000.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>80</b> VPOKE&amp;H1B00,I:VPOKE&amp;H1B01,I:VPOKE&amp;H1B02,0</pre>

La bola son cuatro sprites. Arriba a la izquierda, en (I,I), con el primer dibujo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>90</b> VPOKE&amp;H1B04,I+J:VPOKE&amp;H1B05,I:VPOKE&amp;H1B06,8</pre>

Abajo a la izquierda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>100</b> VPOKE&amp;H1B08,I:VPOKE&amp;H1B09,I+J:VPOKE&amp;H1B0A,4</pre>

Arriba a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>110</b> VPOKE&amp;H1B0C,I+J:VPOKE&amp;H1B0D,I+J:VPOKE&amp;H1B0E,12</pre>

Abajo a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>120</b> VPOKE&amp;H1B02,16:VPOKE&amp;H1B06,24:VPOKE&amp;H1B0A,20:VPOKE&amp;H1B0E,28:RETURN</pre>

Los cuatro con el segundo dibujo: así parece que gira.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>180</b> REM PHILIPS</pre>

Aquí empieza el rótulo: PHILIPS MSX.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>190</b> PI=VAL("3.1415926")</pre>

El número pi, para los arcos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>200</b> X=10:Y=20</pre>

Dónde empieza la primera letra.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>210</b> PSET(X,Y),15</pre>

La P: el punto de partida.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>220</b> DRAW "D32R6U14R8":CIRCLE(14+X,9+Y),9,15,1.5*PI,.5*PI:LINE(X,Y)-(X+14,Y),15:PSET(X+12,Y+12),15:DRAW"L6U6R6":CIRCLE(X+12,Y+9),3,15,1.5*PI,.5*PI:PAINT(X+1,Y+1),15</pre>

La P: el palo, el arco de fuera, el hueco y el arco de dentro, y la rellena.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>230</b> X=X+28</pre>

28 puntos a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>240</b> PSET(X,Y),15</pre>

La H: el punto de partida.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>250</b> DRAW"D32R6U14R8D14R6U32L6D12L8U12L6":PAINT(X+1,Y+1),15</pre>

La H, de una pasada, y la rellena.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>256</b> X=X+25:PSET(X,Y),15</pre>

25 puntos a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>270</b> DRAW"D32R6U32L6":PAINT(X+1,Y+1),15</pre>

La I.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>280</b> X=X+11:PSET(X,Y),15</pre>

11 puntos a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>290</b> DRAW"D32R20U6L14U26L6":PAINT(X+1,Y+1),15</pre>

La L.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>300</b> X=X+25:PSET(X,Y),15</pre>

25 puntos a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>310</b> DRAW"D32R6U32L6":PAINT(X+1,Y+1),15</pre>

La segunda I.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>320</b> X=X+11:PSET(X,Y),15</pre>

11 puntos a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>330</b> DRAW "D32R6U14R8":CIRCLE(14+X,9+Y),9,15,1.5*PI,.5*PI:LINE(X,Y)-(X+14,Y),15:PSET(X+12,Y+12),15:DRAW"L6U6R6":CIRCLE(X+12,Y+9),3,15,1.5*PI,.5*PI:PAINT(X+1,Y+1),15</pre>

La segunda P, igual que la 220.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>340</b> X=X+36:Y=Y+9</pre>

A la S, que se dibuja desde el centro de su arco de arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>350</b> CIRCLE(X,Y),9,15,0,1.5*PI</pre>

La S: el arco de fuera de arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>360</b> CIRCLE(X,Y+13),4,15,1.2*PI,.5*PI</pre>

El arco de dentro de abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>370</b> CIRCLE(X,Y+13),10,15,1.1*PI,PI/2</pre>

El arco de fuera de abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>380</b> CIRCLE(X,Y),3,15,0,1.5*PI</pre>

El arco de dentro de arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>390</b> LINE(X+4,Y)-(X+9,Y),15</pre>

Cierra la punta de arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>400</b> LINE(X-10,Y+14)-(X-4,Y+14),15</pre>

Cierra la punta de abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>410</b> PAINT(X,Y-5),15</pre>

Rellena la S.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>420</b> X=X+30:Y=Y-9</pre>

30 puntos a la derecha: la segunda palabra.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>430</b> PSET(X,Y),15</pre>

La M: el punto de partida.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>440</b> DRAW"D32R6U22"</pre>

El palo izquierdo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>450</b> LINE(X+6,Y+10)-(X+12,Y+17),15</pre>

El pico de en medio por debajo, bajando.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>460</b> LINE(X+12,Y+17)-(X+15,Y+17),15</pre>

El fondo del pico.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>470</b> LINE(X+15,Y+17)-(X+21,Y+11),15</pre>

Y subiendo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>480</b> PSET(X+22,Y+10),15</pre>

Al palo derecho.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>490</b> DRAW"D22R6U32L6"</pre>

El palo derecho.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>500</b> LINE(X+22,Y)-(X+14,Y+9),15</pre>

La parte de arriba del pico, a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>510</b> LINE(X,Y)-(X+6,Y),15</pre>

El borde de arriba del palo izquierdo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>520</b> LINE(X+6,Y)-(X+14,Y+9),15</pre>

La parte de arriba del pico, a la izquierda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>530</b> PAINT(X+1,Y+1),15</pre>

Rellena la M.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>540</b> X=X+43:Y=Y+9</pre>

A la segunda S.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>550</b> CIRCLE(X,Y),9,15,0,1.5*PI</pre>

La segunda S, igual que la primera: el arco de fuera de arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>560</b> CIRCLE(X,Y+13),4,15,1.2*PI,.5*PI</pre>

El arco de dentro de abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>570</b> CIRCLE(X,Y+13),10,15,1.1*PI,PI/2</pre>

El arco de fuera de abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>580</b> CIRCLE(X,Y),3,15,0,1.5*PI</pre>

El arco de dentro de arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>590</b> LINE(X+4,Y)-(X+9,Y),15</pre>

Cierra la punta de arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>600</b> LINE(X-10,Y+14)-(X-4,Y+14),15</pre>

Cierra la punta de abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>610</b> PAINT(X,Y-5),15</pre>

Rellena la S.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>620</b> X=X+13:Y=Y-9</pre>

A la X.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>630</b> LINE(X,Y)-(X+6,Y),15</pre>

La X, todo rectas: arriba a la izquierda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>640</b> LINE(X,Y)-(X+6,Y+16),15</pre>

El lado izquierdo, hasta el centro.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>650</b> LINE(X,Y+32)-(X+6,Y+16),15</pre>

Y desde abajo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>660</b> LINE(X,Y+32)-(X+6,Y+32),15</pre>

Abajo a la izquierda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>670</b> LINE(X+6,Y+32)-(X+10,Y+22),15</pre>

El hueco de abajo, subiendo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>680</b> LINE(X+10,Y+22)-(X+14,Y+32),15</pre>

Y bajando.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>690</b> LINE(X+14,Y+32)-(X+20,Y+32),15</pre>

Abajo a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>700</b> LINE(X+20,Y+32)-(X+14,Y+16),15</pre>

El lado derecho, hasta el centro.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>710</b> LINE(X+14,Y+16)-(X+20,Y),15</pre>

Y hasta arriba.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>720</b> LINE(X+20,Y)-(X+14,Y),15</pre>

Arriba a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>730</b> LINE(X+14,Y)-(X+10,Y+10),15</pre>

El hueco de arriba, bajando.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>740</b> LINE(X+10,Y+10)-(X+6,Y),15</pre>

Y subiendo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>750</b> PAINT(X+1,Y+1),15</pre>

Rellena la X.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>760</b> FORI=0TO16</pre>

Diecisiete rayas negras.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>770</b> LINE(0,Y+1+I*2)-(255,Y+1+I*2),1:NEXT</pre>

Una sí y otra no, de lado a lado: las letras quedan a rayas.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>780</b> OPEN"GRP:A"FOROUTPUTAS1</pre>

Para escribir letras sobre el dibujo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>790</b> PSET(100,80),POINT(100,80)</pre>

Lleva el lápiz a (100,80) sin cambiar el punto.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>800</b> PRINT#1,"PRESENTA"</pre>

Escribe PRESENTA.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>810</b> REM A$="TITULO DEL PROGRAMA"</pre>

Un resto de la plantilla: aquí va el título del programa.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>820</b> A$="DIZZY BALLON"</pre>

El título, con una O de menos: BALLON y no BALLOON.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>830</b> X=127-LEN(A$)*4</pre>

Para que quede centrado.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>850</b> PSET(X,160),POINT(X,160):PRINT#1,A$:CLOSE1:RETURN</pre>

Lo escribe abajo y vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1000</b> FORX=1TO50:GOSUB80:NEXTX:H=1:I=112:GOSUB3000</pre>

Espera girando en el centro; suena el segundo ruido.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1010</b> GOSUB1080:I=I+H:H=H+.2:IFI&gt;240THEN1040ELSE1010</pre>

La bola sale hacia la derecha, cada vez más deprisa, hasta la columna 240.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1040</b> FORI=&amp;H1B00TO&amp;H1B20:VPOKEI,0:NEXTI:GOTO3080</pre>

Quita los sprites y a cargar el juego.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1080</b> VPOKE&amp;H1B01,I:VPOKE&amp;H1B02,0</pre>

Como la 80, solo que ya no cambia de altura.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1090</b> VPOKE&amp;H1B05,I:VPOKE&amp;H1B06,8</pre>

El de abajo a la izquierda.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1100</b> VPOKE&amp;H1B09,I+J:VPOKE&amp;H1B0A,4</pre>

El de arriba a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1110</b> VPOKE&amp;H1B0D,I+J:VPOKE&amp;H1B0E,12</pre>

El de abajo a la derecha.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1120</b> VPOKE&amp;H1B02,16:VPOKE&amp;H1B06,24:VPOKE&amp;H1B0A,20:VPOKE&amp;H1B0E,28:RETURN</pre>

El segundo dibujo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2000</b> SOUND0,255:SOUND2,255:SOUND4,255</pre>

El primer sonido: los tres tonos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2005</b> SOUND8,16:SOUND9,16:SOUND10,16</pre>

Volumen con envolvente en los tres canales.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2010</b> SOUND7,248:SOUND6,15</pre>

Los tres tonos encendidos; el ruido, con periodo 15, no se llega a encender.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2020</b> SOUND12,2</pre>

La envolvente dura poco.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2030</b> SOUND13,10</pre>

Y se repite sin parar, bajando y subiendo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2070</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3000</b> SOUND7,240:SOUND6,31</pre>

El segundo sonido: añade ruido, en el canal A.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3010</b> SOUND0,60:SOUND2,255:SOUND4,255</pre>

Los tres tonos.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3020</b> SOUND12,155</pre>

Envolvente larga.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3030</b> SOUND13,9</pre>

Que baja una sola vez.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3070</b> RETURN</pre>

Vuelve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3080</b> RUN"CAS:"</pre>

Carga el fichero que sigue en la cinta, el programa del juego, y lo arranca.
