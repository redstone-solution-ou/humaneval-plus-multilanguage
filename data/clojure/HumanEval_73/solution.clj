(ns solution)

(defn smallest-change
  "Given a vector `coll` of integers, returns the minimum number of elements
  that need to be changed to make the vector palindromic. A palindromic vector
  reads the same backwards and forwards. In one change, you can change one
  element to any other element.

  Examples:
    (smallest-change [1 2 3 5 4 7 9 6]) ;=> 4
    (smallest-change [1 2 3 4 3 2 2])   ;=> 1
    (smallest-change [1 2 3 2 1])       ;=> 0"
  [coll]
  (let [half (quot (count coll) 2)]
    (->> (map not= (take half coll) (reverse coll))
         (filter true?)
         count)))
