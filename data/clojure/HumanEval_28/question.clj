(ns solution)

(defn concatenate
  "Concatenates a sequence of strings into a single string.

  The strings may contain non-ASCII text. A character is a Unicode code
  point, not a byte or a UTF-16 unit; every character is kept unchanged
  and in order.

  Examples:
    (concatenate [])            ;=> \"\"
    (concatenate [\"a\" \"b\" \"c\"]) ;=> \"abc\""
  [strings]
  (throw (UnsupportedOperationException. "not implemented")))
