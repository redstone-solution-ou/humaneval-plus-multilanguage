(ns solution)

(defn has-close-elements?
  "Returns true if any two numbers in the vector `numbers` (doubles) are closer
  to each other than `threshold` (a double), and false otherwise.

  (has-close-elements? [1.0 2.0 3.0] 0.5)
  ;=> false
  (has-close-elements? [1.0 2.8 3.0 4.0 5.0 2.0] 0.3)
  ;=> true"
  [numbers threshold]
  (let [sorted (sort numbers)]
    (boolean
     (some (fn [[a b]] (< (- b a) threshold))
           (map vector sorted (rest sorted))))))
