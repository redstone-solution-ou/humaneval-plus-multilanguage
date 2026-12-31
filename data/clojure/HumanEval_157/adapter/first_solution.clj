(ns solution)

(defn right-angle-triangle?
  "Given the lengths a, b and c of the three sides of a triangle, returns true
  if the three sides form a right-angled triangle, false otherwise.
  The lengths are numbers (longs or doubles), given in any order.

  A right-angled triangle is a triangle in which one angle is a right angle,
  that is, 90 degrees.

  Examples:
    (right-angle-triangle? 3 4 5) ;=> true
    (right-angle-triangle? 1 2 3) ;=> false"
  [a b c]
  (let [a2 (*' a a)
        b2 (*' b b)
        c2 (*' c c)]
    (or (== a2 (+' b2 c2))
        (== b2 (+' a2 c2))
        (== c2 (+' a2 b2)))))
