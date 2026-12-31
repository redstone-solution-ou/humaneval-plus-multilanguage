(ns solution)

(defn strange-sort-list
  "Given a collection of integers, returns a vector of them in strange order.

  Strange sorting is when you start with the minimum value, then take the
  maximum of the remaining integers, then the minimum, and so on.

  Examples:
    (strange-sort-list [1 2 3 4]) ;=> [1 4 2 3]
    (strange-sort-list [5 5 5 5]) ;=> [5 5 5 5]
    (strange-sort-list [])        ;=> []"
  [coll]
  (throw (UnsupportedOperationException. "not implemented")))
