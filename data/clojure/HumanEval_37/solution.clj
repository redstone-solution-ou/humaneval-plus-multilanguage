(ns solution)

(defn sort-even
  "Takes a sequence of numbers xs and returns a vector that is identical to xs
  at the odd indices, while its values at the even indices are the values at
  the even indices of xs, but sorted in ascending order.

  Indices are zero-based.

  (sort-even [1 2 3])
  ;=> [1 2 3]
  (sort-even [5 6 3 4])
  ;=> [3 6 5 4]"
  [xs]
  (let [v (vec xs)
        evens (sort (take-nth 2 v))]
    (reduce (fn [acc [i x]] (assoc acc i x))
            v
            (map vector (range 0 (count v) 2) evens))))
