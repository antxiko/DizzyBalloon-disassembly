# The BASIC programs

The tape holds two. The first is the Philips presentation. The second is **half the game**: the menu, setting up each level, counting the men, the tunes and the ending. The play itself is in machine code.

## The game's, 191 lines

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>10</b> CLEAR100,&amp;HD7A0</pre>

A hundred bytes for strings and the memory from 0xD7A0 up out of BASIC's reach.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>20</b> SCREEN2:COLOR,,13:BLOAD"cas:",R:BLOAD"cas:",R:BLOAD"cas:"</pre>

Graphics screen with a purple border and the three files left: the first two run by themselves (they upload the texts and the graphics to VRAM); the third one, the game, stays in memory.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>40</b> DEFUSR1=&amp;HDA00:DEFUSR2=&amp;HEDF4:DEFUSR3=&amp;HEE0A:DEFUSR4=&amp;HEE1D:DEFUSR5=&amp;HEB4C:DEFUSR6=&amp;HEB00</pre>

The routines: 1, the game; 2, the high score; 3, the score; 4, the level number; 5, clear the board on screen; 6, draw a 2 x 2 figure.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>50</b> DEFUSR7=&amp;HDB8A:DEFUSR8=&amp;HEE15:DEFUSR9=&amp;HDBAD</pre>

Routines 7 and 8, work out the digits of the bombs and draw them; 9, empty the board in memory.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>60</b> M=2:S0=1:SD=2:SP=35:PO=5</pre>

What you start with: two men (one more on entering the level), speed 2 with its delay of 35, and five bombs.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>70</b> DEFUSR=&amp;HDB9F:A=USR(0):GOSUB290</pre>

The whole of the game's memory to 0xFF and the board empty.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>80</b> GOSUB270</pre>

The panel to zero.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>90</b> GOSUB1760:GOSUB410:IFDEMO=1THEN90</pre>

The demo, until somebody presses, and the menu; if the menu asks for the demo again, start over.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>100</b> GOSUB1090</pre>

Prepares the first level.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>110</b> GOSUB820</pre>

The screen scrolls down to enter the level.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>120</b> GOSUB950</pre>

Clean board and everybody in place.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>130</b> AD=&amp;HF2BA:POKEAD,&amp;HAC:POKEAD+1,&amp;HF2:POKEAD+2,&amp;H20:POKE&amp;HF2DA,0</pre>

The man, standing at the bottom centre (0xF2AC), not jumping.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>140</b> POKE&amp;HF27C,0:POKE&amp;HF29C,0</pre>

No bomb and no explosion.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>150</b> A$=INKEY$:IFA$&lt;&gt;""THEN150</pre>

Waits for the keyboard to be released.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>160</b> POKE&amp;HF21F,0</pre>

Nobody on the balloon.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>170</b> AD=&amp;HF01A:A=USR1(0):R=PEEK(&amp;HF01A)</pre>

Plays until something happens; what, in R.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>180</b> BEEP:IFR=0THEN170</pre>

If nothing, carry on.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>190</b> IFR&lt;&gt;1THEN230</pre>

1 is the ESC key: the pause.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>200</b> A$=INKEY$:IFA$&lt;&gt;""THEN200</pre>

Waits for it to be released.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>210</b> A$=INKEY$:IFA$=""THEN210</pre>

And for any key to be pressed.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>220</b> GOTO170</pre>

Goes on playing where it was.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>230</b> IFRAND128THENGOSUB1560:GOSUB1080:GOSUB1320:GOTO110</pre>

128: he has got out through the ceiling. The bonus, the next level and, every four, the congratulation.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>240</b> IFRAND64THENGOSUB1190:IF MET=0THEN90</pre>

64: he has been killed. One man less; if none are left, back to the demo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>250</b> IFRAND32THENGOSUB1720:GOSUB1190:IFMET=0THEN90</pre>

32 is the RETURN key, giving up: the man shuts his eyes and is lost all the same.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>260</b> GOTO120</pre>

The same level again.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>270</b> S0=0:AD=&amp;HF01D:POKEAD,1:POKEAD+1,0:A=USR2(0):A=USR3(0):A=USR4(0):RETURN</pre>

The demo's random numbers, to the start; writes the high score, the score and the level.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>280</b> FORI=0TO5:POKEAD+I,0:NEXT:RETURN</pre>

Six bytes to zero from AD.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>290</b> AD=&amp;HF03A:GOSUB280:AD=&amp;HF05A:GOSUB280:AD=&amp;HF07A:GOSUB280:AD=&amp;HF2DA:GOSUB280:RETURN</pre>

Score, high score, level, their digits and the jump, to zero.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>300</b> GOSUB870</pre>

