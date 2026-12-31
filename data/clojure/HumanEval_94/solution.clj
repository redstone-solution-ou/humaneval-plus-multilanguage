(ns solution)

(defn- prime?
  "Returns true if n is a prime number."
  [^long n]
  (cond
    (< n 2) false
    (< n 4) true
    (even? n) false
    :else (loop [i 3]
            (cond
              (> i (quot n i)) true
              (zero? (rem n i)) false
              :else (recur (+ i 2))))))

(defn- digit-sum
  "Returns the sum of the decimal digits of the non-negative integer n."
  [^long n]
  (loop [n n
         sum 0]
    (if (zero? n)
      sum
      (recur (quot n 10) (+ sum (rem n 10))))))

(defn skjkasdkd
  "Given a vector of integers, finds the largest prime value and returns
  the sum of its digits.

  Examples:
  (skjkasdkd [0 3 2 1 3 5 7 4 5 5 5 2 181 32 4 32 3 2 32 324 4 3]) ;=> 10
  (skjkasdkd [1 0 1 8 2 4597 2 1 3 40 1 2 1 2 4 2 5 1]) ;=> 25
  (skjkasdkd [1 3 1 32 5107 34 83278 109 163 23 2323 32 30 1 9 3]) ;=> 13
  (skjkasdkd [0 724 32 71 99 32 6 0 5 91 83 0 5 6]) ;=> 11
  (skjkasdkd [0 81 12 3 1 21]) ;=> 3
  (skjkasdkd [0 8 1 2 1 7]) ;=> 7"
  [nums]
  (->> (sort > nums)
       (some #(when (prime? %) %))
       digit-sum))
