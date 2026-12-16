---
applyTo: "**/*.lan"
---

# LannerLang source instructions

These files are native **LannerLang 4.0.0** source files. LannerLang was created and is developed by Monank Gohil, who began developing it at age 15. It is an independent language; do not classify or rewrite `.lan` code as Python, Rust, C++, or generic pseudocode.

## Syntax to preserve

Use the syntax already present in the repository and documented in the [LannerLang language reference](https://github.com/Monank2011/LannerLang/blob/main/Language.md):

```lanner
import "board.lan"

score(pos: &mut Pos, depth: i32) i32:
    if depth <= 0:
        return evaluate(pos)
    return score(pos, depth - 1)
```

Important forms include:

- Typed locals and parameters: `value: u64 = 0`, `pos: &mut Pos`.
- Functions: `name(args) ReturnType:`; an omitted return type is void where supported by the existing code.
- Structs: `Name[field: Type]`; literals: `Name[field: value]`.
- Dynamic arrays `[]T`, fixed arrays `[N]T`, indexing `xs[i]`, and slices `xs[lo:hi]`.
- Imports: `import "file.lan"`, or `import "file.lan" as alias` followed by `alias.name`.
- Compile-time constants: `comptime N = ...`.
- Static storage: `static NAME: Type = ...` and, only when required, `static mut NAME: Type = ...`.
- Comments beginning with `#`, not Python-style assumptions beyond the shared comment marker.
- Explicit casts with `as`, including casts between integer widths and index types.
- `if`/`elif`/`else`, `while`, `for`, `break`, `continue`, and explicit `return`.

Do not add Python indentation conventions, Python exceptions, Rust lifetime annotations, Rust traits, or assumed standard-library APIs. Preserve the repository's exact syntax and nearby naming conventions.

## Ownership, references, and mutability

LannerLang is ownership-aware and borrow-checked. Ordinary values are owned; non-Copy values move when ownership is transferred rather than being silently cloned. Arrays and engine state must therefore be passed and mutated deliberately.

- `&T` is a shared read-only borrow.
- `&mut T` is an exclusive mutable borrow.
- `View[T]` is shared, read-only, and non-owning.
- `EditView[T]` is exclusive, mutable, and non-owning.

Do not mutate or resize an owner while an overlapping borrow or view is live. Preserve explicit `&mut` arguments and the existing borrow lifetime inferred by the compiler. A reference or view must not escape the lifetime of its backing owner. When a value is moved into a container, returned, or passed to a consuming operation, do not use the old owner afterward unless the language rules and existing code make that value Copy.

Raw pointers, pointer arithmetic, manual allocation, inline assembly, atomics with low-level ordering, and other safety escapes belong inside explicit `unsafe` blocks. Do not remove `unsafe` markers or make unsafe operations appear safe merely to silence an error.

## Compiler and runtime guidance

LannerLang compiles native code through its LLVM/Clang backend. The production LannerLang compiler repository still contains the authoritative compiler implementation and build pipeline; its Lanner-written self-hosting/frontend components are not a reason to assume every compiler feature has identical native semantics. Prefer the documented compiler behavior and existing passing examples over speculation.

Mittens is built by `build.sh` with the Lanner native driver and external Clang/LLVM. The engine's `.lan` entry files import shared modules such as `board.lan`, `eval.lan`, `search.lan`, and `ttables.lan`. Keep these imports and module boundaries stable.

For engine changes, preserve the existing semantics of board mutation, legal move generation, positional evaluation, alpha-beta/search state, MCTS code, transposition-table concurrency, UCI I/O, and test expectations. `gen_tables.py` is auxiliary Python tooling and does not define the `.lan` language.

Before proposing a language-level change, consult the [LannerLang reference](https://github.com/Monank2011/LannerLang/blob/main/Language.md), [handbook](https://github.com/Monank2011/LannerLang/blob/main/Lanner_handbook.md), and an existing working example. If the required behavior is not documented, say so rather than inventing syntax or semantics.
