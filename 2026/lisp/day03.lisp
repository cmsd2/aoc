;;; Copy to dayNN.lisp, replace NN, and add (:file "dayNN") to aoc26.asd.
(defpackage :aoc26.day03 (:use :cl :aoc))
(in-package :aoc26.day03)

(defparameter *sample-1* 
  (list 
    "#...#"
    "....."
    "....."
    "....."
    "#...#"))

(defparameter *sample-2*
  (list
    "#..#"
    "....."
    "....."
    "#..#"
    "....."))

(defparameter *sample-3*
  (list
    "....."
    "....."
    ".##.."
    ".##.."
    "....."))

(defparameter *sample-4*
  (list
    "#.###"
    ".##.#"
    "##.##"
    ".#.#."
    ".##.#"))

(defparameter *sample-5*
  (list
    "#..#"
    ".##."
    ".##."
    "#..#"))
  
(defparameter *sample-6*
  (list
    "#...#"
    "....."
    "..#.#"
    "....."
    "#.#.#"))

(defparameter *sample-7*
  (list
    "#...#.."
    "......."
    "..#...#"
    "......."
    "#...#.."
    "......."
    "..#...#"))

(defparameter *sample-8*
  (list
    ".##.."
    ".##.#"
    "....."
    "#.##."
    "..##."))

(defparameter *sample-9*
  (list
    "#.#.#"
    "....."
    "#.#.#"
    "....."
    "#.#.#"))

(defparameter *sample-10*
  (list
    "#####"
    "#####"
    "#####"
    "#####"
    "#####"))

(defparameter *sample-11*
  (list
    ".#..."
    "....#"
    "....."
    "#...."
    "...#."))

(defparameter *sample-12*
  (list
    "..#.."
    "....."
    "#...#"
    "....."
    "..#.."))

(defparameter *sample-13*
  (list
    "....#.."
    "......."
    "#......"
    "......."
    "......#"
    "......."
    "..#...."))

(defparameter *sample-14*
  (list
    "#..#..#"
    "......."
    "......."
    "#..#..#"
    "......."
    "......."
    "#..#..#"))

(defparameter *sample-15*
  (list
    "..#...."
    "....#.."
    ".#....#"
    "...#..."
    "#....#."
    "..#...."
    "....#.."))

(defparameter *sample-16*
  (list
    "#.###"
    ".##.#"
    "##.##"
    ".#.#."
    ".##.#"))

(defparameter *sample-17*
  (list
    "#######"
    "#######"
    "#######"
    "#######"
    "#######"
    "#######"
    "#######"))

(defun parse (lines)
  lines)

(defun read-file (name)
  (uiop:read-file-lines (input-path name)))

(defun calc-coords (top-left top-right)
  "Calculate the positions of the bottom-left and bottom-right corners"
  (let* ((x1 (car top-left))
        (x2 (car top-right))
        (y1 (cdr top-left))
        (y2 (cdr top-right))
        (dx (- x2 x1))
        (dy (- y2 y1))
        (bottom-left (cons (- x1 dy) (+ y1 dx)))
        (bottom-right (cons (- x2 dy) (+ y2 dx))))
  (values bottom-left bottom-right)))

(defun get-cell (grid coord)
  "Return the contents of the cell in the grid at the given coordinate"
  (let* ((x (car coord))
        (y (cdr coord))
        (row (nth y grid)))
    (if (or (< x 0) (null row)) nil
        (char row x))))

(defun map-trees (grid top-left top-right)
  "Return the contents of the cells in the grid at the four points"
  (multiple-value-bind (bottom-left bottom-right) (calc-coords top-left top-right)
    (list (get-cell grid top-left)
          (get-cell grid top-right)
          (get-cell grid bottom-left)
          (get-cell grid bottom-right))))

(defun treesquarep (grid top-left top-right)
  "Return T is all four corners of the square are trees and NIL otherwise"
  (every (lambda (c) (eql c #\#))
         (map-trees grid top-left top-right)))

(defun count-squares (grid)
  "Count the number of squares with the top-left corner at the given coordinate"
  (apply #'+ (loop for r in grid
        for y from 0
        collect (apply #'+ (loop for c1 across (car grid)
              for x1 from 0
              collect (loop for c2 across (car grid)
                    for x2 from 0
                    when (> x2 x1)
                    count (treesquarep grid (cons x1 y) (cons x2 y))))))))

