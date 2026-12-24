# Secretos y fallos

## La hoja de los puntos miente

![la hoja](../imagenes/hoja_puntos.png)

Dice que el Flatter da 50 puntos, y el Gyolon y la Fireball, 200. **Dan 10, 50 y 50** (0xE383, 0xE0E4 y 0xDD93).

## Un bicho dentro del fuego

![el final con la bola de fuego](../imagenes/final_fireball.gif)

![el bicho](../imagenes/cosa_fireball_final.png)

Al acabar la partida, los enemigos que quedan cambian de cara. Y la bola de fuego deja ver lo que lleva dentro: **un bicho con cuernos y patas**. No sale en ningún otro momento (`caras_del_final`, 0xED7C).

![el final con Gyolon](../imagenes/final_gyolon.gif) ![el final con Dramin](../imagenes/final_dramin.gif)

*Los otros dos finales.*

![Fireball](../imagenes/final_fireball.png) ![Gyolon](../imagenes/final_gyolon.png) ![Dramin](../imagenes/final_dramin.png)

## Dramin vuelve de entre los muertos

Cuando pone un huevo, a Dramin le cambia la cara, y hay una rutina para devolvérsela. **Esa rutina no mira si sigue vivo.** Si lo matas con el huevo todavía entero y arriba, lo resucita (`cara_de_dramin`, 0xE612). Los 500 puntos se cobran, y se puede repetir.

## Un final casi imposible de ver

En la línea 1540 del programa hay un final por puntos. Si tienes **650.240 o más**, el juego vuelve a la demostración, sin decir nada.

Pero solo lo mira cada cuatro niveles. Y al llegar a 655.360 los puntos vuelven a cero. Hay que caer justo en esos últimos cinco mil: lo normal es pasárselos y **seguir sin fin**.

Lo hemos comprobado poniendo los puntos a mano.

## El globo que deja de obedecer

En los primeros dieciséis niveles, el disparo y una dirección llevan el globo. **Desde el 17, no** (`lleva_globo`, 0xEA5B). La hoja de las teclas no lo avisa.

## Tres sonidos que no suenan

Al salir un Bokepin, un Flatter o un Gyolon tenía que oírse algo. Pero en los tres sitios la instrucción **mira la marca del sonido en lugar de ponerla** (0xE0C5, 0xE189 y 0xE364).

## Cosas menores

- **El nivel 100 se lee «A0»** (0xDB81).
- **El Bokepin vuelve riéndose**: al salir se le ve un instante la cara que pone al final de la partida (0xE17B).
- **La bola que no descansa**: se para cada pocos pasos, salvo que el azar le dé un cero. Entonces se mueve 254 turnos seguidos (0xDDF0).
- **Lo que no usa nadie**: otra manera de mover el globo, que se cambia a sí misma una instrucción (0xE250), un letrero (0xEEC7) y varias líneas del BASIC.
- **Media rutina repetida**: el fichero de los textos lleva dentro el final del código del juego. Se grabó con lo que había en la memoria.
