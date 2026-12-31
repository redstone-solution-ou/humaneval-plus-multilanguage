(ns solution)

(defn- prime?
  "Returns true if the integer k, with k >= 2, is a prime number."
  [k]
  (loop [d 2]
    (cond
      (> (* d d) k) true
      (zero? (rem k d)) false
      :else (recur (inc d)))))

(defn count-up-to
  "Takes a non-negative integer n and returns a vector of all the prime
  numbers that are less than n, in ascending order.

  Examples:
    (count-up-to 5)  ;=> [2 3]
    (count-up-to 11) ;=> [2 3 5 7]
    (count-up-to 0)  ;=> []
    (count-up-to 20) ;=> [2 3 5 7 11 13 17 19]
    (count-up-to 1)  ;=> []
    (count-up-to 18) ;=> [2 3 5 7 11 13 17]"
  [n]
  (filterv prime? (range 2 n)))
