(ns solution)

(defn- mean
  "Returns the arithmetic mean of a non-empty sequence of numbers."
  [xs]
  (/ (reduce + xs) (count xs)))

(defn mean-absolute-deviation
  "Given a non-empty sequence of doubles, returns the Mean Absolute Deviation
  around the mean of this dataset, as a double.

  Mean Absolute Deviation is the average absolute difference between each
  element and a centerpoint (the mean in this case):

    MAD = average | x - x_mean |

  Example:

    (mean-absolute-deviation [1.0 2.0 3.0 4.0]) ;=> 1.0"
  [numbers]
  (let [center (mean numbers)]
    (mean (map #(abs (- % center)) numbers))))
