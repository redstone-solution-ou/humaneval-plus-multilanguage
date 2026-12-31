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
  ;; A subsequence need not be contiguous: there is a nested one if and only
  ;; if "[[]]" is a subsequence of s, that is, two "]" follow the second "[".
  (let [^String s s
        first-open (.indexOf s "[")
        second-open (if (neg? first-open) -1 (.indexOf s "[" (int (inc first-open))))]
    (and (>= second-open 0)
         (>= (count (filter #(= \] %) (subs s second-open))) 2))))
