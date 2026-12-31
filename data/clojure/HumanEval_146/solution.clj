(ns solution)

(defn- first-digit
  "Returns the most significant decimal digit of the positive integer n."
  [n]
  (if (< n 10)
    n
    (recur (quot n 10))))

(defn special-filter
  "Given a sequence of integers nums, returns the number of elements that are
  greater than 10 and whose first and last digits are both odd (1, 3, 5, 7, 9).

  Examples:
  (special-filter [15 -73 14 -15])      ;=> 1
  (special-filter [33 -2 -3 45 21 109]) ;=> 2"
  ^long [nums]
  (count (filter (fn [n]
                   (and (> n 10)
                        (odd? n)
                        (odd? (first-digit n))))
                 nums)))
