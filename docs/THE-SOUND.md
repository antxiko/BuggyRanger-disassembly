# The sound

**There is no music.** There are eleven effects; the tape holds thirty, and nobody asks for the other nineteen. That collection is the same as in *El Capitán Trueno*, byte for byte.

The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX. The addresses are in `juego.asm`.

| | |
|---|---|
| Firing (0xB349) | <audio controls src="audio/son_bala.mp3"></audio> |
| Throwing a grenade (0xB492) | <audio controls src="audio/son_granada.mp3"></audio> |
| Something destroyed (0xB42A) | <audio controls src="audio/son_explosion.mp3"></audio> |
| An enemy fires (0xB2B1) | <audio controls src="audio/son_enemigo_tira.mp3"></audio> |
| Crashing (0xB30F) | <audio controls src="audio/son_golpe.mp3"></audio> |
| Jumping (0xB433) | <audio controls src="audio/son_salto.mp3"></audio> |
| Releasing the turret (0xB4D3) | <audio controls src="audio/son_suelta.mp3"></audio> |
| Docking it (0xB516) | <audio controls src="audio/son_acopla.mp3"></audio> |
| Picking something up (0xB276) | <audio controls src="audio/son_premio.mp3"></audio> |
| Counting the points (0xB267) | <audio controls src="audio/son_parcial.mp3"></audio> |
| The total, and the phase sign (0xB24A) | <audio controls src="audio/son_total.mp3"></audio> |
