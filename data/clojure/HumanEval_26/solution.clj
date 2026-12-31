(ns solution)

(defn remove-duplicates
  "From a sequence of integers, removes all elements that occur more than once.
  Keeps the order of the remaining elements the same as in the input.

  (remove-duplicates [1 2 3 2 4])
  ;=> [1 3 4]"
  [numbers]
  (let [counts (frequencies numbers)]
    (filterv #(= 1 (counts %)) numbers)))
