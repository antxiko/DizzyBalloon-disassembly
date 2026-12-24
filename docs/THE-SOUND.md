# The sound

The MP3s come from running the tape and synthesising what it writes to the sound chip: they are not recorded from an MSX.

## Tunes and scenes

BASIC plays them.

| | |
|---|---|
| NICE PLAY! | <audio controls src="audio/nice_play.mp3"></audio> |
| Out through the ceiling | <audio controls src="audio/sale_por_el_techo.mp3"></audio> |
| The points of the prize | <audio controls src="audio/premio.mp3"></audio> |
| Next level | <audio controls src="audio/sube_de_nivel.mp3"></audio> |
| One man less | <audio controls src="audio/hombre_menos.mp3"></audio> |
| The end of the game | <audio controls src="audio/final_de_partida.mp3"></audio> |
| The Philips presentation | <audio controls src="audio/presentacion.mp3"></audio> |

## The effects

The machine code plays them. In the game they last one step, less than a tenth of a second; here they are repeated three times.

| | |
|---|---|
| Walking, one foot | <audio controls src="audio/efecto_pie_1.mp3"></audio> |
| Walking, the other | <audio controls src="audio/efecto_pie_2.mp3"></audio> |
| Jumping | <audio controls src="audio/efecto_salto.mp3"></audio> |
| A creature bounces | <audio controls src="audio/efecto_rebote.mp3"></audio> |
| The fuse | <audio controls src="audio/efecto_bomba.mp3"></audio> |
| The explosion | <audio controls src="audio/efecto_explosion.mp3"></audio> |
| A creature bursts | <audio controls src="audio/efecto_reventar.mp3"></audio> |
| The puddle | <audio controls src="audio/efecto_charco.mp3"></audio> |
| A whole bomb, with its fuse | <audio controls src="audio/bomba_entera.mp3"></audio> |

The note of the bounce is random. And at each step **a single effect sounds, the most important one** (`un_sonido`, 0xEF26).
