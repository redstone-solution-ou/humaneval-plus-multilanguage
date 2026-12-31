(ns solution)

(defn rolling-max
  "Given a sequence of integers, returns a vector of the rolling maximum:
  the element at each index is the largest element of `numbers` seen up to
  and including that index. Returns an empty vector when `numbers` is empty.

  (rolling-max [1 2 3 2 3 4 2])
  ;=> [1 2 3 3 3 4 4]"
  [numbers]
  (if (seq numbers)
    (vec (reductions max numbers))
    []))
