(ns solution)

(defn largest-smallest-integers
  "Returns a vector [a b], where a is the largest of the negative integers
  and b is the smallest of the positive integers in coll.
  If there are no negative or no positive integers, the corresponding
  element is nil.

  Examples:
  (largest-smallest-integers [2 4 1 3 5 7]) ;=> [nil 1]
  (largest-smallest-integers [])            ;=> [nil nil]
  (largest-smallest-integers [0])           ;=> [nil nil]"
  [coll]
  (let [negatives (filter neg? coll)
        positives (filter pos? coll)]
    [(when (seq negatives) (apply max negatives))
     (when (seq positives) (apply min positives))]))
