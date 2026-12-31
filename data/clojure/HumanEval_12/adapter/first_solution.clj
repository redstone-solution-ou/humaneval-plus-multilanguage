(ns solution)

(defn- code-point-length
  "Returns the number of Unicode code points in `s`."
  [^String s]
  (.codePointCount s 0 (.length s)))

(defn longest
  "Returns the longest string in the sequence `strings`.
  If several strings share the greatest length, returns the first of them.
  Returns nil if `strings` is empty.

  The length of a string is its number of Unicode code points, not its number
  of bytes or UTF-16 units: a character above U+FFFF counts as one character.

  (longest [])                 ;=> nil
  (longest [\"a\" \"b\" \"c\"])      ;=> \"a\"
  (longest [\"a\" \"bb\" \"ccc\"])   ;=> \"ccc\""
  [strings]
  (when (seq strings)
    (reduce (fn [best s]
              (if (> (code-point-length s) (code-point-length best))
                s
                best))
            strings)))