Prepares a demo: everybody in place.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>310</b> AD=&amp;HF0DA:GOSUB280:AD=&amp;HF13A:GOSUB280:AD=&amp;HF15A:GOSUB280:AD=&amp;HF27A:GOSUB280</pre>

Joystick, egg, puddle and bomb, to zero.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>320</b> AD=&amp;HF29A:GOSUB280:POKE&amp;HF29B,&amp;HF2</pre>

And the explosion; the second byte not being zero means the bomb can be drawn.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>330</b> AD=&amp;HF17A:POKEAD,&amp;H6C:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H0:POKEAD+3,0</pre>

Dramin, on row 3 (0xF06C) but not out.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>340</b> AD=&amp;HF1BA:POKEAD+2,0:POKEAD+4,255:POKEAD+5,0</pre>

Gyolon, not out for another 255 steps.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>350</b> A=USR9(0)</pre>

Empties the board.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>360</b> AD=&amp;HF021:FORI=0TO23:POKEAD+I,&amp;HF1:NEXT</pre>

The ceiling: 24 bricks of the kind that break at the first hit.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>370</b> A=USR5(0)</pre>

Clears the screen.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>380</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>390</b> POKE&amp;HF09C,D0:POKE&amp;HF09D,D1:POKE&amp;HF0BB,D2:POKE&amp;HF0BC,D3</pre>

Nobody calls it: sets where and what to draw, from D0 to D3, which nobody fills.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>400</b> A=USR6(0):RETURN</pre>

And draws it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>410</b> A$=INKEY$:IFA$&lt;&gt;""THEN410</pre>

THE MENU. Waits for the keyboard to be released.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>420</b> A=USR5(0)</pre>

Clears the screen.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>430</b> LOCATE0,0:BEEP:DEMO=0</pre>

Beep; the demo has not been asked for yet.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>440</b> FORI=0TO200:NEXT</pre>

A pause.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>450</b> POKE&amp;HF0DF,SD</pre>

The speed number.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>460</b> VPOKE&amp;H392B,PEEK(&amp;HF0DF)+&amp;H61:DEFUSR=&amp;HEE80:A=USR(0)</pre>

Writes it into the menu, which is kept in VRAM (0x392B), and shows the menu.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>470</b> D=PEEK(&amp;HF0DA)</pre>

What interrupted the demo: 0 the keyboard, 1 or 2 a joystick.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>480</b> IFSTRIG(D)=-1THEN710</pre>

Its trigger starts the game, on the level chosen last time.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>490</b> A$=INKEY$:IFA$=""THEN480</pre>

Waits for a key.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>500</b> IFA$="1"THENS0=0:GOTO710</pre>

1: from level 1.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>510</b> IFA$="2"THENS0=4:GOTO710</pre>

2: from level 5.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>520</b> IFA$="3"THENS0=16:GOTO710</pre>

3: from level 17.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>530</b> IFA$="7"THENDEMO=1:RETURN</pre>

7: the demo again.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>540</b> IFA$="4"THEN620</pre>

4: the speed.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>550</b> IFA$="5"ORA$="6"THEN570</pre>

5 and 6: the help pages.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>560</b> GOTO470</pre>

With any other, keep waiting.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>570</b> IFA$="5"THENDEFUSR=&amp;HEE85:A=USR(0)</pre>

5: the keys.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>580</b> IFA$="6"THENDEFUSR=&amp;HEE8A:A=USR(0)</pre>

6: the scores.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>590</b> A$=INKEY$:IFA$&lt;&gt;""THEN590</pre>

Waits for it to be released.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>600</b> A$=INKEY$:IFA$=""THEN600</pre>

And for another one to be pressed.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>610</b> GOTO430</pre>

Back to the menu.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>620</b> BEEP:FORI=0TO10:VPOKE&amp;H1A6B+I,PEEK(&amp;HD7A0+I):NEXT</pre>

Writes HIT 1-3 KEY, kept at 0xD7A0.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>630</b> A$=INKEY$:IFA$&lt;&gt;""THEN630</pre>

Waits for it to be released.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>640</b> A$=INKEY$:IFA$=""THEN640</pre>

And for a key press.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>650</b> BEEP</pre>

Beep.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>660</b> IFA$="1"THENSD=1:SP=25:GOTO700</pre>

Speed 1, the fastest: a delay of 25.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>670</b> IFA$="2"THENSD=2:SP=35:GOTO700</pre>

Speed 2: 35.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>680</b> IFA$="3"THENSD=3:SP=50:GOTO700</pre>

Speed 3, the slowest: 50.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>690</b> GOTO630</pre>

