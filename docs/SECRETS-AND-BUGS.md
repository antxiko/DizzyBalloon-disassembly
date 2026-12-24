# Secrets and bugs

## The score sheet lies

![the sheet](imagenes/hoja_puntos.png)

It says the Flatter gives 50 points, and the Gyolon and the Fireball, 200. **They give 10, 50 and 50** (0xE383, 0xE0E4 and 0xDD93).

## A creature inside the fire

![the end with the fireball](imagenes/final_fireball.gif)

![the creature](imagenes/cosa_fireball_final.png)

When the game ends, the enemies left change their faces. And the fireball shows what it has inside: **a creature with horns and legs**. It does not appear at any other time (`caras_del_final`, 0xED7C).

![the end with Gyolon](imagenes/final_gyolon.gif) ![the end with Dramin](imagenes/final_dramin.gif)

*The other two endings.*

![Fireball](imagenes/final_fireball.png) ![Gyolon](imagenes/final_gyolon.png) ![Dramin](imagenes/final_dramin.png)

## Dramin returns from the dead

When it lays an egg, Dramin's face changes, and there is a routine to give it back. **That routine does not check whether it is still alive.** Kill it while the egg is still whole and high up, and it is resurrected (`cara_de_dramin`, 0xE612). You get the 500 points, and you can do it again.

## An ending nearly impossible to see

Line 1540 of the program holds an ending by points. If you have **650,240 or more**, the game goes back to the demo, without a word.

But it only checks every four levels. And at 655,360 the points go back to zero. You have to land right in those last five thousand: normally you go past them and **play on for ever**.

We checked it by setting the points by hand.

## The balloon that stops obeying

In the first sixteen levels, the button and a direction steer the balloon. **From 17 on, they do not** (`lleva_globo`, 0xEA5B). The key sheet gives no warning.

## Three sounds that do not sound

When a Bokepin, a Flatter or a Gyolon comes out you should hear something. But in all three places the instruction **looks at the mark for the sound instead of setting it** (0xE0C5, 0xE189 and 0xE364).

## Smaller things

- **Level 100 reads "A0"** (0xDB81).
- **The Bokepin comes back laughing**: as it appears you see for an instant the face it makes at the end of the game (0xE17B).
- **The ball that never rests**: it stops every few steps, unless chance gives it a zero. Then it moves 254 turns in a row (0xDDF0).
- **What nobody uses**: another way of moving the balloon, which changes one of its own instructions (0xE250), a sign (0xEEC7) and several lines of BASIC.
- **Half a routine repeated**: the file with the texts holds the end of the game's code. It was recorded with whatever was in memory.
