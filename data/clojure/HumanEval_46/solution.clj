(ns solution)

(defn- next-window
  "Slides a window of four consecutive fib4 values forward by one element."
  [[a b c d]]
  [b c d (+ a b c d)])

(defn fib4
  "The Fib4 number sequence is a sequence similar to the Fibonacci sequence
  that's defined as follows:

    (fib4 0) -> 0
    (fib4 1) -> 0
    (fib4 2) -> 2
    (fib4 3) -> 0
    (fib4 n) -> (fib4 (- n 1)) + (fib4 (- n 2)) + (fib4 (- n 3)) + (fib4 (- n 4))

  Write a function to efficiently compute the n-th element of the fib4 number
  sequence. Do not use recursion.

  n is a non-negative long. The result is a BigInt, because the values of the
  sequence quickly grow out of the range of a long.

  Examples:

    (fib4 5) ;=> 4N
    (fib4 6) ;=> 8N
    (fib4 7) ;=> 14N"
  [n]
  (first (nth (iterate next-window [0N 0N 2N 0N]) n)))
