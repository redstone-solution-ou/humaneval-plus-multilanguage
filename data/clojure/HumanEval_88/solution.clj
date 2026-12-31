(ns solution)

(defn sort-array
  "Given a vector of non-negative integers (longs), returns a sorted vector of
  its elements. The order is ascending if the sum of the first and last elements
  is odd, and descending if that sum is even.

  Note:
  * The elements can be as large as Long/MAX_VALUE, so the sum of the first and
    last elements may not fit in a long.

  Examples:
  (sort-array [])              ;=> []
  (sort-array [5])             ;=> [5]
  (sort-array [2 4 3 0 1 5])   ;=> [0 1 2 3 4 5]
  (sort-array [2 4 3 0 1 5 6]) ;=> [6 5 4 3 2 1 0]"
  [coll]
  (cond
    (empty? coll) []
    ;; The sum is odd exactly when the two parities differ.
    (not= (odd? (first coll)) (odd? (last coll))) (vec (sort coll))
    :else (vec (sort > coll))))
