(ns solution)

(defn rescale-to-unit
  "Given a sequence of numbers (of at least two elements), applies a linear
  transform to it, such that the smallest number becomes 0 and the largest
  becomes 1. Returns a sequence of doubles, in the same order.

  (rescale-to-unit [1.0 2.0 3.0 4.0 5.0])
  ;=> [0.0 0.25 0.5 0.75 1.0]"
  [numbers]
  (let [lo (double (apply min numbers))
        hi (double (apply max numbers))
        spread (- hi lo)]
    (mapv (fn [x] (/ (- (double x) lo) spread)) numbers)))
