(ns solution)

(defn- count-odd-digits
  "Returns the number of odd digits in the string s."
  [s]
  (count (filter #{\1 \3 \5 \7 \9} s)))

(defn odd-count
  "Given a sequence of strings, where each string consists of only digits,
  returns a vector of strings. Each element i of the output should be
  \"the number of odd elements in the string i of the input.\" where all
  the i's should be replaced by the number of odd digits in the i'th string
  of the input.

  (odd-count [\"1234567\"])
  ;; => [\"the number of odd elements 4n the str4ng 4 of the 4nput.\"]

  (odd-count [\"3\" \"11111111\"])
  ;; => [\"the number of odd elements 1n the str1ng 1 of the 1nput.\"
  ;;     \"the number of odd elements 8n the str8ng 8 of the 8nput.\"]"
  [strings]
  (mapv (fn [s]
          (let [n (count-odd-digits s)]
            (str "the number of odd elements " n "n the str" n "ng " n
                 " of the " n "nput.")))
        strings))
