(ns solution)

(defn fibfib
  "The FibFib number sequence is a sequence similar to the Fibonacci sequence
  that is defined as follows:

    (fibfib 0) = 0
    (fibfib 1) = 0
    (fibfib 2) = 1
    (fibfib n) = (fibfib (- n 1)) + (fibfib (- n 2)) + (fibfib (- n 3))

  Efficiently computes the n-th element of the fibfib number sequence, where n
  is a non-negative integer. The result can exceed the range of a long, in
  which case it must be a BigInt.

  Examples:

    (fibfib 1) ;=> 0
    (fibfib 5) ;=> 4
    (fibfib 8) ;=> 24"
  [n]
  (loop [i n
         a 0N
         b 0N
         c 1N]
    (if (pos? i)
      (recur (dec i) b c (+ a b c))
      a)))
