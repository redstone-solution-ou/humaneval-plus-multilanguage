(ns solution)

(defn pairs-sum-to-zero?
  "Takes a vector of integers. Returns true if two distinct elements of the
  vector (elements at different positions) sum to zero, and false otherwise.

  (pairs-sum-to-zero? [1 3 5 0])      ;=> false
  (pairs-sum-to-zero? [1 3 -2 1])     ;=> false
  (pairs-sum-to-zero? [1 2 3 7])      ;=> false
  (pairs-sum-to-zero? [2 4 -5 3 5 7]) ;=> true
  (pairs-sum-to-zero? [1])            ;=> false"
  [numbers]
  (loop [seen #{}
         remaining (seq numbers)]
    (if remaining
      (let [n (first remaining)]
        (if (contains? seen (-' n))
          true
          (recur (conj seen n) (next remaining))))
      false)))
