(ns solution)

(def ^:private word->value
  (zipmap ["zero" "one" "two" "three" "four" "five" "six" "seven" "eight" "nine"]
          (range)))

(defn sort-numbers
  "Takes a space-delimited string of number words from \"zero\" to \"nine\".
  Valid words are \"zero\", \"one\", \"two\", \"three\", \"four\", \"five\", \"six\",
  \"seven\", \"eight\" and \"nine\".
  Returns the string with the number words sorted from smallest to largest.

  (sort-numbers \"three one five\")
  ;=> \"one three five\""
  [numbers]
  (->> (re-seq #"\S+" numbers)
       (sort-by word->value)
       (interpose " ")
       (apply str)))
