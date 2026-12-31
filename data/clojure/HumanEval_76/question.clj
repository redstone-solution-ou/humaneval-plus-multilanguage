(ns solution)

(defn simple-power?
  "Returns true if the number x is a simple power of n, and false otherwise.
  x is a simple power of n if n raised to some non-negative integer
  exponent equals x.

  x and n are integers of any sign and any size (long or BigInt).

  Examples:
    (simple-power? 1 4) ;=> true
    (simple-power? 2 2) ;=> true
    (simple-power? 8 2) ;=> true
    (simple-power? 3 2) ;=> false
    (simple-power? 3 1) ;=> false
    (simple-power? 5 3) ;=> false"
  [x n]
  (throw (UnsupportedOperationException. "not implemented")))
