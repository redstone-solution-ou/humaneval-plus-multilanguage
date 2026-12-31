(ns solution)

(defn modp
  "Returns 2^n modulo p (be aware of numerics).

  n is a non-negative integer and p is a positive integer.

  (modp 3 5)
  ;; => 3
  (modp 1101 101)
  ;; => 2
  (modp 0 101)
  ;; => 1
  (modp 3 11)
  ;; => 8
  (modp 100 101)
  ;; => 1"
  [n p]
  (long (.modPow (biginteger 2) (biginteger n) (biginteger p))))
