(ns solution)

(defn can-arrange
  "Returns the largest index of an element of the vector `arr` which is not
  greater than or equal to the element immediately preceding it. If no such
  element exists, returns -1. The given vector will not contain duplicate
  values.

  Examples:
  (can-arrange [1 2 4 3 5]) ;=> 3
  (can-arrange [1 2 3])     ;=> -1"
  [arr]
  (loop [i (dec (count arr))]
    (cond
      (< i 1) -1
      (< (nth arr i) (nth arr (dec i))) i
      :else (recur (dec i)))))
