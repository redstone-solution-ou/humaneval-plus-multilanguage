(ns solution)

(defn sum-odd-at-even-positions
  "Given a non-empty sequence of integers, returns the sum of all of the odd
  elements that are in even positions (positions are zero-based).

  Examples:
    (sum-odd-at-even-positions [5 8 7 1])      ;=> 12
    (sum-odd-at-even-positions [3 3 3 3 3])    ;=> 9
    (sum-odd-at-even-positions [30 13 24 321]) ;=> 0"
  [coll]
  (->> coll
       (take-nth 2)
       (filter odd?)
       (reduce + 0)))
