(ns solution)

(defn poly
  "Evaluates the polynomial with coefficients xs at the point x.
  Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n as a double."
  [xs x]
  (reduce + 0.0 (map-indexed (fn [i coeff] (* coeff (Math/pow x i))) xs)))

(defn- bracket
  "Returns [lo hi] such that the polynomial does not have the same strict sign
  at lo and hi."
  [xs]
  (loop [lo -1.0
         hi 1.0]
    (if (pos? (* (poly xs lo) (poly xs hi)))
      (recur (* 2.0 lo) (* 2.0 hi))
      [lo hi])))

(defn- closer
  "Returns whichever of a and b gives the polynomial value closest to zero."
  [xs a b]
  (if (< (abs (poly xs b)) (abs (poly xs a))) b a))

(defn find-zero
  "xs is a vector of the integer coefficients of a polynomial, constant term first.
  Finds a double x such that (poly xs x) is zero, within a tolerance of 1e-4.
  Returns only one zero, even if there are many.
  Moreover, xs always has an even number of coefficients and a non-zero
  leading (last) coefficient, as this guarantees a solution.

  (format \"%.2f\" (find-zero [1 2])) ; f(x) = 1 + 2x
  ;=> \"-0.50\"
  (format \"%.2f\" (find-zero [-6 11 -6 1])) ; (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
  ;=> \"1.00\""
  [xs]
  (let [[start end] (bracket xs)]
    ;; Bisect down to adjacent doubles, keeping the best point seen.
    (loop [lo start
           hi end
           best (closer xs start end)]
      (let [mid (/ (+ lo hi) 2.0)]
        (if (or (== mid lo) (== mid hi) (zero? (poly xs best)))
          best
          (let [new-best (closer xs best mid)]
            (if (pos? (* (poly xs mid) (poly xs lo)))
              (recur mid hi new-best)
              (recur lo mid new-best))))))))