With another key, keep waiting.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>700</b> AD=&amp;HF0DE:POKEAD,SP:POKEAD+1,SD:GOTO460</pre>

Stores it and goes back to the menu.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>710</b> BEEP:POKE&amp;HF03E,S0</pre>

THE GAME STARTS. The level before the chosen one; line 1090 adds one.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>720</b> AD=&amp;HF03A:POKEAD,0:POKEAD+1,0:DEFUSR=&amp;HDB00:A=USR(0):A=USR(3)</pre>

Score to zero. The USR(3) calls the same thing again: probably meant to be USR3(0), which draws it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>730</b> POKE&amp;HF03F,M</pre>

Two men; line 1150 adds another one.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>740</b> POKE&amp;HF2DF,PO</pre>

Five bombs; line 1100 adds another five.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>750</b> A=USR7(0):A=USR8(0)</pre>

Writes them.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>760</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>770</b> GOSUB300</pre>

PREPARES ONE PART OF THE DEMO.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>780</b> AD=&amp;HF01B:POKEAD,0:POKEAD+1,0:POKEAD+2,0:POKEAD+3,&amp;HD8</pre>

The clock to zero, and the random numbers to be read backwards from 0xD800.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>790</b> AD=&amp;HF0DE:POKEAD,SP:POKEAD+1,SD</pre>

The chosen speed.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>800</b> POKE&amp;HF03E,1:POKE&amp;HF0DA,&amp;HFF</pre>

Level 1 and 0xFF as the joystick: the script plays.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>810</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>820</b> POKE&amp;HF27A,0:POKE&amp;HF29C,0</pre>

GOING UP A LEVEL. Removes the bomb and the explosion.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>830</b> SOUND0,0:SOUND1,0:SOUND7,62:SOUND8,10</pre>

A tone on channel A.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>840</b> DEFUSR=&amp;HEE30:A=USR(0)</pre>

If Dramin is there, redraws it with its first figure; and scrolls the screen one row down.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>850</b> DEFUSR=&amp;HEE3F:FORI=0TO20:A=USR(0):SOUND0,I*8+80:FORJ=0TO50:NEXTJ,I:SOUND7,63</pre>

And another 21, with the tone lower and lower; then silence.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>860</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>870</b> AD=&amp;HF01A:POKEAD,0:POKEAD+1,0:POKEAD+3,0:POKEAD+5,1</pre>

EVERYBODY IN PLACE. Nothing to tell BASIC and the clock to zero.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>880</b> POKE&amp;HF11C,0:POKE&amp;HF13D,0:POKE&amp;HF15E,0:POKE&amp;HF21C,0:POKE&amp;HF23C,0</pre>

No fireball, egg, puddle, balloon or first Flatter.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>890</b> POKE&amp;HF25C,0:POKE&amp;HF2BC,0:POKE&amp;HF27C,0:POKE&amp;HF29B,&amp;HF2</pre>

Nor the second one, nor the man, nor the bomb.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>900</b> AD=&amp;HF1DA:POKEAD,&amp;HD6:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H70:POKEAD+3,1</pre>

The first Bokepin, top right (0xF0D6).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>910</b> POKEAD+4,255:POKEAD+5,0</pre>

When it dies it will take 255 steps to come back.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>920</b> AD=&amp;HF1FA:POKEAD,&amp;HC2:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H70:POKEAD+3,1</pre>

The second one, top left (0xF0C2).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>930</b> POKEAD+4,255:POKEAD+5,0</pre>

The same.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>940</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>950</b> A=USR5(0)</pre>

SETTING THE LEVEL. Clears the screen.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>960</b> GOSUB870:A=USR9(0)</pre>

Everybody in place and the board empty.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>970</b> S=PEEK(&amp;HF03E)</pre>

The level number.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>980</b> IFSE=0THEN 1010</pre>

If it is the same one as before, Dramin stays as it was.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>990</b> AD=&amp;HF17A:SS=(S-1)AND4:IFSS=0THENPOKEAD+2,0:GOTO1010</pre>

Dramin is not in levels 1 to 4 of every eight.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1000</b> POKEAD,&amp;H6C:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H50:POKEAD+3,0</pre>

And it is in the other four.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1010</b> AD=&amp;HF1BA:POKEAD+2,0:POKEAD+4,255:POKEAD+5,0</pre>

Gyolon, in 255 steps.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1020</b> AD=&amp;HF23E:POKEAD,160:POKEAD+1,0</pre>

The first Flatter, in 160 steps.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1030</b> AD=&amp;HF25E:POKEAD,240:POKEAD+1,0</pre>

The second one, in 240.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1040</b> POKE&amp;HF0FF,80:POKE&amp;HF11C,0</pre>

