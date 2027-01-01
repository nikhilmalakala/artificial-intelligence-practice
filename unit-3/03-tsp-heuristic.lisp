;;;; ============================================================
;;;; Artificial Intelligence Practice - UNIT III, Practice 3
;;;; Aim: Implementation of TSP (Travelling Salesman Problem)
;;;;      using heuristic approach (Nearest Neighbour) in LISP.
;;;; Heuristic: from the current city always go to the nearest
;;;;            unvisited city. Fast, but not always optimal.
;;;; Author: Nikhil Malakala, CSE, Aditya University
;;;; Run: sbcl --script 03-tsp-heuristic.lisp
;;;; ============================================================

;; Cities as (name x y) coordinates on a map.
(defparameter *cities*
  '((a 0 0) (b 2 3) (c 5 1) (d 6 4) (e 3 6) (f 8 2)))

(defun distance (city1 city2)
  "Euclidean distance between two cities."
  (let ((dx (- (second city2) (second city1)))
        (dy (- (third city2) (third city1))))
    (sqrt (+ (* dx dx) (* dy dy)))))

(defun nearest-neighbour (current unvisited)
  "Heuristic choice: the unvisited city closest to CURRENT."
  (reduce (lambda (best city)
            (if (< (distance current city) (distance current best))
                city
                best))
          unvisited))

(defun tsp (start cities)
  "Nearest-neighbour tour starting and ending at START.
   Returns (tour total-distance)."
  (let ((tour (list start))
        (unvisited (remove start cities))
        (total 0)
        (current start))
    (loop while unvisited
          for next = (nearest-neighbour current unvisited)
          do (incf total (distance current next))
             (push next tour)
             (setf unvisited (remove next unvisited))
             (setf current next))
    ;; Return to the starting city
    (incf total (distance current start))
    (list (reverse (cons start tour)) total)))

(defun main ()
  (destructuring-bind (tour total) (tsp (first *cities*) *cities*)
    (format t "Cities: ~{~A~^, ~}~%" (mapcar #'first *cities*))
    (format t "Nearest-neighbour tour: ~{~A~^ -> ~}~%"
            (mapcar #'first tour))
    (format t "Total distance: ~,2F units~%" total)))

(main)

;;;; Sample output:
;;;; Cities: A, B, C, D, E, F
;;;; Nearest-neighbour tour: A -> B -> E -> D -> F -> C -> A
;;;; Total distance: 21.46 units
