(ns solution)

(defn- digit-sum
  "Sum of the decimal digits of n, where the leading digit carries the sign of n."
  [n]
  (loop [n n
         sum 0]
    (if (< -10 n 10)
      (+ sum n)
      (recur (quot n 10) (+ sum (abs (rem n 10)))))))

(defn order-by-points
  "Sorts the given collection of integers in ascending order according to
  the sum of their digits.
  Note: if there are several items with similar sum of their digits,
  order them based on their index in the original collection.

  For example:
    (order-by-points [1 11 -1 -11 -12]) ;=> (-1 -11 1 -12 11)
    (order-by-points [])                ;=> ()"
  [nums]
  (sort-by digit-sum nums))
