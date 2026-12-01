;;; Copy to dayNN.lisp, replace NN, and add (:file "dayNN") to aoc26.asd.
(defpackage :aoc26.day01 (:use :cl :aoc))
(in-package :aoc26.day01)

(defparameter *sample* "paste the sample from the puzzle here")

(defun parse (lines)
  (mapcar #'parse-integer lines))

(defun incr-counts (counts key)
  "Increment the counts for key KEY"
  (acons key (+ 1 (or (cdr (assoc key counts)) 0)) counts))

(defun count-car-sorted (inputs count)
  "Count the number of occurences of car in sorted input and return count"
  (cond ((null inputs) count)
        ((not (eql (car inputs) (cadr inputs)))
         (+ 1 count))
        (t (count-car-sorted (cdr inputs) (+ 1 count)))))

(defun count-list-sorted (inputs seen counts)
  "Look for the next run after SEEN in INPUTS and update COUNTS"
  (cond ((null inputs) counts)
        ((eql (car inputs) seen) (count-list-sorted (cdr inputs) seen counts))
        (t (count-list-sorted (cdr inputs) 
                              (car inputs) 
                              (acons (car inputs) (count-car-sorted inputs 0) counts)))))

(defun sorted-counts (input direction)
  (let* ((sorted-input (sort input #'<))
         (counts (count-list-sorted sorted-input nil nil))
         (sorted-counts (sort counts (if (eql direction :asc) #'< #'>) :key #'cdr))
         (numbers (mapcar #'car sorted-counts)))
    numbers))

(defun part1 (input)
  (let* ((numbers (sorted-counts input :desc)))
    (* (car numbers) (cadr numbers) (caddr numbers))))

(defun part2 (input)
  (let* ((numbers (sorted-counts input :asc)))
    (* (car numbers) (cadr numbers) (caddr numbers))))

;; At the REPL:
;; (part1 (parse (uiop:split-string *sample* :separator '(#\Newline #\Return #\Space #\Tab))))
;; (part1 (parse (uiop:read-file-lines (input-path 01))))

(defparameter *test-input* (aoc::input-path "01" "test_input.txt"))
(defparameter *input* (aoc::input-path "01"))

(count-list-sorted (sort (parse (uiop:read-file-lines *test-input*)) #'<) nil nil)

(part1 (parse (uiop:read-file-lines *test-input*)))

(part1 (parse (uiop:read-file-lines *input*)))

(part2 (parse (uiop:read-file-lines *test-input*)))

(part2 (parse (uiop:read-file-lines *input*)))