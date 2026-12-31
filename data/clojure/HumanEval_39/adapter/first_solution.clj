(ns solution)

(defn- prime?
  "True if x is prime, with a negligible probability of error."
  [x]
  (and (> x 1)
       (.isProbablePrime (biginteger x) 60)))

(defn- fibs
  "Lazy sequence of the Fibonacci numbers 1, 2, 3, 5, 8, ..."
  []
  (map first (iterate (fn [[a b]] [b (+' a b)]) [1 2])))

(defn prime-fib
  "Returns the n-th number (counting from 1) that is both a Fibonacci number
  and prime.

  (prime-fib 1) ;=> 2
  (prime-fib 2) ;=> 3
  (prime-fib 3) ;=> 5
  (prime-fib 4) ;=> 13
  (prime-fib 5) ;=> 89"
  [n]
  (nth (filter prime? (fibs)) (dec n)))
