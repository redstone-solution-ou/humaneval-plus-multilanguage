(ns solution)

(defn get-row
  "You are given two-dimensional data as a vector of vectors, which is
  similar to a matrix; however, unlike in a matrix, each row may contain
  a different number of columns.

  Given lst and an integer x, find all the integers equal to x in lst and
  return a vector of coordinates [[r1 c1] [r2 c2] ...], where each
  coordinate is a [row column] pair, with indices starting at 0.

  Sort the coordinates by row in ascending order. Within the same row,
  sort the coordinates by column in descending order.
  Return an empty vector if x does not occur in lst.

  Examples:
    (get-row [[1 2 3 4 5 6]
              [1 2 3 4 1 6]
              [1 2 3 4 5 1]]
             1)
    ;=> [[0 0] [1 4] [1 0] [2 5] [2 0]]

    (get-row [] 1)
    ;=> []

    (get-row [[] [1] [1 2 3]] 3)
    ;=> [[2 2]]"
  [lst x]
  (vec
   (for [[r row] (map-indexed vector lst)
         [c v] (reverse (map-indexed vector row))
         :when (= v x)]
     [r c])))