The first fireball, on a count of 80.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1050</b> DEFUSR=&amp;HEDAD:A=USR(0)</pre>

Draws the men in reserve.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1060</b> SE=0</pre>

The level is no longer new.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1070</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1080</b> BEEP</pre>

ON TO THE NEXT LEVEL.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1090</b> DEFUSR=&amp;HDB6F:A=USR(0):A=USR4(0)</pre>

Adds one and writes it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1100</b> AD=&amp;HF2DF:D=PEEK(AD)+PO:IFD&gt;99THEND=99</pre>

Five more bombs, up to 99.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1110</b> POKEAD,D</pre>

Stores them.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1120</b> DEFUSR=&amp;HDB8A:A=USR(0):A=USR7(0)</pre>

Works out their digits, twice: the second one should have been USR8, which draws them.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1130</b> S=PEEK(&amp;HF03E):T=&amp;HF1:IF((S-1)AND8)=8THENT=&amp;HF2</pre>

The ceiling bricks: one hit, or two in levels 9 to 16 of every sixteen.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1140</b> AD=&amp;HF021:FORI=0TO23:POKEAD+I,T:NEXT</pre>

Twenty-four of them.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1150</b> AD=&amp;HF03F:MET=PEEK(AD)+1:IFMET&gt;4THENMET=4</pre>

One more man, up to four.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1160</b> POKEAD,MET</pre>

Stores them.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1170</b> SE=1</pre>

New level.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1180</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1190</b> SOUND13,14:SOUND12,2:SOUND9,16:SOUND7,56:SOUND3,2</pre>

ONE MAN LESS. The sound, on channel B.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1200</b> FORI=0TO255STEP2:SOUND2,I:NEXT:FORI=0TO300:NEXT:SOUND9,0</pre>

Lower and lower, and a pause.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1210</b> AD=&amp;HF03F:MET=PEEK(AD)</pre>

The men.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1220</b> MET=MET-1:POKEAD,MET</pre>

One less.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1230</b> IFMETTHEN1310</pre>

If there are any left, that is all.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1240</b> SOUND7,56:SOUND8,10:SOUND9,8:SOUND10,6:SOUND0,1:SOUND2,2:SOUND4,4</pre>

GAME OVER. The three channels.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1250</b> FORI=0TO30STEP2:SOUND1,I:SOUND3,I+3:SOUND5,I+5</pre>

Eight sweeps, lower and lower, and the same eight again: I goes up to 30 and the register has only 4 bits.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1260</b> FORJ=255TO0STEP-20:SOUND0,J:SOUND2,J:SOUND4,J</pre>

Each one, from low to high.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1270</b> FORK=0TO9:NEXTK,J,I</pre>

Paced by this delay.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1280</b> DEFUSR=&amp;HED7C:A=USR(0):A=USR2(0)</pre>

The enemies put on their game over faces; stores the high score.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1290</b> SOUND1,4:SOUND3,5:SOUND5,6</pre>

A low chord.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1300</b> FORI=0TO1500:NEXT:SOUND7,63</pre>

Lets it ring and goes silent.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1310</b> BEEP:RETURN</pre>

Beep and returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1320</b> S=PEEK(&amp;HF03E):IFS&lt;4THENRETURN</pre>

EVERY FOUR LEVELS. Nothing in the first three.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1330</b> IF((S-1)AND3)&lt;&gt;0THEN RETURN</pre>

Only after passing 4, 8, 12...

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1340</b> GOSUB820</pre>

Scrolls the screen down.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1350</b> AD=&amp;HF09C:AS=&amp;HF0BB</pre>

Where the place and the figure are written.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1360</b> POKEAD+1,&amp;H18:POKEAS,&amp;HD8</pre>

At the top, the heart (0xD8).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1370</b> FORI=0TO11:FORJ=1TO3</pre>

Twelve columns of three.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1380</b> POKEAD,I*2+1+J*&amp;H40</pre>

On rows 2, 4 and 6.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1390</b> A=USR6(0)</pre>

Draws it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1400</b> BEEP:NEXTJ,I</pre>

With a beep each.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1410</b> POKEAD+1,&amp;H1A:POKEAS,&amp;HDC</pre>

At the bottom, the flower (0xDC).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1420</b> FORI=0TO11:FORJ=0TO2</pre>

Another twelve columns of three.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1430</b> POKEAD,I*2+1+J*&amp;H40+&amp;H20</pre>

On rows 17, 19 and 21.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1440</b> A=USR6(0)</pre>

Draws it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1450</b> BEEP:NEXTJ,I</pre>

With its beep.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1460</b> POKEAD,&amp;HCC:POKEAD+1,&amp;H19:POKEAS,0:A=USR6(0)</pre>

