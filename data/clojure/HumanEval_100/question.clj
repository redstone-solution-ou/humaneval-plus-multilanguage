(ns solution)

(defn make-a-pile
  "Given a positive integer n, make a pile of n levels of stones.

  The first level has n stones. The number of stones in the next level is:
    - the next odd number if n is odd.
    - the next even number if n is even.

  Returns a vector of the number of stones in each level, where the element
  at index i is the number of stones in level (i+1).

  Examples:
    (make-a-pile 3) ;=> [3 5 7]"
  [n]
  (throw (UnsupportedOperationException. "not implemented")))
