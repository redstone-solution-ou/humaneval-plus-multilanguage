(ns solution)

(defn- unit-digit
  "Returns the unit digit of n, ignoring its sign."
  [n]
  (abs (rem n 10)))

(defn multiply
  "Returns the product of the unit digits of the integers a and b.
  The sign of a number does not affect its unit digit.
  Assume the input is always valid.

  Examples:
    (multiply 148 412)   ;=> 16
    (multiply 19 28)     ;=> 72
    (multiply 2020 1851) ;=> 0
    (multiply 14 -15)    ;=> 20"
  [a b]
  (* (unit-digit a) (unit-digit b)))
