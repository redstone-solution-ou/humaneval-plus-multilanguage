(ns solution)

(defn greatest-common-divisor
  "Returns the greatest common divisor of the two integers a and b.

  (greatest-common-divisor 3 5)
  ;=> 1
  (greatest-common-divisor 25 15)
  ;=> 5"
  ^long [^long a ^long b]
  (loop [x a
         y b]
    (if (zero? y)
      (Math/abs x)
      (recur y (rem x y)))))