The man, in the middle.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1470</b> FORI=0TO9:VPOKE&amp;H1948+I,PEEK(&amp;HD7B0+I):NEXT</pre>

Writes NICE PLAY!, kept at 0xD7B0.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1480</b> M1$="CEGECEGE":M2$="DFAFDFAF":M3$="O5"+M2$:M4$="O5"+M1$</pre>

The music.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1490</b> M5$="O2CRGRCRGR":M6$="CCCCCCCC":M7$="O2"+M6$:M8$="O3"+M6$:M9$="O6"+M6$</pre>

The bass and the ending.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1500</b> PLAY"O3"+M1$:PLAYM2$,M3$:PLAYM1$,M4$,M5$:PLAYM7$,M8$,M9$</pre>

The four bars: one voice, two, three and three.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1510</b> IFPLAY(0)=-1THEN1510:FORI=0TO999:NEXT</pre>

Waits for it to end, and a bit more.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1520</b> AD=&amp;HF03F:MET=PEEK(AD):IFMET&lt;3THEN MET=3</pre>

If fewer than three men were left, make it three.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1530</b> POKEAD,MET</pre>

Stores them.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1540</b> IF PEEK(&amp;HF03B)&gt;&amp;HFDTHENGOTO80</pre>

With 650,240 points or more it is over: back to the start without a word.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1550</b> POKE&amp;HF17C,0:RETURN</pre>

Removes Dramin.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1560</b> AD=&amp;HF09C:AS=&amp;HF2BA:POKEAD,PEEK(AS)</pre>

HE HAS GOT OUT THROUGH THE CEILING. Where the man is.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1570</b> AD=&amp;HF0BB:FORI=0TO2</pre>

Three times.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1580</b> PLAY"L15O6CEG"</pre>

C, E, G.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1590</b> POKEAD,&amp;HD8:A=USR6(0)</pre>

The man turns into a heart.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1600</b> FORJ=0TO80:NEXT</pre>

A pause.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1610</b> POKEAD,0:A=USR6(0)</pre>

And into the man again.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1620</b> FORJ=0TO80:NEXTJ,I:FORI=0TO800:NEXT</pre>

Another pause, and a longer one at the end.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1630</b> MET=PEEK(&amp;HF03F):IFMET=0THENRETURN</pre>

There is no bonus in the demo.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1640</b> MET=MET*2:FORI=1TOMET</pre>

A thousand points for each man, five hundred at a time.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1650</b> BEEP:DEFUSR=&amp;HDB14:A=USR(0):A=USR3(0)</pre>

Five hundred points, and writes them.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1660</b> FORJ=0TO20:NEXTJ,I</pre>

A pause.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1670</b> FORI=1TO20:BEEP</pre>

And ten thousand more.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1680</b> DEFUSR=&amp;HDB14:A=USR(0):A=USR3(0)</pre>

Also five hundred at a time.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1690</b> FORJ=0TO20:NEXTJ,I</pre>

A pause.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1700</b> IFWA=1THENPOKE&amp;HF03E,0:WA=0</pre>

It never happens, because nobody sets WA to 1: it went back to level 1.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1710</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1720</b> AD=&amp;HF0BB:POKEAD,4</pre>

GIVING UP. Figure 4: the man with his eyes shut.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1730</b> AD=&amp;HF09C:AS=&amp;HF2BA:POKEAD,PEEK(AS):POKEAD+1,PEEK(AS+1)-&amp;HD8</pre>

In his place.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1740</b> A=USR6(0)</pre>

Draws it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1750</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1760</b> POKE&amp;HF2DF,50</pre>

THE DEMO, in four parts. Fifty bombs.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1770</b> AD=&amp;HF2FA:POKEAD,&amp;H0:POKEAD+1,&amp;HD8</pre>

The script of key presses starts at 0xD800.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1780</b> Z0=&amp;HAC:Z1=&amp;HF2:Z2=&amp;HB5:Z3=&amp;HF1:Z4=7:GOSUB1900</pre>

First part: the man at the bottom centre and a Bokepin halfway up, going left.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1790</b> A=USR1(0):A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

Plays it; if somebody has pressed, to the menu.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1800</b> Z0=&amp;HAC:Z1=&amp;HF2:Z2=&amp;HAC:Z3=&amp;HF0:Z4=5:GOSUB1900</pre>

Second part: the Bokepin comes from the top centre, going down.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1810</b> A=USR1(0):IF PEEK(&amp;HF2FA)=&amp;HECTHENBEEP:GOSUB1560</pre>

Plays it, and if it has ended by getting out through the ceiling (the script stops at 0xD8EC), the hearts.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1820</b> A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

