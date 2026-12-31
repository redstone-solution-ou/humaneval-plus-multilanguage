(ns solution)

(defn- balanced?
  "Returns true if all the parentheses in `s` are balanced."
  [s]
  (zero? (reduce (fn [depth ch]
                   (let [d (if (= ch \() (inc depth) (dec depth))]
                     (if (neg? d) (reduced -1) d)))
                 0
                 s)))

(defn match-parens
  "Given a vector `strs` of two strings, both consisting only of open
  parentheses `(` and close parentheses `)`, checks whether the two strings
  can be concatenated in some order so that the resulting string is good.

  A string is good if and only if all of its parentheses are balanced.
  For example, the string \"(())()\" is good, while the string \"())\" is not.

  Returns \"Yes\" if there is a way to make a good string, and \"No\" otherwise.

  Examples:
    (match-parens [\"()(\" \")\"]) ;=> \"Yes\"
    (match-parens [\")\" \")\"])   ;=> \"No\""
  [strs]
  (let [[a b] strs]
    (if (or (balanced? (str a b))
            (balanced? (str b a)))
      "Yes"
      "No")))
