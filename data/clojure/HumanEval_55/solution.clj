(ns solution)

(defn fib
  "Returns the n-th Fibonacci number.

  Examples:
    (fib 10) ;=> 55
    (fib 1)  ;=> 1
    (fib 8)  ;=> 21"
  [n]
  (loop [previous 1
         current 0
         remaining (long n)]
    (if (zero? remaining)
      current
      (recur current (+ previous current) (dec remaining)))))
