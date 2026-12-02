;;; Copy to dayNN.lisp, replace NN, and add (:file "dayNN") to aoc26.asd.
(defpackage :aoc26.day02 (:use :cl :aoc))
(in-package :aoc26.day02)

(defparameter *road* "roygbv")

(defparameter *sample-1* "roygbv")
(defparameter *sample-2* "vbgyor")
(defparameter *sample-3* "vvvvvv")

(defun parse-program (program)
  "Converts the program string into a list of characters"
  (loop for char across program
        collect char))

(defun road-position (colour)
  "Return the position in the *road* pattern of the given COLOUR character"
  (position colour *road*))

(defun advance (from-colour to-colour)
  "Return the number of steps to advance from FROM-COLOUR to TO-COLOUR in the *road* pattern"
  (let ((steps (mod (- (road-position to-colour) 
                      (road-position from-colour))
                   (length *road*))))
    (if (eql 0 steps) (length *road*) steps)))

(defun score (colour)
  "Return the score for the given COLOUR character"
  (+ 1 (mod (- (road-position colour) 1) 6)))

(defun sort-by-score (colours)
  "Sort the list of COLOURS by their score"
  (sort (copy-seq colours) #'> :key #'score))

(defun parse (line)
  (parse-program (car line)))

(defun part1 (input)
  (reduce #'+ (mapcar #'advance (cons #\r input) input)))

(defun part2 (input)
  (part1 (sort-by-score input)))

(defparameter *input* (aoc::input-path "02"))

(defun read-program (input_name)
  "Read the program from the input file"
  (uiop:read-file-lines input_name))

;; At the REPL:
;; (part1 (parse (uiop:split-string *sample* :separator '(#\Newline))))
;; (part1 (parse (uiop:read-file-lines (input-path NN))))

(parse-program *sample-1*) ; => (#\r #\o \#y \#g \#b \#v)

(length *sample-1*) ; => 6

(road-position #\o) ; => 1

(advance #\r #\r) ; => 6
(advance #\r #\o) ; => 1

(part1 '(#\r)) ; => 6
(part1 '(#\o)) ; => 1
(part1 '(#\r #\r)) ; => 12
(part1 '(#\r #\r #\r)) ; => 18

(parse (read-program *input*))
(part1 (parse (read-program *input*)))

(part1 (parse (read-program (aoc::input-path "02" "input-sr.txt"))))

(score #\r) ; => 6
(score #\o) ; => 1
(score #\y) ; => 2
(score #\g) ; => 3
(score #\b) ; => 4
(score #\v) ; => 5

(sort-by-score '(#\r #\o #\y #\g #\b #\v)) ; => (#\r #\v #\b #\g #\y #\o)
(sort-by-score (parse-program "rybryb")) ;=> (#\r #\r #\b #\b #\y #\y)

(part2 (parse-program "vrvbvg")) ; => 33
(part2 (parse-program "groovyyoyo")) ; => 55
(part2 (parse-program "roygbvroygbvroygbv")) ;=> 103

(part2 (parse (read-program *input*)))
