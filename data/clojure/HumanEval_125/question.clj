(ns solution)

(defn split-words
  "Given a string of words, returns a vector of the words split on whitespace.
  If the text contains no whitespace, splits on commas \\, instead. If it
  contains no commas either, returns the number of lower-case letters with an
  odd position in the alphabet, where \\a is 0, \\b is 1, ... \\z is 25.

  Examples:
    (split-words \"Hello world!\") ;=> [\"Hello\" \"world!\"]
    (split-words \"Hello,world!\") ;=> [\"Hello\" \"world!\"]
    (split-words \"abcdef\")       ;=> 3"
  [txt]
  (throw (UnsupportedOperationException. "not implemented")))
