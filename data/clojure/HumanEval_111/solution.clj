(ns solution)

(defn histogram
  "Given a string s of space-separated lowercase letters, returns a map from
  each letter with the most repetitions to its count.
  If several letters have the same highest count, returns all of them.

  The string can contain non-ASCII text. A letter is one Unicode code point
  (not a byte or a UTF-16 unit), and each key of the map is a string that
  holds that letter, not a char.

  Examples:
    (histogram \"a b c\")     ;=> {\"a\" 1, \"b\" 1, \"c\" 1}
    (histogram \"a b b a\")   ;=> {\"a\" 2, \"b\" 2}
    (histogram \"a b c a b\") ;=> {\"a\" 2, \"b\" 2}
    (histogram \"b b b b a\") ;=> {\"b\" 4}
    (histogram \"\")          ;=> {}"
  [s]
  (let [counts (frequencies (re-seq #"[^ ]+" s))
        most   (apply max 0 (vals counts))]
    (into {} (filter (fn [[_ n]] (= n most))) counts)))
