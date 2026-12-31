(ns solution)

(defn max-fill
  "You are given a rectangular grid of wells, as a vector of rows. Each row
  represents a single well, and each 1 in a row represents a single unit of
  water. Each well has a corresponding bucket that can be used to extract water
  from it, and all buckets have the same capacity.

  Empty the wells with the buckets, and return the number of times you need to
  lower the buckets. A bucket only takes water from its own well.

  Examples:

    (max-fill [[0 0 1 0] [0 1 0 0] [1 1 1 1]] 1)
    ;; => 6

    (max-fill [[0 0 1 1] [0 0 0 0] [1 1 1 1] [0 1 1 1]] 2)
    ;; => 5

    (max-fill [[0 0 0] [0 0 0]] 5)
    ;; => 0

  Constraints:
    * all wells have the same length
    * 1 <= (count grid) <= 100
    * 1 <= (count (first grid)) <= 100
    * each value of the grid is 0 or 1
    * 1 <= capacity <= 10"
  [grid capacity]
  (reduce + (map (fn [well]
                   (quot (+ (reduce + well) (dec capacity)) capacity))
                 grid)))
