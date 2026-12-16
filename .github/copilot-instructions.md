# Copilot instructions for Mittens Chess Engine

## Project identity

Mittens Chess Engine is primarily implemented in **LannerLang 4.0.0**, developed by Monank Gohil. The `.lan` files are native LannerLang source code; they are not Python, Rust, or pseudocode. LannerLang is an independent, statically typed, ownership-aware systems language that targets native code through LLVM/Clang.

The repository's `gen_tables.py` is auxiliary Python tooling only. Do not infer the language or runtime semantics of the engine from that script. Do not rewrite `.lan` files as Python or introduce Python libraries, indentation rules, exception semantics, or Python data structures into engine code.

Consult the actual LannerLang documentation and existing working `.lan` code before suggesting syntax or semantic changes:

- [LannerLang repository](https://github.com/Monank2011/LannerLang)
- [LannerLang language reference](https://github.com/Monank2011/LannerLang/blob/main/Language.md)
- [LannerLang handbook](https://github.com/Monank2011/LannerLang/blob/main/Lanner_handbook.md)

## Repository architecture

- `board.lan`: board representation, FEN setup, piece/move encoding, attack generation, legal move support, and shared chess constants.
- `tables.lan`: generated/static attack and evaluation tables used by the engine.
- `ttables.lan`: shared lockless XOR transposition-table storage for concurrent search.
- `eval.lan`: positional evaluation and evaluation helpers.
- `search.lan`: principal search, move ordering, pruning, transposition-table use, and search state.
- `mcts.lan`: Monte Carlo search-related engine code.
- `uci.lan`: UCI engine executable and protocol loop.
- `perft.lan`: move-generation/perft executable.
- `pfsuite.lan`: known-position perft verification suite.
- `bench.lan`: search tactics and performance benchmark suite.
- `test_see.lan`, `test_eval.lan`, and `test_magic.lan`: focused native engine tests.
- `build.sh`: invokes the Lanner native compiler for the engine tools and tests; preserve its toolchain behavior.
- `mittens`: shell launcher for the compiled UCI executable.

Keep module boundaries and existing imports intact. A `.lan` file may be compiled as an entry source and import other `.lan` modules; do not assume Python-style packages or a Python import path.

## LannerLang editing rules

Preserve native LannerLang syntax and semantics. In particular:

- Typed bindings use forms such as `x: i32 = 0`; functions use forms such as `f(x: i32) i32:` and return with `return value`.
- Struct declarations and literals use LannerLang forms such as `Pos[...]` and `Pos[field: value]`.
- Arrays use `[]T` for dynamic arrays and `[N]T` for fixed arrays. Non-Copy values are ownership-managed and may move rather than silently duplicate.
- `&T` is a shared reference and `&mut T` is an exclusive mutable reference. `View[T]` is a shared, non-owning range; `EditView[T]` is an exclusive, mutable, non-owning range. Respect borrow and invalidation rules when mutating arrays or board state.
- Compile-time values use `comptime`; process-wide storage uses `static`, with `static mut` only where the existing design requires mutation.
- Imports use LannerLang syntax such as `import "board.lan"` and optional aliases such as `import "module.lan" as module`.
- Comments use `#`. Control flow includes `if`/`elif`/`else`, `while`, and `for`; do not translate it to Python syntax.
- Casts use `as`, and LannerLang's integer widths, signedness, pointers, arrays, references, and views are semantically significant.
- Raw pointers, manual allocation, inline assembly, and other low-level escape hatches require explicit `unsafe` regions. Do not remove or broaden `unsafe` without understanding the compiler and runtime consequences.

Do not invent lifetime annotations, Rust traits, Python classes, or library APIs. Preserve the existing spelling and calling conventions in nearby working code. When unsure, search the LannerLang reference and analogous `.lan` code first.

## Change boundaries

Do not change chess algorithms, evaluation weights, board representation, search behavior, MCTS behavior, UCI protocol behavior, generated tables, compiler implementation, or build-tool assumptions merely to make an edit easier. Keep auxiliary Python changes separate from native engine changes. Avoid modifying compiled artifacts unless the user explicitly requests a rebuild and the required LannerLang/LLVM toolchain is available.
