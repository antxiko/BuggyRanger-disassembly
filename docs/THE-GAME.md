# The game

![the loading screen](imagenes/carga.png)

*The loading screen, drawn from the tape's data (`portada1.asm`).*

A buggy with a turret crosses a ruined city from left to right. There are three phases of two zones each, and you have to reach the end with energy and fuel left. **The buggy never stops, and the turret comes off and flies on its own**: getting through depends on using it well.

![starting](imagenes/empezar.gif)

## The keys

| | Keyboard | Joystick |
|---|---|---|
| Left, right, down, up | 7, 8, 9 and 0 | stick |
| Fire | space | any button |
| Release the turret; once released, throw a grenade | 6 | up |
| Pause | STOP | |
| Back to the menu | ESC | |

They can be changed in the menu. After leaving with ESC, **CONTINUAR (continue) picks the game up where it was**.

![the menu](imagenes/menu_redefinir.gif)

*START, CONTINUE, REDEFINE, STOP to pause and ESC for the menu.*

## Driving the buggy

Each direction does two things: **the first press aims the turret and, if it was already aiming there, the buggy obeys**.

- **Right** speeds up, to 8 at most. **Left** brakes, and never below 2.
- **Up** jumps on the spot. **Up and right** jumps forward, further the faster you go.

![speeding up and braking](imagenes/correr.gif)

![the jumps](imagenes/saltos.gif)

## The turret

![the turret](imagenes/torreta.gif)

- Once released it flies with the directions and fires all eight ways.
- Grenades can only be thrown with it released, and you need their box first.
- **To dock it again**, just bring it close to its seat.
- Cans, barrels and missiles **cannot be picked up with the turret released**.

![the shots](imagenes/disparos.gif)

## Energy, fuel and lives

- Three lives. You lose one when energy or fuel runs out, and go back to the last checkpoint with everything full.
- A full tank lasts 2,016 turns of the game. **Going slowly you do not make it**: at minimum speed that is 4,032 dots of road, and the shortest zone is about 6,000 long.
- **Nothing is refilled** between zones or phases.

![the dashboard](imagenes/salpicadero_estados.png)

![out of fuel](imagenes/sin_combustible.gif)

![out of energy](imagenes/muerte.gif)

![the last life](imagenes/partida_perdida.gif)

*Almost every scene on this site is reached by writing the zone, the place or the enemy into the game's memory. There is no full playthrough.*
