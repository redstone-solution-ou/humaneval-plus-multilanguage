(ns solution)

(defn simple-power?
  "Returns true if the number x is a simple power of n, and false otherwise.
  x is a simple power of n if n raised to some non-negative integer
  exponent equals x.

  x and n are integers of any sign and any size (long or BigInt).

  Examples:
    (simple-power? 1 4) ;=> true
    (simple-power? 2 2) ;=> true
    (simple-power? 8 2) ;=> true
    (simple-power? 3 2) ;=> false
    (simple-power? 3 1) ;=> false
    (simple-power? 5 3) ;=> false"
  [x n]
  (cond
    (= x 1)  true
    (= n 0)  (= x 0)
    (= x 0)  false
    (= n 1)  false
    (= n -1) (= x -1)
    ;; Here |n| >= 2 and x is not 0: divide by n as long as it is exact.
    :else (loop [r x]
            (cond
              (= r 1)           true
              (zero? (rem r n)) (recur (quot r n))
              :else             false))))
