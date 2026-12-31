(ns solution
  (:require [clojure.string :as str]))

(defn- ->double
  "Converts a number, or a string with . or , as decimal separator, to a double."
  [x]
  (if (string? x)
    (Double/parseDouble (str/replace x "," "."))
    (double x)))

(defn compare-one
  "Takes two values, each an integer, a double, or a string representing a
  real number, and returns the larger one, unchanged and in its given type.
  Returns nil if the values are equal.

  Note: if a real number is represented as a string, the decimal separator
  might be . or ,

  (compare-one 1 2.5)         ;=> 2.5
  (compare-one 1 \"2,3\")       ;=> \"2,3\"
  (compare-one \"5,1\" \"6\")     ;=> \"6\"
  (compare-one \"1\" 1)         ;=> nil"
  [a b]
  (let [x (->double a)
        y (->double b)]
    (cond
      (== x y) nil
      (> x y) a
      :else b)))
