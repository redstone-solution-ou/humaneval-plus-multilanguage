(ns solution)

(defn largest-prime-factor
  "Returns the largest prime factor of n. Assumes n > 1 and is not a prime.

  (largest-prime-factor 13195) ;=> 29
  (largest-prime-factor 2048)  ;=> 2"
  ^long [^long n]
  (loop [m n
         d 2]
    (cond
      (> d (quot m d)) m
      (zero? (rem m d)) (recur (quot m d) d)
      :else (recur m (inc d)))))
