;;;; aoc.lisp: my Advent of Code toolkit.  Grow it as the puzzles demand.

(require :asdf)

(defpackage :aoc
  (:use :cl)
  (:export #:input-path))

(in-package :aoc)

(defun input-path (day &optional (name "input.txt"))
  "The path of NAME for DAY under data/dayNN/, wherever the REPL started."
  (asdf:system-relative-pathname "aoc26" (format nil "data/day~2,'0d/~a" day name)))
