#!/usr/bin/env bash
# Build the Mittens engine tools with the Lanner 4.1.0 native driver.
# Requires: LannerLang 4.1.0 source tree (dist-native/bin/lanner) and Clang/LLVM 15+.
#   export LANNER_CLANG=/path/to/clang
# Step 8: the shared lockless XOR transposition table is pure Lanner
# (ttables.lan zero-initialized statics, Lanner 4.1) - no linked C object.
set -euo pipefail
LANNER="${LANNER:-./LannerLang-4.0.0/dist-native/bin/lanner}"
"$LANNER" perft.lan   -o perft   -fast
"$LANNER" pfsuite.lan -o pfsuite -fast
"$LANNER" bench.lan   -o bench   -fast
"$LANNER" uci.lan     -o uci     -fast
"$LANNER" test_see.lan -o test_see -fast
"$LANNER" test_eval.lan -o test_eval -fast
"$LANNER" test_magic.lan -o test_magic -fast
echo "built: ./perft ./pfsuite ./bench ./uci ./test_see ./test_eval ./test_magic  (run the engine via ./mittens)"