; (defun count-rotated-squares (grid)
;   "Count the number of squares with the top-left corner at the given coordinate"
;   (apply #'+ (loop for r in grid
;         for y from 0
;         collect (apply #'+ (loop for c1 across (car grid)
;               for x1 from 0
;               collect (apply #'+ (loop for c2 across (car grid)
;                     for x2 from 0
;                     collect (loop for r2 in grid
;                                   for y2 from 0
;                                   when (and (>= y2 y) (> x2 x1))
;                                   count (treesquarep grid (cons x1 y) (cons x2 y2))))))))))

(defun find-trees (grid)
  "Return a list of coordinates of all trees in the grid"
  (loop for r in grid
        for y from 0
        append (loop for c across r
                     for x from 0
                     when (eql c #\#)
                     collect (cons x y))))

(defun contains-square-for-tree (treelist top-left top-right)
  "Check if the treelist contains the square defined by the top-left and top-right corners"
  (multiple-value-bind (bottom-left bottom-right)
      (calc-coords top-left top-right)
    (and (member bottom-left treelist :test #'equal)
         (member bottom-right treelist :test #'equal))))

(defun contains-coords (treelist bottom-left bottom-right)
  "Check if the treelist contains the given coordinates"
  (and (member bottom-left treelist :test #'equal)
       (member bottom-right treelist :test #'equal)))

(defun count-squares-for-tree (treelist top-left)
  "Find the coordinates of all the squares"
  (if (null treelist)
      0
      (loop for top-right in treelist
            count (contains-square-for-tree treelist top-left top-right))))

(defun count-rotated-squares-in-list (treelist)
  (if (null treelist)
      0
      (+ (count-squares-for-tree (cdr treelist) (car treelist))
         (count-rotated-squares-in-list (cdr treelist)))))

(defun count-rotated-squares (grid)
  "Find all squares in the grid"
  (let ((treelist (find-trees grid)))
    (count-rotated-squares-in-list treelist)))

(defun part1 (input)
  (declare (ignore input))
  nil)

(defun part2 (input)
  (declare (ignore input))
  nil)

;; At the REPL:
;; (part1 (parse (uiop:split-string *sample* :separator '(#\Newline))))
;; (part1 (parse (uiop:read-file-lines (input-path NN))))

(calc-coords '(0 . 0) '(4 . 0)) ; => ((0 . 0) (4 . 0) (0 . 4) (4 . 4))

(get-cell *sample-1* '(0 . 0)) ; => "#"
(get-cell *sample-1* '(1 . 0)) ; => "."
(get-cell *sample-1* '(0 . 1)) ; => "."
(get-cell *sample-1* '(4 . 4)) ; => "#"

(count-squares-for-tree (find-trees *sample-1*) '(0 . 0))

(map-trees *sample-1* '(0 . 0) '(4 . 0)) ; => ("#" "." "." "#")

(treesquarep *sample-1* '(0 . 0) '(4 . 0)) ; => T
(treesquarep *sample-1* '(0 . 0) '(3 . 0)) ; => NIL

(count-squares *sample-1*) ; => 1
(count-squares *sample-2*) ; => 1
(count-squares *sample-3*) ; => 1
(count-squares *sample-4*) ; => 1

(count-squares *sample-5*) ; => 2
(count-squares *sample-6*) ; => 2
(count-squares *sample-7*) ; => 2
(count-squares *sample-8*) ; => 2

(count-squares *sample-9*) ; => 5
(count-squares *sample-10*) ; => 30

(count-rotated-squares *sample-11*) ; => 1
(count-rotated-squares *sample-12*) ; => 1
(count-rotated-squares *sample-13*) ; => 1

(count-rotated-squares *sample-14*) ; => 6
(count-rotated-squares *sample-15*) ; => 6

(count-rotated-squares *sample-16*) ; => 5

(count-rotated-squares *sample-17*) ; => 196

(count-rotated-squares (read-file "03"))

(count-if-not #'null (find-squares (find-trees *sample-12*)))

(find-trees *sample-1*)
(calc-coords '(2 . 0) '(0 . 2))
(count-squares-for-tree (find-trees *sample-12*) '(2 . 0))
(count-rotated-squares *sample-1*)
