(ns solution)

(defn- smallest-neighbor-of-one
  "Returns the smallest value on the cells that share an edge with the cell
  that contains 1."
  [grid]
  (let [n (count grid)
        [row col] (first (for [r (range n)
                               c (range n)
                               :when (= 1 (get-in grid [r c]))]
                           [r c]))]
    (->> [[-1 0] [1 0] [0 -1] [0 1]]
         (keep (fn [[dr dc]]
                 (get-in grid [(+ row dr) (+ col dc)])))
         (apply min))))

(defn min-path
  "Given a grid with n rows and n columns (n >= 2), as a vector of row vectors,
  and a positive integer k, each cell of the grid contains a value. Every
  integer in the range [1, n * n] inclusive appears exactly once on the cells
  of the grid.

  Find the minimum path of length k in the grid. You can start from any cell,
  and in each step you can move to any of the neighbor cells, in other words,
  to a cell which shares an edge with the current cell.

  A path of length k visits exactly k cells (not necessarily distinct).
  You CANNOT go off the grid.

  A path a (of length k) is less than a path b (of length k) if the sequence of
  the values on the cells that a goes through is lexicographically less than
  the sequence of the values on the cells that b goes through: there is an
  index i (0 <= i < k) such that the value at i in the first sequence is less
  than the value at i in the second one, and the values at every index j
  (0 <= j < i) are equal.

  It is guaranteed that the answer is unique.
  Return a vector of the values on the cells that the minimum path goes
  through, in order.

  Examples:

    (min-path [[1 2 3] [4 5 6] [7 8 9]] 3)
    ;; => [1 2 1]

    (min-path [[5 9 3] [4 1 6] [7 8 2]] 1)
    ;; => [1]"
  [grid k]
  (vec (take k (cycle [1 (smallest-neighbor-of-one grid)]))))
