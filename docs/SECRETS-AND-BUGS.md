# Secrets and bugs

## The SPEED that carries a life

There are two SPEEDs that look the same. One drops bombs; the other does not, and when destroyed it **leaves a heart that gives a life**. It is the only way to earn them, and there are eleven in the whole game.

![the heart](imagenes/speed_corazon.gif)

## The turret that lets itself go

Every now and then, without touching anything, the turret flies off or a grenade falls.

![the turret lets itself go](imagenes/torreta_sola.gif)

The game asks the sound chip for the state of the joystick, and then reads it. If the interrupt that plays the effects comes in right between the two, the chip is left pointing at something else, which is zero. And zero means **everything pressed at once** (0xCE8E in `juego.asm`). On our emulator it happens every five or six minutes. We have not checked it on a real MSX.

## The extra life at 650,000 points, which never comes

The program keeps a second count of points just to give a life at 650,000 (0xC5D6). But the main count **is capped at that very number**: the sum that would get there is rejected whole, before the life is looked at. Both are always equal, so it is never given.

And if the sum is very big, the cap does not see it: with 640,000 points, taking a 50,000 EXTRA leaves 34,640.

## The review sheets are crossed

The table that says what each figure is does not match the sheets (0xAAC8 and 0xAB27):

| You destroy | It counts as | You get | Its sheet says |
|---|---|---|---|
| A mine | floating gunner | 6,000 | 2,500 |
| A gunner | FLIP-FLIP | 4,000 | 6,000 |
| A FLIP-FLIP | three gunners, one per piece | 18,000 | 4,000 |
| A water pump | mine | 2,500 | 2,000 |

**The water pump sheet is always 0**: it was given the rubble, which cannot be broken.

## Others

- **Letting go of STOP does not end the pause.** You have to press another key.
- **With the joystick, up releases the turret.** When the bits are put in order, the one for up also stays in the place of the second fire. It may be an oversight or a way to manage with a single button: the code does not make it clear.
- **The dashboard messages can only write letters.** "ESTAS MUERTO !!" (you are dead) is shown without the exclamation marks.
- **The GH-121 loses its last 1** on its sheet: it falls outside the window.
- **Twelve messages that never come up**, and a forgotten "PRUEBA DE IMPRESION" (printing test). They are in [the texts](THE-TEXTS.html).
- **Leftovers of other programs** behind the screens and in the middle of the game. We do not know which.

We have found no hidden messages, cheats or codes.
