(ns solution)

(defn derivative
  "xs is a vector of the coefficients (integers or doubles) of a polynomial:
  xs[0] + xs[1] * x + xs[2] * x^2 + ...
  Returns the derivative of this polynomial as a vector in the same form.
  Integer coefficients give integer results.

  (derivative [3 1 2 4 5]) ;=> [1 4 12 20]
  (derivative [1 2 3])     ;=> [2 6]"
  [xs]
  (throw (UnsupportedOperationException. "not implemented")))
