(ns solution)

(defn- prime?
  "Returns true if the integer `n` is a prime number."
  [n]
  (and (> n 1)
       (loop [d 2]
         (cond
           (> d (quot n d)) true
           (zero? (rem n d)) false
           :else (recur (inc d))))))

(defn x-or-y
  "Returns the value of `x` if `n` is a prime number, and the value of `y`
  otherwise. `n`, `x` and `y` are integers (longs).

  Examples:
  (x-or-y 7 34 12) ;=> 34
  (x-or-y 15 8 5)  ;=> 5"
  [n x y]
  (if (prime? n) x y))
