# aoc26 (Common Lisp)

Background reading in `~/Development/lisp-by-puzzles`: chapter 11
("Packages", "Systems and libraries") and chapter 16 ("Setting up a project").
Appendix A lists the REPL tools.

## Setup (once per machine)

```sh
ln -s ~/Development/aoc/2026/lisp ~/quicklisp/local-projects/aoc26
```

`~/.sbclrc` loads Quicklisp at startup.

## Systems and packages

- A **system** (`"aoc26"`, defined in `aoc26.asd`) lists the **files** to
  compile and load. ASDF loads systems. Quicklisp finds them and calls ASDF.
- A **package** (`:aoc`, `:aoc26.day01`) is a **namespace** for symbols.
  `defpackage` creates one, and `in-package` switches to it.

Loading the system doesn't change your current package.

## A session

```lisp
(ql:quickload "aoc26")             ; load every file in aoc26.asd
(in-package :aoc26.day01)          ; prompt becomes AOC26.DAY01>
(part1 (parse (uiop:read-file-lines (input-path 1 "test_input.txt"))))
```

Without switching packages, call `(aoc26.day01::part1 ...)` from `CL-USER`.

## Edit, then re-evaluate

| Change | Do |
|---|---|
| one function | evaluate the `defun` in the editor (Alive picks the package from the file's `in-package`) |
| a whole file | `(load "day01.lisp")` or Alive's load-file command |
| several files | `(ql:quickload "aoc26")` again, which recompiles only the changed files |
| new day | `cp template.lisp day02.lisp`, fix `NN`, add `(:file "day02")` to `aoc26.asd`, then quickload |
| clean slate | restart the REPL. Old definitions stay in the image until you do |

## Errors I'll hit

- **`Package AOC26.DAY01 does not exist`**: I called `in-package` before quickloading,
  or the day is missing from `aoc26.asd`.
- **`Undefined function PART1`**: I'm still in `CL-USER`. Check the prompt.
- **Name conflict after exporting something new from `aoc.lisp`**: a day
  package already has its own symbol with that name. Pick the restart that
  keeps the `aoc` symbol, or rename the local one.
- **Which package is this symbol in?** `(apropos "PART1")` lists every match.
