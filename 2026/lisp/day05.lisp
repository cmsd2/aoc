;;; Copy to dayNN.lisp, replace NN, and add (:file "dayNN") to aoc26.asd.
(defpackage :aoc26.day05 (:use :cl :aoc))
(in-package :aoc26.day05)

(defparameter *sample* "[9] [*9] [/2] [1->9] [oct] [bksp]")
(defparameter *sample-2* "[*9] [bksp] [1->9] [9] [0->6] [*8] [2] [/3] [oct]")

(defun substr-key (key)
  "Match [<key>] and return the key inside the brackets."
  (if (and (char= (aref key 0) #\[)
           (char= (aref key (1- (length key))) #\]))
      (subseq key 1 (1- (length key)))
      nil))

(defun extract-arrow (skey)
  (let ((pos (search "->" skey)))
    (when pos
      (let ((first (subseq skey 0 pos))
            (second (subseq skey (+ pos 2))))
        (list 'arrow (mapcar #'parse-key (list first second)))))))

(defun parse-key (skey)
  (cond ((null skey) nil)
        ((extract-arrow skey))
        ((char= (aref skey 0) #\*) (list '* (parse-key (subseq skey 1))))
        ((char= (aref skey 0) #\/) (list '/ (parse-key (subseq skey 1))))
        ((char= (aref skey 0) #\o) 'oct)
        ((char= (aref skey 0) #\b) 'bksp)
        (t (parse-integer skey))))

(defun parse (lines)
  (mapcar #'parse-key (mapcar #'substr-key lines)))

(defun prepend (item results)
  "Prepend ITEM to every element in RESULTS"
  (mapcar (lambda (x) (cons item x)) results))

(defun cross-product (left right)
  "Generate all possible sequences by prepending each element of LEFT to RIGHT."
  (append (prepend (car left) right)
        (when (cdr left)
          (cross-product (cdr left) right))))

(defun cross-power (input n)
  (cond ((equal n 0) nil)
  ((equal n 1) (mapcar #'list input))
        (t (cross-product input (cross-power input (1- n))))))

(defun decimal-to-oct (n)
  (parse-integer (format nil "~o" n)))

(defun replace-number (display old new)
  "Replace every occurence of OLD with NEW in DISPLAY."
    (+ (if (eql (floor display 10) 0) 0 (* 10 (replace-number (floor display 10) old new)))
       (if (eql (mod display 10) old) new (mod display 10))))

(defun evaluate-command (command display)
  "Evaluate a key press."
  (cond ((eql command 'bksp) (floor display 10))
        ((eql command 'oct) (decimal-to-oct display))
        ((and (listp command) (eql (car command) '*)) (* display (cadr command)))
        ((and (listp command) (eql (car command) '/)) (floor display (cadr command)))
        ((and (listp command) (eql (car command) 'arrow)) (replace-number display (caadr command) (cadadr command)))
        (t (+ (* display 10) command)))
  )

(defun evaluate (commands display)
  (reduce (lambda (acc cmd) (evaluate-command cmd acc)) 
          commands :initial-value display))

(defun uniq (items)
  (remove-duplicates items))

(defun part1 (input)
  (apply #'+ (uniq (sort (mapcar (lambda (cmds) (evaluate cmds 0)) 
              (cross-power input 3))
              #'<))))

(defun part2 (input)
  (declare (ignore input))
  nil)

;; At the REPL:
;; (part1 (parse (uiop:split-string *sample* :separator '(#\Newline))))
;; (part1 (parse (uiop:read-file-lines (input-path NN))))

(parse (uiop:split-string *sample* :separator '(#\Space)))
(parse (uiop:split-string (uiop:read-file-line (input-path "05")) :separator '(#\Space)))

(cross-power (parse (uiop:split-string *sample* :separator '(#\Space))) 3)

(cross-power '(9 1) 3)

(replace-number 1234 2 5)
(replace-number 0 0 8)
(replace-number 81 1 9)
(decimal-to-oct 173)
(evaluate (list 'bksp) 1234)
(evaluate nil 0)
(evaluate (list 9 'oct 'bksp) 0)
(apply #'+ (uniq (sort (mapcar (lambda (cmds) (evaluate cmds 0)) 
              (cross-power (parse (uiop:split-string *sample* :separator '(#\Space))) 3))
              #'<)))

(evaluate (list 9 (list '* 9) (list 'arrow '(1 9))) 0)

(part1 (parse (uiop:split-string *sample* :separator '(#\Space))))
(part1 (parse (uiop:split-string (uiop:read-file-line (input-path "05")) :separator '(#\Space))))