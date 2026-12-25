#!/bin/sh
# TUMIKI Fighters on the Pinedra GPU (the Pinedra core loaded). The game's files come with the
# program, in data/. The scores (tf.prf) go to the game's data folder, games/pinedra/tumiki on the
# drive Pinedra Collection uses.
cd "$(dirname "$0")" || exit 1
PKG=$PWD
export LD_LIBRARY_PATH=/media/fat/pinedra/lib
[ -f /media/fat/pinedra/settings.sh ] && . /media/fat/pinedra/settings.sh "${PND_GAME:-tumiki}"
[ "${pnd_data_ok-1}" ] || exit 1
D=${pnd_data:-/media/fat/games/pinedra/tumiki}
mkdir -p "$D" || exit 1
export TUMIKI_PREF="$D/tf.prf"
export PND_MODE="${PND_MODE:-${pnd_w:-640}x${pnd_h:-480}}"
[ "${pnd_fps:-0}" = 1 ] && export PND_HUD="${PND_HUD-1}"
cd "$PKG/data" || { echo "TUMIKI Fighters' files are not in $PKG/data" >&2; exit 1; }
exec "$PKG/tumiki" "$@"
