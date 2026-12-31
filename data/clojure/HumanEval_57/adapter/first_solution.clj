(ns solution)

(defn monotonic?
  "Returns true if the numbers in coll are monotonically increasing or
  decreasing, false otherwise. Equal neighbours are allowed.

  (monotonic? [1 2 4 20])
  ;; => true
  (monotonic? [1 20 4 10])
  ;; => false
  (monotonic? [4 1 0 -10])
  ;; => true"
  [coll]
  (or (empty? coll)
      (apply <= coll)
      (apply >= coll)))
