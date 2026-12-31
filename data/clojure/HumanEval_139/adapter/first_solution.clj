(ns solution)

(defn special-factorial
  "The Brazilian factorial is defined as:

    brazilian-factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!

  where n > 0.

  Takes a positive integer n and returns its special (Brazilian) factorial
  as a BigInt, since the result quickly exceeds the range of a long.

  For example:

    (special-factorial 4) ;=> 288N"
  [n]
  (->> (range 1 (inc n))
       (reductions * 1N)
       (reduce * 1N)))
