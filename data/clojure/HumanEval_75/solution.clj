(ns solution)

(defn- prime-factors
  "Returns the prime factors of n, with multiplicity, in ascending order.
  Returns an empty vector when n is less than 2."
  [n]
  (loop [n n
         d 2
         factors []]
    (cond
      (< n 2) factors
      (> (* d d) n) (conj factors n)
      (zero? (rem n d)) (recur (quot n d) d (conj factors d))
      :else (recur n (inc d) factors))))

(defn multiply-prime?
  "Returns true if the integer `a` is the product of exactly 3 prime
  numbers (not necessarily distinct), and false otherwise.
  `a` is less than 100.

  Example:
  (multiply-prime? 30) ;=> true
  ; 30 = 2 * 3 * 5"
  [a]
  (= 3 (count (prime-factors a))))
