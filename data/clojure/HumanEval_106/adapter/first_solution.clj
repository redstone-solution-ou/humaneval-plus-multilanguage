(ns solution)

(defn f
  "Takes a non-negative integer n and returns a vector of size n, whose
  element for each i from 1 to n is the factorial of i if i is even, or
  the sum of the numbers from 1 to i otherwise.

  i starts from 1.
  The factorial of i is the product of the numbers from 1 to i
  (1 * 2 * ... * i). It can exceed the range of a long, in which case the
  element is a BigInt.

  Example:
    (f 5) ;=> [1 2 6 24 15]"
  [n]
  (let [indices (range 1 (inc n))
        factorials (reductions *' indices)
        sums (reductions + indices)]
    (if (pos? n)
      (mapv (fn [i factorial sum]
              (if (even? i) factorial sum))
            indices
            factorials
            sums)
      [])))
