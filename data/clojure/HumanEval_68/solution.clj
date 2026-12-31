(ns solution)

(defn pluck
  "Given a vector representing a branch of a tree that has non-negative
  integer nodes, plucks one of the nodes and returns it.

  The plucked node is the node with the smallest even value. If multiple
  nodes with the same smallest even value are found, the node that has the
  smallest index is plucked.

  The plucked node is returned as a vector [smallest-value index]. If there
  are no even values or the given vector is empty, returns [].

  Example 1:
    (pluck [4 2 3]) ;=> [2 1]
    2 is the smallest even value, and it has index 1.

  Example 2:
    (pluck [1 2 3]) ;=> [2 1]
    2 is the smallest even value, and it has index 1.

  Example 3:
    (pluck []) ;=> []

  Example 4:
    (pluck [5 0 3 0 4 2]) ;=> [0 1]
    0 is the smallest value, but there are two zeros, so the first zero,
    which has the smallest index, is chosen.

  Constraints:
    * (<= 0 (count nodes) 10000)
    * every node is a non-negative integer"
  [nodes]
  (let [evens (keep-indexed (fn [i v] (when (even? v) [v i])) nodes)]
    ;; Vectors of equal length compare element by element: value, then index.
    (or (first (sort evens)) [])))
