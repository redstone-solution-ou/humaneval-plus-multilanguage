(ns solution)

(defn reverse-delete
  "Given two strings s and c, delete all the characters in s that are equal
  to any character in c, then check whether the resulting string is a
  palindrome.

  A string is called a palindrome if it reads the same backward as forward.

  Returns a vector [result palindrome?] containing the resulting string and
  true or false for the check.

  Examples:
    (reverse-delete \"abcde\" \"ae\")     ;=> [\"bcd\" false]
    (reverse-delete \"abcdef\" \"b\")     ;=> [\"acdef\" false]
    (reverse-delete \"abcdedcba\" \"ab\") ;=> [\"cdedc\" true]"
  [s c]
  (let [result (apply str (remove (set c) s))]
    [result (= result (apply str (reverse result)))]))
