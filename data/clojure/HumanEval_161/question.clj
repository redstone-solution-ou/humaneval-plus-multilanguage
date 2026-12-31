(ns solution)

(defn solve
  "Given a string s, swaps the case of every letter (lower to upper and
  upper to lower) and keeps every other character as it is.
  If s contains no letters, returns s reversed instead.

  A character is a Unicode code point, not a byte or a UTF-16 unit: a
  character above U+FFFF is one character, and reversing keeps it intact.
  A letter is any character of a Unicode letter category (as in
  Character/isLetter). A letter that is neither uppercase nor lowercase, such
  as \"中\", still counts as a letter and is kept as it is. Each letter is
  converted on its own, independently of its neighbours and of the default
  locale, with the full Unicode case mapping, so one letter can become
  several characters (\"ß\" becomes \"SS\").

  Examples:
  (solve \"1234\") ;=> \"4321\"
  (solve \"ab\")   ;=> \"AB\"
  (solve \"#a@C\") ;=> \"#A@c\""
  [s]
  (throw (UnsupportedOperationException. "not implemented")))
