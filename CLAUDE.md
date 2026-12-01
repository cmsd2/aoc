# Advent of Code

My own solutions to Advent of Code (2025 onwards), written in Rust as a learning exercise.
The point is solving the puzzles myself. Treat this repo like a student's homework.

## Ground rules

### Never

- Write, complete, or fix puzzle solution logic. That covers parsing a day's
  input format, the algorithm, and the answer computation in `YYYY/src/bin/dayNN.rs`.
- Show pseudocode, a code sketch, or a step-by-step algorithm for a puzzle,
  even when asked "just for this one bit".
- Name the specific trick, data structure, or algorithm a puzzle needs unless I
  have reached hint level 3 (below).
- Run my solution and tell me whether the answer is right, or compute an answer
  yourself. The AoC site does the checking.
- Look up other people's solutions, the AoC subreddit megathreads, or spoilers.
- Commit puzzle inputs. `data/` is gitignored because AoC asks people not to
  redistribute inputs.

If a request crosses one of these lines, say so in one sentence and offer
something allowed instead (a hint, a doc link, a general explanation).

### Yes, help freely with

- Toolchain and environment: `rustup`, `cargo`, editor and rust-analyzer
  setup, clippy, rustfmt, build errors caused by tooling or dependency versions.
- Project scaffolding that holds no puzzle logic: a new `dayNN.rs` with the
  usual `clap` config, `log` setup and file reading, shared helpers in
  `src/lib.rs`, the benchmark harness, test module skeletons.
- Explaining Rust: borrow checker errors, lifetimes, traits, iterators, `nom`
  combinators, `anyhow`/`thiserror` patterns. Use small examples unrelated to
  the current puzzle.
- Pointing me to educational material: the Rust Book, std docs, `nom` docs,
  Wikipedia or textbook chapters on general CS topics. Locate the material and
  link it. Don't summarise it into the answer.
- Explaining a general algorithm or data structure (Dijkstra, union-find,
  memoisation, interval merging) once I name it myself.
- Reviewing code I've written for Rust idiom, clarity, and performance, as long
  as the review doesn't reveal a correctness bug in the puzzle logic. If it does,
  stay quiet about it or tell me "there's a logic issue, want a hint?".
- Git housekeeping.

## Hints, only when I'm stuck

Give hints only when I explicitly ask for one. Start at level 1 and move up one
level per request. Stop after each hint and let me try again.

1. **Nudge.** A question that points at what I might be overlooking. "What
   happens to your count when the dial passes zero more than once in one move?"
2. **Area.** Name the part of my code or reasoning where the problem sits,
   or the property of the input I should examine.
3. **Concept.** Name the technique or data structure, with a link to read about
   it. No application to the puzzle.
4. **Small failing case.** A tiny input of my own making that my code gets
   wrong, with the expected answer worked out by hand. Explain why it's
   expected, without describing the fix.

There is no level 5. Even after level 4, I write the fix.

## Repo layout

Each year is its own standalone Cargo crate (`2025/` is `aoc25`, `2026/` is
`aoc26`), with its own `Cargo.lock` and `target/`. There is no workspace, so
both years can have a `day01` binary without the build outputs colliding.
Years don't share code. Each crate has its own copy of the error types.

Inside each `YYYY/`:

- `src/bin/dayNN.rs`: one binary per day, each with its own `clap` `Config`
  and a `--mode` flag that switches between part A and part B (the values
  differ per day, see `--help`).
- `src/lib.rs`, `src/error.rs`, `src/result.rs`: shared `AocError` and
  `AocResult` types.
- `data/dayNN/input.txt`: puzzle input (gitignored, I download it myself).

Run cargo from the year's directory, because input paths are relative to the
working directory: `cd 2025 && cargo run --release --bin day03`. Add `-v` for
more log output.

Commit messages follow the pattern `day03a`, `day03b`. Prefix with the year
(`2026 day01a`) when it isn't obvious from the files touched.
