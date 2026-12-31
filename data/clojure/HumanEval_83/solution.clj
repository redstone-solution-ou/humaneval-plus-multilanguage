(ns solution)

(defn starts-one-ends
  "Given a positive integer n, returns the count of the n-digit positive
  integers that start or end with 1.

  The count can exceed the range of a long, so it is returned as an
  arbitrary-precision integer (BigInt)."
  [n]
  (if (= n 1)
    1N
    (* 18N (bigint (.pow (biginteger 10) (int (- n 2)))))))
