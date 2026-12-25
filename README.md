# TUMIKI Fighters for MiSTer (Pinedra)

[TUMIKI Fighters](https://github.com/M-HT/tumiki_fighters), the sticky 2D shooter by Kenta Cho (ABA Games, 2004), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC.*

## Playing

Shoot the toys down, catch their pieces: they stick to your plane and shoot with it. Only bullets destroy you.

| | Pad | Keyboard |
|---|---|---|
| Move | D-pad or left stick | Arrows |
| Shoot, start | A, Y | Z |
| Slow down, pull the pieces in | B, X | X |
| Pause | Start | P |
| Back to the title | Select, while paused | |
| Quit | MiSTer's menu | Esc |

An extra plane comes at 200,000 points, then at 500,000 and every 500,000 after that. The scores (`tf.prf`) are kept in `games/pinedra/tumiki`, on the drive Pinedra Collection uses for its games.

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused game.
- Scores are saved at each game over, first thing on leaving, and never half written.
- A shorter sound buffer.

`bulletml_d.cpp` is new: the C functions through which the game, in D, uses the C++ library libBulletML.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
TUMIKI Fighters is by Kenta Cho, the version for D 2 and SDL2 by M-HT, libBulletML by shinichiro.h. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-TUMIKI-Fighters.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.
