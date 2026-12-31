(ns solution)

;; Given a vector of numbers, returns the sum of the squares of the numbers
;; that are odd. Ignores numbers that are negative or not integers. A
;; floating-point number is never an integer here, even when its fractional
;; part is zero (3.0 is ignored).
;;
;; (double-the-difference [1 3 2 0])  ;=> 10  ; 1 + 9 + 0 + 0
;; (double-the-difference [-1 -2 0])  ;=> 0
;; (double-the-difference [9 -2])     ;=> 81
;; (double-the-difference [0])        ;=> 0
;;
;; If the input vector is empty, returns 0.
(defn double-the-difference [numbers]
  (->> numbers
       (filter #(and (integer? %) (pos? %) (odd? %)))
       (map #(* % %))
       (reduce + 0)))
