(ns solution)

(defn- count-ones
  "Returns the number of ones in the binary representation of |n|."
  [n]
  (Long/bitCount (abs (long n))))

(defn sort-array
  "Sorts a collection of integers in ascending order of the number of ones in
  their binary representation. Integers with the same number of ones are sorted
  by their numeric value, in ascending order.

  For a negative integer, count the ones in the binary representation of its
  absolute value (for example, -6 has two ones, because 6 is 110 in binary).

  Returns a sequence of the sorted integers, which is empty (not nil) when arr
  is empty.

  Examples:
    (sort-array [1 5 2 3 4])      ;=> (1 2 4 3 5)
    (sort-array [-2 -3 -4 -5 -6]) ;=> (-4 -2 -6 -5 -3)
    (sort-array [1 0 2 3 4])      ;=> (0 1 2 4 3)"
  [arr]
  (sort-by (juxt count-ones identity) arr))
