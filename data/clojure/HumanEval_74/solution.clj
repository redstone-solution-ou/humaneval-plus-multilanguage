(ns solution)

(defn- code-point-count
  "Returns the number of Unicode code points in the string s."
  [^String s]
  (.codePointCount s 0 (.length s)))

(defn- total-chars
  "Returns the total number of code points in a collection of strings."
  [strings]
  (transduce (map code-point-count) + 0 strings))

(defn total-match
  "Takes two vectors of strings and returns the one whose strings have the
  smaller total number of characters.

  If both vectors have the same total number of characters, returns the
  first one.

  A character is a Unicode code point, not a byte or a UTF-16 code unit:
  a character above U+FFFF counts as one character.

  Examples:
    (total-match [] [])
    ;=> []
    (total-match [\"hi\" \"admin\"] [\"hI\" \"Hi\"])
    ;=> [\"hI\" \"Hi\"]
    (total-match [\"hi\" \"admin\"] [\"hi\" \"hi\" \"admin\" \"project\"])
    ;=> [\"hi\" \"admin\"]
    (total-match [\"hi\" \"admin\"] [\"hI\" \"hi\" \"hi\"])
    ;=> [\"hI\" \"hi\" \"hi\"]
    (total-match [\"4\"] [\"1\" \"2\" \"3\" \"4\" \"5\"])
    ;=> [\"4\"]"
  [lst1 lst2]
  (if (<= (total-chars lst1) (total-chars lst2))
    lst1
    lst2))
