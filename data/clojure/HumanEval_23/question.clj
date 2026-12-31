(ns solution)

(defn strlen
  "Returns the length of the given string, as a number of characters.

  A character is a Unicode code point, not a byte or a UTF-16 unit: a
  character outside the Basic Multilingual Plane, which the JVM stores as a
  surrogate pair, counts as 1.

  (strlen \"\")    ;=> 0
  (strlen \"abc\") ;=> 3"
  ^long [^String string]
  (throw (UnsupportedOperationException. "not implemented")))
