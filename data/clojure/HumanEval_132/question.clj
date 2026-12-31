(ns solution)

(defn nested?
  "Takes a string `s` that contains only square brackets.
  Returns true if and only if there is a valid subsequence of brackets
  where at least one bracket in the subsequence is nested, and false
  otherwise.

  (nested? \"[[]]\")         ;=> true
  (nested? \"[]]]]]]][[[[[]\") ;=> false
  (nested? \"[][]\")         ;=> false
  (nested? \"[]\")           ;=> false
  (nested? \"[[][]]\")       ;=> true
  (nested? \"[[]][[\")       ;=> true"
  [s]
  (throw (UnsupportedOperationException. "not implemented")))
