(ns solution)

(defn- count-descents
  "Counts the positions where an element is greater than its successor,
  treating `arr` as circular."
  [arr]
  (->> (map > arr (concat (rest arr) (take 1 arr)))
       (filter true?)
       count))

(defn move-one-ball
  "Given a vector `arr` of N randomly ordered integers, determines whether it
  is possible to get a vector sorted in non-decreasing order by performing the
  following operation on it any number of times (including zero):

    right shift: move every element one position to the right; the last
    element moves to the starting position, i.e. index 0.

  Returns true if the sorted vector can be obtained this way, false otherwise.
  Returns true if `arr` is empty.

  Note: the elements of `arr` are guaranteed to be unique.

  Examples:

    (move-one-ball [3 4 5 1 2]) ;=> true
    Explanation: by performing 2 right shifts, non-decreasing order can be
    achieved for the given vector.

    (move-one-ball [3 5 4 1 2]) ;=> false
    Explanation: it is not possible to get non-decreasing order for the given
    vector by performing any number of right shifts."
  [arr]
  (<= (count-descents arr) 1))
