# TUMIKI Fighters for MiSTer (Pinedra)

[TUMIKI Fighters](https://github.com/M-HT/tumiki_fighters), the sticky 2D shooter by Kenta Cho (ABA Games, 2004), on the MiSTer FPGA with [Pinedra Collection](https://github.com/pinedra-collection/collection). An unofficial port; the game is free and included.

> **A fan port.** It is made with respect for the independent spirit of the game and the work of its author. Its aim is to help more people discover titles that are usually known only to players in Japan.

![Two moments of the game](screenshot.png)

*Pictures from the same code built for the PC. [En français plus bas.](#en-français)*

It is not part of Pinedra Collection and not made by ABA Games: please report problems with it [here](https://github.com/sukoshi1507/tumiki-pinedra/issues).

## Installing

You need a MiSTer with Pinedra Collection installed and set up (`pinedra_setup` run once).

**With update_all** (keeps it up to date):

1. Download [`downloader_tumiki_pinedra.ini`](https://github.com/sukoshi1507/tumiki-pinedra/releases/latest/download/downloader_tumiki_pinedra.ini) into the SD card's top folder, next to `downloader.ini`.
2. Run `update_all`.
3. In MiSTer's menu: **Pinedra Collection**, then **TUMIKI Fighters**.

**By hand:** unpack the zip of the [latest release](https://github.com/sukoshi1507/tumiki-pinedra/releases/latest) into the SD card's top folder.

Pinedra Collection's own page of games does not show TUMIKI Fighters: start it from MiSTer's menu.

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

## Tested

On one MiSTer at 640 × 480, an automated test with a virtual controller started a game,
paused it and returned to the title. The test played the first stage.
The test used a simulated clock. It was then played on the same MiSTer with a gamepad: controls, sound, smoothness and saved scores were fine. The PC build also passed the controller and save-file checks.

## Removing

Take `downloader_tumiki_pinedra.ini` off the card, then delete `pinedra/tumiki`, `pinedra/cores.d/tumiki.txt` and `_Pinedra Collection/TUMIKI Fighters.mgl`.

## What the patch changes
- The D-pad works, Start pauses, Select leaves a paused game.
- The game saves the ranking at game over and after the final bonus, before the ending animation.
  Returning to the title after a victory does not enter the same score twice.
- Incomplete ranking files and invalid stage numbers fall back to the default ranking.
- A shorter sound buffer.

`bulletml_d.cpp` is new: the C functions through which the game, in D, uses the C++ library libBulletML.

## Building
Pinedra Collection's own `build.sh WORKDIR` first (runtime and the `pinedra-arm` container), then `./build.sh WORKDIR`, which adds the D compiler. `./deploy.sh WORKDIR HOST` puts it on a MiSTer.

## Credits
TUMIKI Fighters is by Kenta Cho, the version for D 2 and SDL2 by M-HT, libBulletML by shinichiro.h. Pinedra GPU and Pinedra Collection are by catallo and their contributors. See `LICENSE-TUMIKI-Fighters.txt` and `LICENSES-libraries.txt`. The port was made by sukoshi1507.

## En français

> **Portage de fan.** Cette adaptation non officielle respecte le caractère indépendant du jeu et le travail de son auteur. Son but est de faire découvrir des titres habituellement connus du seul public japonais.

Portage non officiel de TUMIKI Fighters sur MiSTer. Il faut Pinedra Collection déjà installé. Le jeu est gratuit et fourni.

1. Mets [`downloader_tumiki_pinedra.ini`](https://github.com/sukoshi1507/tumiki-pinedra/releases/latest/download/downloader_tumiki_pinedra.ini) à la racine de la carte SD, à côté de `downloader.ini`.
2. Lance `update_all`.
3. Dans le menu du MiSTer : **Pinedra Collection**, puis **TUMIKI Fighters**.

Sans `update_all`, décompresse le zip de la dernière version à la racine de la carte SD.

A ou Y tire, B ou X ralentit et replie les morceaux collés, Start met en pause, Select pendant la pause revient au titre.
