(ns solution)

(defn sort-third
  "Takes a vector `coll` of mutually comparable elements and returns a vector
  that is identical to `coll` at the indices that are not divisible by three,
  while its values at the indices that are divisible by three are the values of
  `coll` at those same indices, but sorted in ascending order.

  (sort-third [1 2 3])
  ;; => [1 2 3]
  (sort-third [5 6 3 4 8 9 2])
  ;; => [2 6 3 4 8 9 5]"
  [coll]
  (let [v (vec coll)
        thirds (sort (take-nth 3 v))]
    (reduce (fn [acc [i x]] (assoc acc i x))
            v
            (map vector (range 0 (count v) 3) thirds))))
