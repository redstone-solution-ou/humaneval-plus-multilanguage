(ns solution)

(defn- digit-sum
  "Returns the sum of the decimal digits of the non-negative integer n."
  [n]
  (loop [n (long n)
         sum 0]
    (if (zero? n)
      sum
      (recur (quot n 10) (+ sum (rem n 10))))))

(defn solve
  "Given a non-negative integer n, returns the sum of its decimal digits
  as a binary string.

  Examples:
    For n = 1000, the sum of the digits is 1, so the result is \"1\".
    For n = 150, the sum of the digits is 6, so the result is \"110\".
    For n = 147, the sum of the digits is 12, so the result is \"1100\".

    (solve 1000) ;=> \"1\"
    (solve 150)  ;=> \"110\"
    (solve 147)  ;=> \"1100\"

  Constraints: 0 <= n <= 10000."
  [n]
  (Long/toBinaryString (long (digit-sum n))))