If somebody has pressed, to the menu.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1830</b> Z0=&amp;HAB:Z1=&amp;HF2:Z2=0:GOSUB1900</pre>

Third part: the man one column further left and the Bokepins in their usual places.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1840</b> AD=&amp;HF2FA:POKEAD,&amp;HF0:POKEAD+1,&amp;HD8</pre>

Its script is at 0xD8F0.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1850</b> A=USR1(0):A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

Plays it; if somebody has pressed, to the menu.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1860</b> Z0=&amp;HAC:Z1=&amp;HF2:Z2=0:GOSUB1900:POKE&amp;HF1DD,6:POKE&amp;HF1FD,4</pre>

Fourth part: the two Bokepins leave diagonally downwards.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1870</b> AD=&amp;HF17A:POKEAD,&amp;H6A:POKEAD+1,&amp;HF0:POKEAD+2,&amp;H50</pre>

And with Dramin.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1880</b> A=USR1(0):A=PEEK(&amp;HF0DA):IFA&lt;3THEN RETURN</pre>

Plays it; if somebody has pressed, to the menu.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1890</b> GOTO1760</pre>

And again from the first one.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1900</b> GOSUB770:AD=&amp;HF2BA:POKEAD,Z0:POKEAD+1,Z1:POKEAD+2,&amp;H20</pre>

Prepares the part and puts the man where Z0 and Z1 say.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1910</b> IFZ2=0THENRETURN</pre>

Without Z2, the Bokepins stay in their places.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1920</b> AD=&amp;HF1DA:POKEAD,Z2:POKEAD+1,Z3:POKEAD+3,Z4:RETURN</pre>

With it, the first one, where Z2 and Z3 say and heading where Z4 says.


## Philips's, 101 lines

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>10</b> BLOAD"CAS:"</pre>

Loads the sprites and the routine that uploads them at 0xD000, without running it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>20</b> DEFUSR0=&amp;HD100:DEFUSR1=&amp;H41:DEFUSR2=&amp;H44</pre>

USR0, the sprite routine; USR1 and USR2, two BIOS ones: turn the screen off (0x41) and on (0x44).

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>30</b> J=16</pre>

The step from one sprite to the next.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>40</b> COLOR15,1,1:SCREEN 2,2:A=USR0(0):A=USR1(0)</pre>

All black, SCREEN 2 with 16 x 16 sprites; uploads them and turns the screen off so that the drawing is not seen.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>50</b> FORI=1TO100:X=RND(TIME)*256:Y=RND(TIME)*192:PSET(X,Y),RND(TIME)*15:NEXT</pre>

A hundred random dots in random colours: the stars. RND depends on the computer's clock.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>55</b> GOSUB180</pre>

Draws the lettering.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>60</b> GOSUB2000:A=USR2(0):I=0:K=20</pre>

Starts the noise, turns the screen on and sets the ball's position to zero; K is not used.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>65</b> FORI=0TO7:VPOKE&amp;H1B03+I*4,4:NEXT</pre>

The sprites, blue.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>70</b> FORI=0TO112:GOSUB80:NEXTI:GOTO1000</pre>

The ball crosses diagonally to the centre, drawn twice per step; then goes on at 1000.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>80</b> VPOKE&amp;H1B00,I:VPOKE&amp;H1B01,I:VPOKE&amp;H1B02,0</pre>

The ball is four sprites. Top left, at (I,I), with the first drawing.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>90</b> VPOKE&amp;H1B04,I+J:VPOKE&amp;H1B05,I:VPOKE&amp;H1B06,8</pre>

Bottom left.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>100</b> VPOKE&amp;H1B08,I:VPOKE&amp;H1B09,I+J:VPOKE&amp;H1B0A,4</pre>

Top right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>110</b> VPOKE&amp;H1B0C,I+J:VPOKE&amp;H1B0D,I+J:VPOKE&amp;H1B0E,12</pre>

Bottom right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>120</b> VPOKE&amp;H1B02,16:VPOKE&amp;H1B06,24:VPOKE&amp;H1B0A,20:VPOKE&amp;H1B0E,28:RETURN</pre>

All four with the second drawing: that makes it look as if it turns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>180</b> REM PHILIPS</pre>

The lettering starts here: PHILIPS MSX.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>190</b> PI=VAL("3.1415926")</pre>

The number pi, for the arcs.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>200</b> X=10:Y=20</pre>

Where the first letter starts.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>210</b> PSET(X,Y),15</pre>

