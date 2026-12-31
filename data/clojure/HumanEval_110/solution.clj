(ns solution)

(defn exchange
  "Takes two vectors of integers and determines whether it is possible to
  exchange elements between them so that lst1 contains only even numbers.

  There is no limit on the number of elements exchanged between lst1 and lst2.
  Returns \"YES\" if exchanging elements between lst1 and lst2 can make every
  element of lst1 even, and \"NO\" otherwise.

  Both input vectors are assumed to be non-empty.

  Examples:
    (exchange [1 2 3 4] [1 2 3 4]) ;=> \"YES\"
    (exchange [1 2 3 4] [1 5 3 4]) ;=> \"NO\""
  [lst1 lst2]
  (let [odds-in-lst1 (count (filter odd? lst1))
        evens-in-lst2 (count (filter even? lst2))]
    (if (<= odds-in-lst1 evens-in-lst2) "YES" "NO")))
