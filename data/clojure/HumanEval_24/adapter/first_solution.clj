(ns solution)

(defn- smallest-prime-factor
  "Returns the smallest factor of n that is greater than 1, for n >= 2."
  [n]
  (loop [d 2]
    (cond
      (> (* d d) n) n
      (zero? (rem n d)) d
      :else (recur (inc d)))))

(defn largest-divisor
  "For a given integer n (n >= 2), returns the largest integer that divides n
  evenly and is smaller than n.

  (largest-divisor 15) ;=> 5"
  [n]
  (quot n (smallest-prime-factor n)))
