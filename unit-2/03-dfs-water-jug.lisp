;;;; ============================================================
;;;; Artificial Intelligence Practice - UNIT II, Practice 3
;;;; Aim: Implementation of DFS (Depth First Search) for the
;;;;      Water Jug problem using LISP.
;;;; Problem: 4-litre and 3-litre jugs; measure exactly 2 litres
;;;;          in the 4-litre jug.
;;;; Author: Nikhil Malakala, CSE, Aditya University
;;;; Run: sbcl --script 03-dfs-water-jug.lisp
;;;; ============================================================

(defparameter *cap-a* 4)   ; capacity of jug A
(defparameter *cap-b* 3)   ; capacity of jug B
(defparameter *goal* 2)    ; litres wanted in jug A

;; A state is a list (a b): litres in jug A and jug B.

(defun moves (state)
  "Return a list of (action new-state) pairs reachable in one move."
  (destructuring-bind (a b) state
    (let ((result nil))
      ;; Moves are tried in this order: pour, empty, fill.
      (when (and (> a 0) (< b *cap-b*))
        (let ((pour (min a (- *cap-b* b))))
          (push (list "Pour 4L into 3L" (list (- a pour) (+ b pour))) result)))
      (when (> b 0) (push (list "Empty 3L jug" (list a 0)) result))
      (when (and (> b 0) (< a *cap-a*))
        (let ((pour (min b (- *cap-a* a))))
          (push (list "Pour 3L into 4L" (list (+ a pour) (- b pour))) result)))
      (push (list "Fill 4L jug" (list *cap-a* b)) result)
      (push (list "Fill 3L jug" (list a *cap-b*)) result)
      (when (> a 0) (push (list "Empty 4L jug" (list 0 b)) result))
      (nreverse result))))

(defun dfs (state visited path)
  "Depth-first search. Returns the solution path or NIL.
   Explores one branch fully before trying the next (backtracking)."
  (cond
    ;; Goal test
    ((= (first state) *goal*) (reverse path))
    (t
     (loop for (action next) in (moves state)
           unless (member next visited :test #'equal)
           do (let ((solution (dfs next
                                   (cons next visited)
                                   (cons (list action next) path))))
                (when solution (return solution)))))))

(defun main ()
  (let* ((start '(0 0))
         (solution (dfs start (list start) nil)))
    (format t "Start: ~A~%" start)
    (loop for (action state) in solution
          for step from 1
          do (format t "Step ~A: ~A -> ~A~%" step action state))
    (format t "Goal reached: 2 litres in the 4L jug.~%")))

(main)

;;;; Sample output:
;;;; Start: (0 0)
;;;; Step 1: Fill 4L jug -> (4 0)
;;;; Step 2: Pour 4L into 3L -> (1 3)
;;;; Step 3: Empty 3L jug -> (1 0)
;;;; Step 4: Pour 4L into 3L -> (0 1)
;;;; Step 5: Fill 4L jug -> (4 1)
;;;; Step 6: Pour 4L into 3L -> (2 3)
;;;; Goal reached: 2 litres in the 4L jug.
