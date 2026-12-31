(ns solution)

(defn sum-squares
  "Takes a sequence of integers `nums` and transforms each entry by its
  zero-based index:

  - if the index is a multiple of 3, the entry is squared;
  - if the index is a multiple of 4 and not a multiple of 3, the entry is cubed;
  - otherwise the entry is left unchanged.

  Returns the sum of all the resulting entries. The entries fit in a long, but
  the sum may not: the result must be exact, as a BigInt when it is out of the
  range of long.

  Examples:

    (sum-squares [1 2 3])         ;=> 6
    (sum-squares [])              ;=> 0
    (sum-squares [-1 -5 2 -1 -5]) ;=> -126"
  [nums]
  (throw (UnsupportedOperationException. "not implemented")))
