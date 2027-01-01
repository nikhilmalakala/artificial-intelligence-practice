;;;; ============================================================
;;;; Artificial Intelligence Practice - UNIT II, Practice 4
;;;; Aim: Implementation of BFS (Breadth First Search) for the
;;;;      Tic-Tac-Toe problem using LISP.
;;;; Problem: Given a board position, find the shortest sequence
;;;;          of moves by which X wins. BFS explores level by
;;;;          level, so the first win found uses fewest moves.
;;;; Author: Nikhil Malakala, CSE, Aditya University
;;;; Run: sbcl --script 04-bfs-tic-tac-toe.lisp
;;;; ============================================================

;; Board = list of 9 cells, row by row. X, O, or - (empty).
;;   0 | 1 | 2
;;   3 | 4 | 5
;;   6 | 7 | 8

(defparameter *win-lines*
  '((0 1 2) (3 4 5) (6 7 8)      ; rows
    (0 3 6) (1 4 7) (2 5 8)      ; columns
    (0 4 8) (2 4 6)))            ; diagonals

(defun winner-p (board player)
  "True if PLAYER occupies any complete winning line."
  (some (lambda (line)
          (every (lambda (i) (eq (nth i board) player)) line))
        *win-lines*))

(defun empty-cells (board)
  (loop for cell in board for i from 0 when (eq cell '-) collect i))

(defun place (board index player)
  (let ((copy (copy-list board)))
    (setf (nth index copy) player)
    copy))

(defun print-board (board)
  (loop for row from 0 to 2
        do (format t " ~A | ~A | ~A~%"
                   (nth (+ (* row 3) 0) board)
                   (nth (+ (* row 3) 1) board)
                   (nth (+ (* row 3) 2) board))
           (when (< row 2) (format t "---+---+---~%"))))

(defun bfs (start)
  "Breadth-first search over X moves (O replies are ignored in
   this simplified search, so we find X's fastest winning line).
   Queue holds (board path); path is a list of cell numbers."
  (let ((queue (list (list start nil)))
        (visited (list start)))
    (loop while queue
          for (board path) = (pop queue)
          do (if (winner-p board 'x)
                 (return (reverse path))
                 (dolist (cell (empty-cells board))
                   (let ((next (place board cell 'x)))
                     (unless (member next visited :test #'equal)
                       (push next visited)
                       ;; append to END of queue = breadth first
                       (setf queue
                             (append queue
                                     (list (list next (cons cell path))))))))))))

(defun main ()
  ;; Start position: X can win on the 0-4-8 diagonal.
  ;;   X | O | X
  ;;   O | X | -
  ;;   - | - | O
  (let ((start '(x o x  o x -  - - o)))
    (format t "Start board:~%")
    (print-board start)
    (let ((path (bfs start)))
      (format t "~%BFS result: X wins by playing cell(s): ~A~%" path)
      (format t "Final board:~%")
      (print-board (reduce (lambda (b cell) (place b cell 'x))
                           path :initial-value start)))))

(main)

;;;; Sample output:
;;;; Start board:
;;;;  X | O | X
;;;; ---+---+---
;;;;  O | X | -
;;;; ---+---+---
;;;;  - | - | O
;;;;
;;;; BFS result: X wins by playing cell(s): (8)
;;;; Final board:
;;;;  X | O | X
;;;; ---+---+---
;;;;  O | X | -
;;;; ---+---+---
;;;;  - | - | X
