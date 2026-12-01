;;; Copy to dayNN.lisp, replace NN, and add (:file "dayNN") to aoc26.asd.
(defpackage :aoc26.dayNN (:use :cl :aoc))
(in-package :aoc26.dayNN)

(defparameter *sample* "paste the sample from the puzzle here")

(defun parse (lines)
  lines)

(defun part1 (input)
  (declare (ignore input))
  nil)

(defun part2 (input)
  (declare (ignore input))
  nil)

;; At the REPL:
;; (part1 (parse (uiop:split-string *sample* :separator '(#\Newline))))
;; (part1 (parse (uiop:read-file-lines (input-path NN))))
