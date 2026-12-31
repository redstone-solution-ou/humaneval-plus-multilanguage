(ns solution)

(defn sorted-list-sum
  "Takes a sequence of strings, removes the strings that have an odd length,
  and returns the remaining strings in sorted order.

  The input always contains only strings, and it may contain duplicates,
  which are kept. The result is in ascending order of string length, and
  strings of the same length are sorted alphabetically.

  Examples:
    (sorted-list-sum [\"aa\" \"a\" \"aaa\"])
    ;; => [\"aa\"]
    (sorted-list-sum [\"ab\" \"a\" \"aaa\" \"cd\"])
    ;; => [\"ab\" \"cd\"]"
  [words]
  (->> words
       (filter #(even? (count %)))
       (sort-by (juxt count identity))
       vec))