The P: its starting point.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>220</b> DRAW "D32R6U14R8":CIRCLE(14+X,9+Y),9,15,1.5*PI,.5*PI:LINE(X,Y)-(X+14,Y),15:PSET(X+12,Y+12),15:DRAW"L6U6R6":CIRCLE(X+12,Y+9),3,15,1.5*PI,.5*PI:PAINT(X+1,Y+1),15</pre>

The P: the stem, the outer arc, the hole and the inner arc, and fills it in.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>230</b> X=X+28</pre>

28 pixels to the right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>240</b> PSET(X,Y),15</pre>

The H: its starting point.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>250</b> DRAW"D32R6U14R8D14R6U32L6D12L8U12L6":PAINT(X+1,Y+1),15</pre>

The H, in one go, and fills it in.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>256</b> X=X+25:PSET(X,Y),15</pre>

25 pixels to the right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>270</b> DRAW"D32R6U32L6":PAINT(X+1,Y+1),15</pre>

The I.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>280</b> X=X+11:PSET(X,Y),15</pre>

11 pixels to the right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>290</b> DRAW"D32R20U6L14U26L6":PAINT(X+1,Y+1),15</pre>

The L.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>300</b> X=X+25:PSET(X,Y),15</pre>

25 pixels to the right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>310</b> DRAW"D32R6U32L6":PAINT(X+1,Y+1),15</pre>

The second I.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>320</b> X=X+11:PSET(X,Y),15</pre>

11 pixels to the right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>330</b> DRAW "D32R6U14R8":CIRCLE(14+X,9+Y),9,15,1.5*PI,.5*PI:LINE(X,Y)-(X+14,Y),15:PSET(X+12,Y+12),15:DRAW"L6U6R6":CIRCLE(X+12,Y+9),3,15,1.5*PI,.5*PI:PAINT(X+1,Y+1),15</pre>

The second P, the same as line 220.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>340</b> X=X+36:Y=Y+9</pre>

On to the S, which is drawn from the centre of its top arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>350</b> CIRCLE(X,Y),9,15,0,1.5*PI</pre>

The S: the outer top arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>360</b> CIRCLE(X,Y+13),4,15,1.2*PI,.5*PI</pre>

The inner bottom arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>370</b> CIRCLE(X,Y+13),10,15,1.1*PI,PI/2</pre>

The outer bottom arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>380</b> CIRCLE(X,Y),3,15,0,1.5*PI</pre>

The inner top arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>390</b> LINE(X+4,Y)-(X+9,Y),15</pre>

Closes the top end.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>400</b> LINE(X-10,Y+14)-(X-4,Y+14),15</pre>

Closes the bottom end.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>410</b> PAINT(X,Y-5),15</pre>

Fills in the S.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>420</b> X=X+30:Y=Y-9</pre>

30 pixels to the right: the second word.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>430</b> PSET(X,Y),15</pre>

The M: its starting point.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>440</b> DRAW"D32R6U22"</pre>

The left stem.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>450</b> LINE(X+6,Y+10)-(X+12,Y+17),15</pre>

The underside of the middle V, going down.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>460</b> LINE(X+12,Y+17)-(X+15,Y+17),15</pre>

The bottom of the V.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>470</b> LINE(X+15,Y+17)-(X+21,Y+11),15</pre>

And going up.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>480</b> PSET(X+22,Y+10),15</pre>

On to the right stem.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>490</b> DRAW"D22R6U32L6"</pre>

The right stem.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>500</b> LINE(X+22,Y)-(X+14,Y+9),15</pre>

The top side of the V, on the right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>510</b> LINE(X,Y)-(X+6,Y),15</pre>

The top edge of the left stem.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>520</b> LINE(X+6,Y)-(X+14,Y+9),15</pre>

The top side of the V, on the left.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>530</b> PAINT(X+1,Y+1),15</pre>

Fills in the M.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>540</b> X=X+43:Y=Y+9</pre>

On to the second S.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>550</b> CIRCLE(X,Y),9,15,0,1.5*PI</pre>

The second S, the same as the first: the outer top arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>560</b> CIRCLE(X,Y+13),4,15,1.2*PI,.5*PI</pre>

The inner bottom arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>570</b> CIRCLE(X,Y+13),10,15,1.1*PI,PI/2</pre>

The outer bottom arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>580</b> CIRCLE(X,Y),3,15,0,1.5*PI</pre>

The inner top arc.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>590</b> LINE(X+4,Y)-(X+9,Y),15</pre>

Closes the top end.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>600</b> LINE(X-10,Y+14)-(X-4,Y+14),15</pre>

Closes the bottom end.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>610</b> PAINT(X,Y-5),15</pre>

Fills in the S.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>620</b> X=X+13:Y=Y-9</pre>

On to the X.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>630</b> LINE(X,Y)-(X+6,Y),15</pre>

