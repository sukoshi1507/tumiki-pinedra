#!/bin/bash
# build.sh WORKDIR - TUMIKI Fighters (Kenta Cho, 2004) for the MiSTer, shown through the Pinedra GPU.
# WORKDIR has Pinedra Collection's runtime (its own build.sh WORKDIR puts it there) and the
# container image pinedra-arm exists. The Dockerfile here adds the D compiler to it (pinedra-arm-d).
#
# TUMIKI Fighters: M-HT's version for D 2 and SDL2, github.com/M-HT/tumiki_fighters at e05fc53, with
# tumiki-pinedra.patch (see README.md). libBulletML: the sources in github.com/ledyba/noiz2sa at 15a7392,
# which the game calls through bulletml_d.cpp.
# Out: WORKDIR/tumiki-card/, the files as they go onto the MiSTer's card.
# With COLLECTION=1: WORKDIR/tumiki-mister/, the program alone for Pinedra Collection.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
W=$(cd "${1:?WORKDIR}" && pwd)
[ -f "$W/runtime/lib/libSDL2-2.0.so.0" ] || { echo "no runtime in $W: run Pinedra Collection's build.sh $W first"; exit 1; }
docker image inspect pinedra-arm-d > /dev/null 2>&1 || docker build -t pinedra-arm-d - < "$HERE/Dockerfile"
rm -rf "$W/tumiki-src" "$W/tumiki-obj" && git init -q "$W/tumiki-src" && mkdir "$W/tumiki-obj"
git -C "$W/tumiki-src" config core.autocrlf false
git -C "$W/tumiki-src" fetch -q --depth 1 https://github.com/M-HT/tumiki_fighters.git e05fc53ff16b2e61b0e486fba3407e87d7a95d9e
git -C "$W/tumiki-src" checkout -q FETCH_HEAD
git -C "$W/tumiki-src" apply --whitespace=nowarn "$HERE/tumiki-pinedra.patch"
rm -rf "$W/tumiki-bulletml" && git init -q "$W/tumiki-bulletml"
git -C "$W/tumiki-bulletml" config core.autocrlf false
git -C "$W/tumiki-bulletml" fetch -q --depth 1 https://github.com/ledyba/noiz2sa.git 15a739226b3a3bda2639d99ce61b5f69afd9f178
git -C "$W/tumiki-bulletml" checkout -q FETCH_HEAD
cp "$HERE/bulletml_d.cpp" "$W/tumiki-bulletml/"

docker run --rm --network none -u "$(id -u):$(id -g)" -v "$W:/w" -w /w/tumiki-src/sources pinedra-arm-d bash -euo pipefail -c '
ARCH="-mcpu=cortex-a9 -mfpu=neon -mfloat-abi=hard" O=/w/tumiki-obj
export FLAGS="-O2 -frelease -fdata-sections -ffunction-sections -fno-section-anchors $ARCH -Iimport -Isrc -fversion=BindSDL_Static -fversion=SDL_201 -fversion=SDL_Mixer_202"
find import src -name "*.d" | xargs -P "$(nproc)" -I{} sh -c "arm-linux-gnueabihf-gdc-10 \$FLAGS -c -o $O/\$(echo {} | tr / _).o {}"
B=/w/tumiki-bulletml/src/bulletml
for f in /w/tumiki-bulletml/bulletml_d.cpp $B/bulletmlparser-tinyxml.cpp $B/bulletmlparser.cpp $B/bulletmltree.cpp $B/calc.cpp \
    $B/formula-variables.cpp $B/bulletmlrunner.cpp $B/bulletmlrunnerimpl.cpp $B/tinyxml/tinyxml.cpp $B/tinyxml/tinyxmlparser.cpp \
    $B/tinyxml/tinyxmlerror.cpp; do
    arm-linux-gnueabihf-g++ -O2 $ARCH -fsigned-char -w -std=gnu++98 -include cstring -include cstdlib -include cstdio \
        -I$B -c -o $O/xx_$(basename $f .cpp).o $f
done
arm-linux-gnueabihf-gdc-10 $ARCH -o $O/tumiki $O/*.o -Wl,--gc-sections -static-libphobos -static-libgcc \
    -L/w/runtime/lib -Wl,-rpath-link,/w/runtime/lib -lGL -lSDL2_mixer -lSDL2 "$(arm-linux-gnueabihf-g++ -print-file-name=libstdc++.a)"
arm-linux-gnueabihf-strip $O/tumiki
'
# Collection installs the player's assets separately and generates the menu entry.
if [[ ${COLLECTION:-0} == 1 ]]; then
    G="$W/tumiki-mister"
    mkdir "$G"
    cp "$W/tumiki-obj/tumiki" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-TUMIKI-Fighters.txt" "$HERE/LICENSES-libraries.txt" "$G/"
    chmod +x "$G/run.sh" "$G/tumiki"
    exit 0
fi
C=$W/tumiki-card G=$W/tumiki-card/pinedra/tumiki
rm -rf "$C"
mkdir -p "$G/data" "$C/pinedra/cores.d" "$C/_Pinedra Collection"
cp "$W/tumiki-obj/tumiki" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-TUMIKI-Fighters.txt" "$HERE/LICENSES-libraries.txt" "$G/"
chmod +x "$G/run.sh" "$G/tumiki"
for d in barrage enemy field sounds stage tumiki; do cp -r "$W/tumiki-src/$d" "$G/data/"; done
echo 'p_TUMIKI Fighters|/media/fat/pinedra/tumiki/run.sh' > "$C/pinedra/cores.d/tumiki.txt"
printf '<mistergamedescription>\n  <rbf>%s</rbf>\n  <setname>p_TUMIKI Fighters</setname>\n</mistergamedescription>\n' \
    'pinedra/config/Pinedra Collection' > "$C/_Pinedra Collection/TUMIKI Fighters.mgl"
ls -l "$G"; du -sh "$C"
