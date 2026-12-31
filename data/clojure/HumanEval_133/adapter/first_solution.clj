(ns solution)

(defn- square-of-ceiling
  "Rounds x up to the nearest integer and returns its square as a long."
  [x]
  (let [n (long (Math/ceil (double x)))]
    (* n n)))

(defn sum-squares
  "Given a sequence of numbers (integers or doubles), rounds each number up
  to the nearest integer (its ceiling), and returns the sum of the squares of
  the rounded numbers, as an integer (long). Returns 0 for an empty sequence.

  Examples:
    (sum-squares [1 2 3])     ;=> 14
    (sum-squares [1 4 9])     ;=> 98
    (sum-squares [1 3 5 7])   ;=> 84
    (sum-squares [1.4 4.2 0]) ;=> 29
    (sum-squares [-2.4 1 1])  ;=> 6"
  [numbers]
  (transduce (map square-of-ceiling) + 0 numbers))
