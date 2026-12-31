(ns solution)

(defn- drop-match
  "Drops the first character of `pending` when it equals `c`."
  [pending c]
  (if (= c (first pending))
    (rest pending)
    pending))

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
  ;; A nested valid subsequence exists exactly when "[[]]" is a subsequence of s.
  (empty? (reduce drop-match (seq "[[]]") s)))
