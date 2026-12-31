(ns solution)

(defn generate-integers
  "Given two positive integers a and b, return a vector of the even digits
  between a and b (inclusive), in ascending order.

  For example:
  (generate-integers 2 8)   ;=> [2 4 6 8]
  (generate-integers 8 2)   ;=> [2 4 6 8]
  (generate-integers 10 14) ;=> []"
  [a b]
  (let [lo (min a b)
        hi (max a b)]
    (filterv #(<= lo % hi) [2 4 6 8])))
