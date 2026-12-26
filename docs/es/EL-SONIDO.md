# El sonido

**No hay música.** Son once efectos; en la cinta hay treinta, y los otros diecinueve no los pide nadie. Esa colección es la misma que la de *El Capitán Trueno*, byte a byte.

Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX. Las direcciones son de `juego.asm`.

| | |
|---|---|
| Disparar (0xB349) | <audio controls src="../audio/son_bala.mp3"></audio> |
| Tirar una granada (0xB492) | <audio controls src="../audio/son_granada.mp3"></audio> |
| Algo destruido (0xB42A) | <audio controls src="../audio/son_explosion.mp3"></audio> |
| Un enemigo dispara (0xB2B1) | <audio controls src="../audio/son_enemigo_tira.mp3"></audio> |
| Chocar (0xB30F) | <audio controls src="../audio/son_golpe.mp3"></audio> |
| Saltar (0xB433) | <audio controls src="../audio/son_salto.mp3"></audio> |
| Soltar la torreta (0xB4D3) | <audio controls src="../audio/son_suelta.mp3"></audio> |
| Acoplarla (0xB516) | <audio controls src="../audio/son_acopla.mp3"></audio> |
| Coger algo (0xB276) | <audio controls src="../audio/son_premio.mp3"></audio> |
| La cuenta de los puntos (0xB267) | <audio controls src="../audio/son_parcial.mp3"></audio> |
| El total, y el rótulo de la fase (0xB24A) | <audio controls src="../audio/son_total.mp3"></audio> |
