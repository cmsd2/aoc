;;; Copy to dayNN.lisp, replace NN, and add (:file "dayNN") to aoc26.asd.
(defpackage :aoc26.day04 (:use :cl :aoc))
(in-package :aoc26.day04)

(defparameter *sample* "paste the sample from the puzzle here")

(defun parse-pattern (pattern)
  (loop for c across pattern
        collect (if (char= c #\?) nil c)))

(defun parse (lines)
  (mapcar #'parse-pattern lines))

(defun make-agree-once (code pattern)
  "Fill in any blanks in the code with non-blanks in the pattern and return the code, or return nil if they cannot"
  (cond ((null code) code)
        ((null pattern) code)
        ((null (car code))
         (cons (car pattern) (make-agree-once (cdr code) (cdr pattern))))
        ((or (null (car pattern)) (eql (car code) (car pattern)))
         (cons (car code) (make-agree-once (cdr code) (cdr pattern))))
        (t nil)))

(defun make-agree (code pattern)
  "Repeatedly apply make-agree-once until the code no longer changes or returns nil."
  (if (null pattern)
      code
      (let ((result (make-agree-once code pattern)))
        (if (not (equal (length result) (length code)))
            nil
            (make-agree result (nthcdr (length code) pattern))))))


(defun min-code-length (input)
  (reduce #'min 
          (mapcar #'length 
                  (remove nil 
                          (loop for i 
                                from 1 
                                to (length input)
                                collect (make-agree (make-list i) input))))))

(defun part1 (input)
  (apply #'+ (mapcar #'min-code-length input)))

(defun part2 (input)
  (min-code-length (loop for line in input
                        append line)))

;; At the REPL:
;; (part1 (parse (uiop:split-string *sample* :separator '(#\Newline))))
;; (part1 (parse (uiop:read-file-lines (input-path NN))))

(defparameter *sample-1* '(#\r #\g #\b #\r #\g #\b #\r #\g #\b #\r))
(defparameter *sample-2* '(nil #\r #\v))
(defparameter *sample-3* '(#\o nil nil #\v nil nil nil #\y))
(defparameter *sample-4* '(nil nil #\b #\g nil #\v nil nil))
(defparameter *sample-5* '(nil nil #\b nil nil nil nil nil))
(defparameter *sample-6* '(nil nil nil))

(car (parse (uiop:read-file-lines (input-path "04"))))

(make-agree-once '(nil nil) *sample-3*)
(make-agree-once '(nil #\v nil) *sample-3*)
(make-agree-once '(nil nil nil nil nil) *sample-3*)
(make-agree-once '(#\o nil nil #\v nil) (nthcdr 5 *sample-3*))
(make-agree '(nil nil nil nil nil) *sample-3*)
(part1 (list *sample-4*))
(part1 (list *sample-5*))
(part1 (list *sample-6*))

(part1 (list *sample-1* *sample-2* *sample-3* *sample-4* *sample-5* *sample-6*)) ; => 16

(part1 (parse (uiop:read-file-lines (input-path "04"))))

(defparameter *sample-7* "rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r") ; => 16

(min-code-length (parse-pattern *sample-7*))

(part2 (parse (uiop:read-file-lines (input-path "04"))))