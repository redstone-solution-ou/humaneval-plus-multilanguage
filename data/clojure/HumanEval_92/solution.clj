(ns solution)

(defn any-int
  "Takes three numbers. Returns true if all of them are integers and one of
  them is equal to the sum of the other two. Returns false in all other cases.
  A double is never an integer here, even when it has no fractional part.

  Examples:
    (any-int 5 2 7)        ;=> true
    (any-int 3 2 2)        ;=> false
    (any-int 3 -2 1)       ;=> true
    (any-int 3.6 -2.2 2)   ;=> false"
  [x y z]
  ;; +' promotes to BigInt, so sums of large longs do not overflow.
  (and (every? integer? [x y z])
       (or (= x (+' y z))
           (= y (+' x z))
           (= z (+' x y)))))