The X, all straight lines: top left.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>640</b> LINE(X,Y)-(X+6,Y+16),15</pre>

The left side, down to the centre.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>650</b> LINE(X,Y+32)-(X+6,Y+16),15</pre>

And from the bottom.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>660</b> LINE(X,Y+32)-(X+6,Y+32),15</pre>

Bottom left.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>670</b> LINE(X+6,Y+32)-(X+10,Y+22),15</pre>

The bottom notch, going up.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>680</b> LINE(X+10,Y+22)-(X+14,Y+32),15</pre>

And going down.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>690</b> LINE(X+14,Y+32)-(X+20,Y+32),15</pre>

Bottom right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>700</b> LINE(X+20,Y+32)-(X+14,Y+16),15</pre>

The right side, up to the centre.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>710</b> LINE(X+14,Y+16)-(X+20,Y),15</pre>

And up to the top.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>720</b> LINE(X+20,Y)-(X+14,Y),15</pre>

Top right.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>730</b> LINE(X+14,Y)-(X+10,Y+10),15</pre>

The top notch, going down.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>740</b> LINE(X+10,Y+10)-(X+6,Y),15</pre>

And going up.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>750</b> PAINT(X+1,Y+1),15</pre>

Fills in the X.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>760</b> FORI=0TO16</pre>

Seventeen black lines.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>770</b> LINE(0,Y+1+I*2)-(255,Y+1+I*2),1:NEXT</pre>

Every other row, side to side: the letters end up striped.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>780</b> OPEN"GRP:A"FOROUTPUTAS1</pre>

To write letters on top of the drawing.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>790</b> PSET(100,80),POINT(100,80)</pre>

Moves the pen to (100,80) without changing the dot.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>800</b> PRINT#1,"PRESENTA"</pre>

Writes PRESENTA ("presents").

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>810</b> REM A$="TITULO DEL PROGRAMA"</pre>

Left over from the template: the program title goes here.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>820</b> A$="DIZZY BALLON"</pre>

The title, one O short: BALLON instead of BALLOON.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>830</b> X=127-LEN(A$)*4</pre>

To centre it.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>850</b> PSET(X,160),POINT(X,160):PRINT#1,A$:CLOSE1:RETURN</pre>

Writes it at the bottom and returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1000</b> FORX=1TO50:GOSUB80:NEXTX:H=1:I=112:GOSUB3000</pre>

Waits, turning in the centre; the second noise plays.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1010</b> GOSUB1080:I=I+H:H=H+.2:IFI&gt;240THEN1040ELSE1010</pre>

The ball leaves to the right, faster and faster, up to column 240.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1040</b> FORI=&amp;H1B00TO&amp;H1B20:VPOKEI,0:NEXTI:GOTO3080</pre>

Removes the sprites and goes to load the game.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1080</b> VPOKE&amp;H1B01,I:VPOKE&amp;H1B02,0</pre>

Like line 80, but the height no longer changes.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1090</b> VPOKE&amp;H1B05,I:VPOKE&amp;H1B06,8</pre>

The bottom left one.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1100</b> VPOKE&amp;H1B09,I+J:VPOKE&amp;H1B0A,4</pre>

The top right one.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1110</b> VPOKE&amp;H1B0D,I+J:VPOKE&amp;H1B0E,12</pre>

The bottom right one.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>1120</b> VPOKE&amp;H1B02,16:VPOKE&amp;H1B06,24:VPOKE&amp;H1B0A,20:VPOKE&amp;H1B0E,28:RETURN</pre>

The second drawing.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2000</b> SOUND0,255:SOUND2,255:SOUND4,255</pre>

The first sound: the three tones.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2005</b> SOUND8,16:SOUND9,16:SOUND10,16</pre>

Envelope volume on the three channels.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2010</b> SOUND7,248:SOUND6,15</pre>

The three tones on; the noise, period 15, is never turned on.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2020</b> SOUND12,2</pre>

A short envelope.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2030</b> SOUND13,10</pre>

And repeats forever, down and up.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>2070</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3000</b> SOUND7,240:SOUND6,31</pre>

The second sound: adds noise, on channel A.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3010</b> SOUND0,60:SOUND2,255:SOUND4,255</pre>

The three tones.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3020</b> SOUND12,155</pre>

A long envelope.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3030</b> SOUND13,9</pre>

That goes down just once.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3070</b> RETURN</pre>

Returns.

<pre style="white-space:pre-wrap;overflow-wrap:anywhere;border-left:3px solid #f77;padding:4px 0 4px 12px;margin:28px 0 0"><b>3080</b> RUN"CAS:"</pre>

Loads the next file on the tape, the game program, and runs it.
