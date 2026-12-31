(ns solution)

(defn- sign
  "Returns 1, -1 or 0 according to the sign of `n`."
  [n]
  (cond
    (pos? n) 1
    (neg? n) -1
    :else 0))

(defn prod-signs
  "Given a vector `arr` of integers, returns the sum of the magnitudes of the
  integers multiplied by the product of the signs of all the numbers in `arr`,
  where each sign is represented by 1, -1 or 0.
  Returns nil when `arr` is empty.

  Examples:
    (prod-signs [1 2 2 -4]) ;=> -9
    (prod-signs [0 1])      ;=> 0
    (prod-signs [])         ;=> nil"
  [arr]
  (when (seq arr)
    (* (transduce (map abs) + arr)
       (transduce (map sign) * arr))))
