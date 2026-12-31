(ns solution)

(defn- round-2
  "Rounds the double x to 2 decimal places."
  [x]
  (double (.setScale (BigDecimal. (double x)) 2 java.math.RoundingMode/HALF_EVEN)))

(defn triangle-area
  "Given the lengths of the three sides of a triangle (integers or doubles),
  returns the area of the triangle as a double rounded to 2 decimal places
  if the three sides form a valid triangle. Otherwise returns -1.0.

  Three sides make a valid triangle when the sum of any two sides is greater
  than the third side.

  Examples:
    (triangle-area 3 4 5)  ;=> 6.0
    (triangle-area 1 2 10) ;=> -1.0"
  [a b c]
  (if (and (> (+ a b) c)
           (> (+ a c) b)
           (> (+ b c) a))
    (let [s (/ (+ a b c) 2.0)
          squared (* s (- s a) (- s b) (- s c))]
      (round-2 (Math/sqrt (double (max 0.0 squared)))))
    -1.0))
