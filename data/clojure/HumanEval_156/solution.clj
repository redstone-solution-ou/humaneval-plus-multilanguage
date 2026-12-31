(ns solution)

(def ^:private numerals
  [[1000 "m"] [900 "cm"] [500 "d"] [400 "cd"]
   [100 "c"] [90 "xc"] [50 "l"] [40 "xl"]
   [10 "x"] [9 "ix"] [5 "v"] [4 "iv"] [1 "i"]])

(defn int-to-mini-roman
  "Given a positive integer, returns its roman numeral equivalent as a
  lowercase string.

  Restrictions: 1 <= number <= 1000

  Examples:
    (int-to-mini-roman 19)  ;=> \"xix\"
    (int-to-mini-roman 152) ;=> \"clii\"
    (int-to-mini-roman 426) ;=> \"cdxxvi\""
  [number]
  (loop [n number
         remaining numerals
         acc []]
    (if-let [[value numeral] (first remaining)]
      (if (>= n value)
        (recur (- n value) remaining (conj acc numeral))
        (recur n (rest remaining) acc))
      (apply str acc))))
