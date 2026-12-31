(ns solution)

(defn closest-integer
  "Takes a string representing a number and returns the closest integer to it.
  If the number is equidistant from two integers, rounds it away from zero.
  The result is a BigInt.

  Examples:
    (closest-integer \"10\")   ;=> 10N
    (closest-integer \"15.3\") ;=> 15N

  Note:
  Rounding away from zero means that if the given number is equidistant
  from two integers, the one to return is the one that is the farthest
  from zero. For example, (closest-integer \"14.5\") should return 15N and
  (closest-integer \"-14.5\") should return -15N."
  [value]
  ;; BigDecimal holds the exact decimal value of the string.
  ;; HALF_UP rounds ties away from zero, for negative numbers too.
  (let [number (BigDecimal. (.trim ^String value))]
    (bigint (.toBigInteger (.setScale number 0 java.math.RoundingMode/HALF_UP)))))
