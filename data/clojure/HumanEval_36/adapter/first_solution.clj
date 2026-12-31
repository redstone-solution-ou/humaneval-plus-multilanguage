(ns solution)

(defn- count-sevens
  "Returns the number of times the digit 7 appears in the non-negative integer x."
  [x]
  (loop [x (long x) total 0]
    (if (zero? x)
      total
      (recur (quot x 10)
             (if (= 7 (rem x 10)) (inc total) total)))))

(defn fizz-buzz
  "Returns the number of times the digit 7 appears in the non-negative
  integers less than n that are divisible by 11 or 13.

  (fizz-buzz 50) ;=> 0
  (fizz-buzz 78) ;=> 2
  (fizz-buzz 79) ;=> 3"
  [n]
  (->> (range n)
       (filter #(or (zero? (rem % 11)) (zero? (rem % 13))))
       (map count-sevens)
       (reduce + 0)))
