(ns solution)

(defn- gap
  "Distance between the two numbers of an ascending pair."
  [[a b]]
  (- b a))

(defn find-closest-elements
  "From a supplied vector of doubles (of length at least two), selects the two
  that are the closest to each other and returns them in order, as a vector
  [smaller larger].

  (find-closest-elements [1.0 2.0 3.0 4.0 5.0 2.2]) ;=> [2.0 2.2]
  (find-closest-elements [1.0 2.0 3.0 4.0 5.0 2.0]) ;=> [2.0 2.0]"
  [numbers]
  (->> (sort numbers)
       (partition 2 1)
       (reduce (fn [best pair]
                 (if (< (gap pair) (gap best)) pair best)))
       vec))
