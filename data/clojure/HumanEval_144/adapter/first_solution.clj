(ns solution
  (:require [clojure.string :as str]))

(defn- parse-fraction
  "Parses \"<numerator>/<denominator>\" into a pair of big integers."
  [s]
  (mapv bigint (str/split s #"/")))

(defn simplify
  "Simplifies the expression x * n. Returns true if x * n evaluates to a
  whole number and false otherwise. Both x and n are string representations
  of a fraction, in the format <numerator>/<denominator>, where both the
  numerator and the denominator are positive whole numbers.

  You can assume that x and n are valid fractions, and do not have zero as
  denominator.

  (simplify \"1/5\" \"5/1\")  ;=> true
  (simplify \"1/6\" \"2/1\")  ;=> false
  (simplify \"7/10\" \"10/2\") ;=> false"
  [x n]
  (let [[x-num x-den] (parse-fraction x)
        [n-num n-den] (parse-fraction n)]
    (zero? (rem (* x-num n-num) (* x-den n-den)))))
