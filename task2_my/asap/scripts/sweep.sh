
#!/bin/bash

# Запуск из папки scripts:
# bash sweep.sh asap7 700 680 660

PLATFORM=$1
shift

# Папка со скриптом, конфигом и ограничениями
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Пути
FLOW="$HOME/micro2022tutorial/OpenROAD-flow-scripts/flow"
CFG="$SCRIPT_DIR/config.mk"
SDC="$SCRIPT_DIR/constraint.sdc"
RES="$SCRIPT_DIR/../results"

OUT="$RES/${PLATFORM}.csv"

mkdir -p "$RES"
echo "period,setup_ws" > "$OUT"

for T in "$@"; do

    sed -i "s/^set clk_period .*/set clk_period $T/" "$SDC"

    make -C "$FLOW" DESIGN_CONFIG="$CFG" PLATFORM="$PLATFORM" clean_all > /dev/null 2>&1

    if make -C "$FLOW" DESIGN_CONFIG="$CFG" PLATFORM="$PLATFORM" > "$RES/${PLATFORM}_$T.txt" 2>&1; then

        DIR="$RES/${PLATFORM}_$T"
        mkdir -p "$DIR"

        cp "$FLOW"/logs/$PLATFORM/low_complexity/base/6_report.* "$DIR"/

        WS=$(grep '"finish__timing__setup__ws"' "$DIR"/6_report.json \
            | awk -F': ' '{print $2}' | tr -d ', ')

    else
        WS=ERROR
        tail -30 "$RES/${PLATFORM}_$T.txt"
    fi

    echo "$T,$WS" | tee -a "$OUT"

done
