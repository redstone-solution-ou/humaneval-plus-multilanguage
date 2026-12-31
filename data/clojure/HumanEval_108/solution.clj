(ns solution)

(defn- signed-digit-sum
  "Returns the sum of the digits of n, where the first digit of a negative
  number counts as negative."
  [n]
  (let [negative? (neg? n)
        text      (str n)
        digits    (mapv #(Character/digit (char %) 10)
                        (if negative? (subs text 1) text))
        total     (reduce + digits)]
    (if negative?
      (- total (* 2 (first digits)))
      total)))

(defn count-nums
  "Takes a sequence of integers and returns the number of elements whose
  sum of digits is greater than 0.

  If a number is negative, then its first signed digit is negative:
  e.g. -123 has signed digits -1, 2, and 3.

  The integers may be of any size (long or BigInt).

  Examples:
    (count-nums [])           ;=> 0
    (count-nums [-1 11 -11])  ;=> 1
    (count-nums [1 1 2])      ;=> 3"
  [nums]
  (count (filter #(pos? (signed-digit-sum %)) nums)))
