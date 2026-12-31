(ns solution)

(defn add
  "Given a non-empty vector of integers coll, returns the sum of the even
  elements that are at odd (zero-based) indices.

  Examples:
    (add [4 2 6 7]) ;=> 2"
  [coll]
  (->> (rest coll)
       (take-nth 2)
       (filter even?)
       (reduce + 0)))
