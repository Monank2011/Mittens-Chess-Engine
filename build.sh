#!/usr/bin/env bash
# Build the Mittens engine tools with the Lanner 4.0.0 native driver.
# Requires: LannerLang 4.0.0 source tree (dist-native/bin/lanner) and Clang/LLVM 15+.
#   export LANNER_CLANG=/path/to/clang
set -euo pipefail
LANNER="${LANNER:-./LannerLang-4.0.0/dist-native/bin/lanner}"
"$LANNER" perft.lan   -o perft   -fast
"$LANNER" pfsuite.lan -o pfsuite -fast
"$LANNER" bench.lan   -o bench   -fast
"$LANNER" uci.lan     -o uci     -fast
echo "built: ./perft ./pfsuite ./bench ./uci  (run the engine via ./mittens)"
