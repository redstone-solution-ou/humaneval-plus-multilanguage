(ns solution)

(defn factorize
  "Returns a vector of the prime factors of the integer n (n >= 2), in order
  from smallest to largest. Each factor is listed as many times as it appears
  in the factorization, so the product of all the factors is equal to n.

  (factorize 8)  ;=> [2 2 2]
  (factorize 25) ;=> [5 5]
  (factorize 70) ;=> [2 5 7]"
  [n]
  (loop [m (long n)
         d 2
         factors []]
    (cond
      (< m 2) factors
      (> d (quot m d)) (conj factors m)
      (zero? (rem m d)) (recur (quot m d) d (conj factors d))
      :else (recur m (inc d) factors))))
