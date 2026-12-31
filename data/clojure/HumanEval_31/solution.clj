(ns solution)

(defn prime?
  "Returns true if the integer n is prime, and false otherwise.

  (prime? 6)     ;=> false
  (prime? 101)   ;=> true
  (prime? 11)    ;=> true
  (prime? 13441) ;=> true
  (prime? 61)    ;=> true
  (prime? 4)     ;=> false
  (prime? 1)     ;=> false"
  [n]
  (let [n (long n)]
    (cond
      (< n 2) false
      (< n 4) true
      (even? n) false
      :else (loop [d 3]
              (cond
                (> d (quot n d)) true
                (zero? (rem n d)) false
                :else (recur (+ d 2)))))))
