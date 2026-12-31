(ns solution)

(defn flip-case
  "Returns the string s with its lowercase characters flipped to uppercase and
  its uppercase characters flipped to lowercase. All other characters
  (including titlecase ones) are kept unchanged.

  A character is a Unicode code point, not a byte or a UTF-16 unit. The full,
  locale-independent Unicode case mappings apply, so one character can become
  several (\"ß\" becomes \"SS\"), and a capital sigma at the end of a word
  becomes the final sigma \"ς\".

  (flip-case \"Hello\") ;=> \"hELLO\""
  ^String [^String s]
  (throw (UnsupportedOperationException. "not implemented")))
