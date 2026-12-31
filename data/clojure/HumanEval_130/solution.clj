(ns solution)

(defn- even-term
  "The term of the sequence at the even index i."
  [i]
  (+ 1.0 (/ i 2)))

(defn- next-term
  "The term at index i, given the vector of all the terms before it."
  [terms i]
  (cond
    (even? i) (even-term i)
    (= i 1) 3.0
    :else (+ (nth terms (- i 1))
             (nth terms (- i 2))
             (even-term (inc i)))))

;; Everyone knows the Fibonacci sequence, it was studied deeply by
;; mathematicians in the last couple of centuries. However, what people don't
;; know is the Tribonacci sequence.
;;
;; The Tribonacci sequence is defined by the recurrence:
;;   (t 1) = 3
;;   (t n) = 1 + n / 2, if n is even
;;   (t n) = (t (n - 1)) + (t (n - 2)) + (t (n + 1)), if n is odd
;;
;; For example:
;;   (t 2) = 1 + (2 / 2) = 2
;;   (t 4) = 3
;;   (t 3) = (t 2) + (t 1) + (t 4)
;;         = 2 + 3 + 3 = 8
;;
;; Given a non-negative integer n, returns a vector of the first n + 1 numbers
;; of the Tribonacci sequence, (t 0) to (t n), as doubles.
;;
;; Examples:
;;   (tri 3) ;=> [1.0 3.0 2.0 8.0]
(defn tri [n]
  (reduce (fn [terms i] (conj terms (next-term terms i)))
          []
          (range (inc n))))
