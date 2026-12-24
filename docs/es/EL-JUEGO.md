# El juego

Un hombre está encerrado en una habitación, y **solo se sale por el techo**.

![el nivel 1](../imagenes/nivel_01.gif)

*El nivel 1, entero. Lo juega un programa que solo pulsa teclas (`tools/jugador.py`).*

El techo son 24 ladrillos. Para romper uno hay que **matar a un bicho con una bomba**: se rompe el que tiene encima. El hombre ocupa dos casillas de ancho, así que hacen falta **dos ladrillos seguidos**. Y después hay que subir.

## Las bombas

![debajo](../imagenes/bomba_debajo.gif) ![hacia arriba](../imagenes/bomba_arriba.gif)

- **Abajo** pone una bomba debajo, y el hombre se queda encima. No gasta.
- **El disparo** la lanza hacia arriba, y gasta una de las que marca PO.

La mecha es un reloj que se vacía. La explosión mata a los bichos **y también a ti**.

![en la cabeza](../imagenes/en_la_cabeza.gif)

*Si la bomba va montada en un bicho cuando estalla, hay 200 puntos más.*

## Cómo subir

- **Encima de un bicho.** Se puede ir montado en su cabeza sin que pase nada.
- **Por las setas.** Si la bomba no mata a nadie, deja una seta en su sitio, aunque sea en el aire. Hace de escalón.
- **En globo.**

![la planta](../imagenes/planta.gif) ![el globo](../imagenes/globo.gif)

Cada golpe al techo suelta un cascote. Del cascote brota una planta, y cuando está en flor, **con abajo sale un globo**. Montado en él, el disparo y una dirección lo llevan.

## Los controles

| | |
|---|---|
| izquierda y derecha | andar |
| arriba y las diagonales | saltar |
| abajo | poner una bomba, o sacar el globo de una flor |
| espacio o botón | lanzar una bomba |
| ESC | pausa |
| RETURN | rendirse, y perder un hombre |

![andar](../imagenes/anda.gif)

![el salto corto](../imagenes/salta_corto.gif) ![el salto largo](../imagenes/salta_largo.gif)

**Hay dos saltos.** Parado sale el corto. Si ya se venía empujando, sale el largo, el doble de alto y de ancho. El juego no lo explica en ningún sitio (`empieza_salto`, 0xE813).

![la pausa](../imagenes/pausa.gif)

*La pausa se llama TEA TIME, la hora del té.*

## Perder

![un Bokepin encima](../imagenes/muerte_bokepin.gif) ![la explosión](../imagenes/muerte_explosion.gif) ![rendirse](../imagenes/rendirse.gif)

![una Fireball](../imagenes/muerte_fireball.gif) ![un Gyolon](../imagenes/muerte_gyolon.gif) ![el charco](../imagenes/muerte_charco.gif)

**Tocar un bicho de lado no mata: te empuja** hasta la pared, y ahí te aplasta. Matan si caen encima.

![empujado](../imagenes/empuja.gif)

*Empujado hasta la pared. Para verlo se ha puesto el bicho a mano.*

Se empieza con tres hombres y diez bombas. Cada nivel da un hombre más, hasta cuatro, y cinco bombas.

## El menú y la demostración

![el menú](../imagenes/menus.gif) ![la demostración](../imagenes/demo.gif)

Se puede empezar en el nivel 1, en el 5 o en el 17, y elegir entre tres velocidades. La 1 es la más rápida.
