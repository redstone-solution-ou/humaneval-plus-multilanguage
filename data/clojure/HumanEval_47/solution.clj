(ns solution)

(defn median
  "Returns the median of the numbers in the non-empty vector xs, as a double.
  When xs has an even number of elements, the median is the mean of the two
  middle elements in sorted order.

  (median [3.0 1.0 2.0 4.0 5.0])
  ;; => 3.0
  (median [-10.0 4.0 6.0 1000.0 10.0 20.0])
  ;; => 8.0"
  [xs]
  (let [sorted (vec (sort xs))
        n      (count sorted)
        mid    (quot n 2)]
    (double
     (if (odd? n)
       (nth sorted mid)
       (/ (+ (nth sorted (dec mid)) (nth sorted mid)) 2.0)))))
