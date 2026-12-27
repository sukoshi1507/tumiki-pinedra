#!/bin/sh
# Collection keeps imported data and saves on the selected drive.
# The separate legacy card still supplies its own data directory.
fail() { echo "tumiki: $*" >&2; exit 1; }
cd "$(dirname "$0")" || fail "Cannot open the program folder."
PKG=$PWD
export LD_LIBRARY_PATH=/media/fat/pinedra/lib
[ -f /media/fat/pinedra/settings.sh ] && . /media/fat/pinedra/settings.sh "${PND_GAME:-tumiki}"
[ "${pnd_data_ok-1}" ] || fail "Check the selected drive for the data folder."
D=${pnd_data:-/media/fat/games/pinedra/tumiki}
mkdir -p "$D" || fail "Cannot create the save folder under $D."
export TUMIKI_PREF="$D/tf.prf"
export PND_VSYNC="${PND_VSYNC:-1}"
export PND_MODE="${PND_MODE:-${pnd_w:-640}x${pnd_h:-480}}"
[ "${pnd_fps:-0}" = 1 ] && export PND_HUD="${PND_HUD-1}"
data="$D"
if [ ! -d "$D/barrage" ] && [ -d "$PKG/data" ]; then
    data="$PKG/data"
fi
for d in barrage enemy field sounds stage tumiki; do
    [ -d "$data/$d" ] || fail "Missing $d/ in $data. Use Get the game in Pinedra Collection."
done
[ -x "$PKG/tumiki" ] || fail "The program is missing or not executable."
cd "$data" || fail "Install the game files in $data."
exec "$PKG/tumiki" "$@"
