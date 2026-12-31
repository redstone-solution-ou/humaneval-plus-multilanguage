(ns solution)

(defn- all-digits-odd?
  "Returns true if the positive integer n has no even digit."
  [n]
  (loop [n (long n)]
    (cond
      (zero? n) true
      (even? n) false
      :else (recur (quot n 10)))))

(defn unique-digits
  "Given a collection xs of positive integers, returns a vector, sorted in
  increasing order, of all the elements that have no even digit.

  Examples:
    (unique-digits [15 33 1422 1])     ;=> [1 15 33]
    (unique-digits [152 323 1422 10])  ;=> []"
  [xs]
  (vec (sort (filter all-digits-odd? xs))))
