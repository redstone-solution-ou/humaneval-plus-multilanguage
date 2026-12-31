(ns solution)

(defn sorted-ascending?
  "Given a vector of numbers, returns true if they are sorted in ascending
  order, false otherwise. If the vector has more than 1 duplicate of the same
  number, returns false. Assume no negative numbers and only integers.

  Examples:
    (sorted-ascending? [5])                   ;=> true
    (sorted-ascending? [1 2 3 4 5])           ;=> true
    (sorted-ascending? [1 3 2 4 5])           ;=> false
    (sorted-ascending? [1 2 3 4 5 6])         ;=> true
    (sorted-ascending? [1 2 3 4 5 6 7])       ;=> true
    (sorted-ascending? [1 3 2 4 5 6 7])       ;=> false
    (sorted-ascending? [1 2 2 3 3 4])         ;=> true
    (sorted-ascending? [1 2 2 2 3 4])         ;=> false"
  [numbers]
  (and (or (empty? numbers) (apply <= numbers))
       (every? #(<= % 2) (vals (frequencies numbers)))))
