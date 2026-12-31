(ns solution)

(defn digit-sum
  "Takes a string `s` and returns the sum of the ASCII codes of its
  uppercase characters only.

  Examples:
    (digit-sum \"\")        ;=> 0
    (digit-sum \"abAB\")    ;=> 131
    (digit-sum \"abcCd\")   ;=> 67
    (digit-sum \"helloE\")  ;=> 69
    (digit-sum \"woArBld\") ;=> 131
    (digit-sum \"aAaaaXa\") ;=> 153"
  [s]
  (->> s
       (filter #(Character/isUpperCase (char %)))
       (map long)
       (reduce + 0)))
