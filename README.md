# Advent of Code

My solutions, organised by year and then language.

```
YYYY/
  data/        puzzle inputs (gitignored)
  rust/        cargo crate, data -> ../data
  fortran/     fpm project, data -> ../data
```

## Inputs

Inputs aren't committed (AoC asks people not to redistribute them). Save each
one as `YYYY/data/dayNN/input.txt`. Put examples from the puzzle text next to it
as `test_input.txt`.

## Rust

```sh
cd 2026/rust
# add src/bin/day01.rs, cargo finds it automatically
cargo run --release --bin day01
cargo run --release --bin day01 -- --help   # input path, mode, -v
```

Copy the `clap` `Config` and `main` from an earlier day to get started.

## Fortran

```sh
cd 2025/fortran
# add app/day1.f90, fpm finds it automatically
fpm run day1
```

If linking fails with `library 'System' not found`, set
`export SDKROOT=$(xcrun --show-sdk-path)` (already in `~/.zshenv`).

## New year or language

```sh
mkdir -p 2027/data 2027/rust
cp 2026/rust/Cargo.toml 2027/rust/        # then rename the package to aoc27
cp -R 2026/rust/src 2027/rust/ && rm -rf 2027/rust/src/bin
ln -s ../data 2027/rust/data
```

For a new language, create `YYYY/LANG/` with its usual project layout and the
same `data` symlink. Run everything from inside the language folder so input
paths resolve.

## AI rules

`CLAUDE.md` sets out what Claude may help with: tooling and Rust or Fortran
explanations yes, puzzle solutions no, hints only on request.
