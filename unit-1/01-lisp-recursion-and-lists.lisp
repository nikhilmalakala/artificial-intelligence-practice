;;;; ============================================================
;;;; Artificial Intelligence Practice - UNIT I, Practice 1
;;;; Aim: Introduction to LISP - demonstrate simple recursive
;;;;      functions and list manipulation in LISP.
;;;; Author: Nikhil Malakala, CSE, Aditya University
;;;; Run: sbcl --script 01-lisp-recursion-and-lists.lisp
;;;;      (or load the file in CLISP / SBCL REPL)
;;;; ============================================================

;;; ---------- Recursive functions ----------

;; Factorial: n! = n * (n-1)! , base case 0! = 1
(defun factorial (n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

;; Fibonacci: fib(n) = fib(n-1) + fib(n-2)
(defun fibonacci (n)
  (cond ((= n 0) 0)
        ((= n 1) 1)
        (t (+ (fibonacci (- n 1))
              (fibonacci (- n 2))))))

;; Sum of a list using recursion (car = head, cdr = rest)
(defun list-sum (lst)
  (if (null lst)
      0
      (+ (car lst) (list-sum (cdr lst)))))

;; Length of a list using recursion
(defun list-length-rec (lst)
  (if (null lst)
      0
      (+ 1 (list-length-rec (cdr lst)))))

;; Reverse a list using an accumulator (tail recursion)
(defun list-reverse (lst &optional (acc nil))
  (if (null lst)
      acc
      (list-reverse (cdr lst) (cons (car lst) acc))))

;; Check whether an element is present in a list
(defun member-p (item lst)
  (cond ((null lst) nil)
        ((equal item (car lst)) t)
        (t (member-p item (cdr lst)))))

;; Append two lists recursively
(defun list-append (a b)
  (if (null a)
      b
      (cons (car a) (list-append (cdr a) b))))

;;; ---------- Demonstration ----------

(defun main ()
  (format t "~%=== Recursive functions ===~%")
  (format t "factorial(5)      = ~A~%" (factorial 5))
  (format t "fibonacci(10)     = ~A~%" (fibonacci 10))

  (let ((numbers '(10 20 30 40 50)))
    (format t "~%=== List manipulation ===~%")
    (format t "List              = ~A~%" numbers)
    (format t "First element     = ~A~%" (car numbers))
    (format t "Rest of list      = ~A~%" (cdr numbers))
    (format t "Second element    = ~A~%" (cadr numbers))
    (format t "Sum               = ~A~%" (list-sum numbers))
    (format t "Length            = ~A~%" (list-length-rec numbers))
    (format t "Reversed          = ~A~%" (list-reverse numbers))
    (format t "30 present?       = ~A~%" (member-p 30 numbers))
    (format t "99 present?       = ~A~%" (member-p 99 numbers))
    (format t "Append (60 70)    = ~A~%" (list-append numbers '(60 70)))
    (format t "Cons 5 to front   = ~A~%" (cons 5 numbers))))

(main)

;;;; Sample output:
;;;; === Recursive functions ===
;;;; factorial(5)      = 120
;;;; fibonacci(10)     = 55
;;;;
;;;; === List manipulation ===
;;;; List              = (10 20 30 40 50)
;;;; First element     = 10
;;;; Rest of list      = (20 30 40 50)
;;;; Second element    = 20
;;;; Sum               = 150
;;;; Length            = 5
;;;; Reversed          = (50 40 30 20 10)
;;;; 30 present?       = T
;;;; 99 present?       = NIL
;;;; Append (60 70)    = (10 20 30 40 50 60 70)
;;;; Cons 5 to front   = (5 10 20 30 40 50)
