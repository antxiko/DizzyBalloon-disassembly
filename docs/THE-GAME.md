# The game

A man is locked in a room, and **the only way out is through the ceiling**.

![level 1](imagenes/nivel_01.gif)

*Level 1, in full. It is played by a program that only presses keys (`tools/jugador.py`).*

The ceiling is 24 bricks. To break one you have to **kill a creature with a bomb**: the one above it breaks. The man is two cells wide, so you need **two bricks in a row**. And then you have to climb.

## The bombs

![underneath](imagenes/bomba_debajo.gif) ![upwards](imagenes/bomba_arriba.gif)

- **Down** puts a bomb underneath, and the man stays on top. It uses none up.
- **The button** throws it upwards, and uses one of those shown by PO.

The fuse is a clock that empties. The explosion kills the creatures **and you as well**.

![on the head](imagenes/en_la_cabeza.gif)

*If the bomb is riding on a creature when it goes off, you get 200 points more.*

## How to climb

- **On top of a creature.** You can ride on its head and nothing happens.
- **On mushrooms.** If the bomb kills nobody, it leaves a mushroom in its place, even in mid-air. It works as a step.
- **By balloon.**

![the plant](imagenes/planta.gif) ![the balloon](imagenes/globo.gif)

Each blow to the ceiling drops a piece of rubble. A plant grows from it, and when it is in flower, **down brings out a balloon**. Riding it, the button and a direction steer it.

## The controls

| | |
|---|---|
| left and right | walk |
| up and the diagonals | jump |
| down | lay a bomb, or bring the balloon out of a flower |
| space or button | throw a bomb |
| ESC | pause |
| RETURN | give up, and lose a man |

![walking](imagenes/anda.gif)

![the short jump](imagenes/salta_corto.gif) ![the long jump](imagenes/salta_largo.gif)

**There are two jumps.** From a standstill you get the short one. If you were already pushing, you get the long one, twice as high and as wide. The game does not explain it anywhere (`empieza_salto`, 0xE813).

![the pause](imagenes/pausa.gif)

*The pause is called TEA TIME.*

## Losing

![a Bokepin on top](imagenes/muerte_bokepin.gif) ![the explosion](imagenes/muerte_explosion.gif) ![giving up](imagenes/rendirse.gif)

![a Fireball](imagenes/muerte_fireball.gif) ![a Gyolon](imagenes/muerte_gyolon.gif) ![the puddle](imagenes/muerte_charco.gif)

**Touching a creature sideways does not kill you: it pushes you** to the wall, and there it crushes you. They kill if they fall on top.

![pushed](imagenes/empuja.gif)

*Pushed to the wall. To show it, the creature was placed by hand.*

You start with three men and ten bombs. Each level gives one more man, up to four, and five bombs.

## The menu and the demo

![the menu](imagenes/menus.gif) ![the demo](imagenes/demo.gif)

You can start at level 1, 5 or 17, and choose between three speeds. Number 1 is the fastest.
