(ns solution)

(defn find-max
  "Accepts a vector of strings, `words`, containing different words.
  Returns the word with the maximum number of unique characters. If multiple
  words have the maximum number of unique characters, returns the one that
  comes first in lexicographical order.

  (find-max [\"name\" \"of\" \"string\"])  ;=> \"string\"
  (find-max [\"name\" \"enam\" \"game\"])  ;=> \"enam\"
  (find-max [\"aaaaaaa\" \"bb\" \"cc\"])   ;=> \"aaaaaaa\""
  [words]
  (first (sort-by (fn [word] [(- (count (set word))) word]) words)))
