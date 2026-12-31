(ns solution)

(defn- half-even
  "Divides the non-negative integer x by 2, rounding a tie to the even integer."
  [x]
  (let [q (quot x 2)]
    (if (and (odd? x) (odd? q))
      (inc q)
      q)))

(defn rounded-avg
  "Given two positive integers n and m, computes the average of the integers
  from n through m (including n and m), rounds it to the nearest integer
  (a tie rounds to the even integer), and returns it as a binary string
  prefixed with \"0b\".
  If n is greater than m, returns -1.

  Examples:
  (rounded-avg 1 5)   ;=> \"0b11\"
  (rounded-avg 7 5)   ;=> -1
  (rounded-avg 10 20) ;=> \"0b1111\"
  (rounded-avg 20 33) ;=> \"0b11010\""
  [n m]
  (if (> n m)
    -1
    (str "0b" (Long/toBinaryString (long (half-even (+ n m)))))))
