(ns solution)

(defn poly
  "Evaluates the polynomial with coefficients xs at the point x.
  Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n as a double."
  [xs x]
  (reduce + 0.0 (map-indexed (fn [i coeff] (* coeff (Math/pow x i))) xs)))

(defn find-zero
  "xs is a vector of the integer coefficients of a polynomial, constant term first.
  Finds a double x such that (poly xs x) is zero.
  Returns only one zero, even if there are many.
  Moreover, xs always has an even number of coefficients and a non-zero
  leading (last) coefficient, as this guarantees a solution.

  (format \"%.2f\" (find-zero [1 2])) ; f(x) = 1 + 2x
  ;=> \"-0.50\"
  (format \"%.2f\" (find-zero [-6 11 -6 1])) ; (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
  ;=> \"1.00\""
  [xs]
  (throw (UnsupportedOperationException. "not implemented")))
