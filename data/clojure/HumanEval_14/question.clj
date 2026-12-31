(ns solution)

(defn all-prefixes
  "Returns a vector of all the non-empty prefixes of the string `s`, from
  shortest to longest.

  A character is a Unicode code point, not a byte or a UTF-16 unit: a prefix
  never splits a surrogate pair.

  (all-prefixes \"abc\")
  ;; => [\"a\" \"ab\" \"abc\"]"
  [^String s]
  (throw (UnsupportedOperationException. "not implemented")))
