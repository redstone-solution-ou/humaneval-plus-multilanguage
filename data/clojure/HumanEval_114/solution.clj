(ns solution)

(defn min-sub-array-sum
  "Given a vector of integers nums, returns the minimum sum of any non-empty
  contiguous sub-array of nums.

  Examples:
    (min-sub-array-sum [2 3 4 1 2 4]) ;=> 1
    (min-sub-array-sum [-1 -2 -3])    ;=> -6"
  [nums]
  (->> nums
       ;; Each step is the minimum sum of a sub-array that ends at x.
       (reductions (fn [ending-here x] (min x (+ ending-here x))))
       (reduce min)))
