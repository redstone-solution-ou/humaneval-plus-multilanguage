(ns solution)

(defn match-parens
  "Given a vector `strs` of two strings, both consisting only of open
  parentheses `(` and close parentheses `)`, checks whether the two strings
  can be concatenated in some order so that the resulting string is good.

  A string is good if and only if all of its parentheses are balanced.
  For example, the string \"(())()\" is good, while the string \"())\" is not.

  Returns \"Yes\" if there is a way to make a good string, and \"No\" otherwise.

  Examples:
    (match-parens [\"()(\" \")\"]) ;=> \"Yes\"
    (match-parens [\")\" \")\"])   ;=> \"No\""
  [strs]
  (throw (UnsupportedOperationException. "not implemented")))
