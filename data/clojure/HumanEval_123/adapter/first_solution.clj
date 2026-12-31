(ns solution)

(defn- next-term
  "Returns the term that follows n in a Collatz sequence."
  [n]
  (if (even? n)
    (quot n 2)
    (inc' (*' 3 n))))

(defn get-odd-collatz
  "Given a positive integer n, returns a sorted vector of the odd numbers in
  the Collatz sequence of n.

  The Collatz conjecture is a conjecture in mathematics that concerns a
  sequence defined as follows: start with any positive integer n. Then each
  term is obtained from the previous term as follows: if the previous term is
  even, the next term is one half of the previous term. If the previous term is
  odd, the next term is 3 times the previous term plus 1. The conjecture is
  that no matter what value of n, the sequence will always reach 1.

  Notes:
    1. The Collatz sequence of 1 is [1].
    2. The returned vector is sorted in increasing order.
    3. n and the terms of the sequence can be out of the range of a long
       (n is then a BigInt).

  For example:
    (get-odd-collatz 5) ;=> [1 5]
    ; The Collatz sequence for 5 is [5 16 8 4 2 1], so the odd numbers are
    ; only 1 and 5."
  [n]
  (->> (iterate next-term n)
       (take-while #(not= 1 %))
       (filter odd?)
       (cons 1)
       sort
       vec))
