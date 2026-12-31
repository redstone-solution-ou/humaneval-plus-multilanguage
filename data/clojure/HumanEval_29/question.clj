(ns solution
  (:require [clojure.string :as str]))

(defn filter-by-prefix
  "Filters a sequence of strings, keeping only the ones that start with the
  given prefix. Returns a vector of the matching strings, in their original
  order.

  The strings may contain non-ASCII text. A character is a Unicode code point,
  not a byte or a UTF-16 unit.

  Examples:
    (filter-by-prefix [] \"a\")
    ;=> []
    (filter-by-prefix [\"abc\" \"bcd\" \"cde\" \"array\"] \"a\")
    ;=> [\"abc\" \"array\"]"
  [strings prefix]
  (throw (UnsupportedOperationException. "not implemented")))
