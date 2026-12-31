(ns solution)

(defn search
  "Given a non-empty vector of positive integers, returns the greatest integer
  that is greater than zero and whose frequency is greater than or equal to
  its own value. The frequency of an integer is the number of times it appears
  in the vector. Returns -1 if no such integer exists.

  Examples:
    (search [4 1 2 2 3 1])       ;=> 2
    (search [1 2 2 3 3 3 4 4 4]) ;=> 3
    (search [5 5 4 4 4])         ;=> -1"
  [nums]
  (->> (frequencies nums)
       (filter (fn [[n cnt]] (and (pos? n) (>= cnt n))))
       (map first)
       (reduce max -1)))
