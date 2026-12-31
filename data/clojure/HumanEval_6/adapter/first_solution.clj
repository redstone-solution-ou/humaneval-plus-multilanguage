(ns solution)

(defn- max-depth
  "Returns the deepest level of nesting of parentheses in group."
  [group]
  (->> group
       (map {\( 1 \) -1})
       (remove nil?)
       (reductions + 0)
       (reduce max)))

(defn parse-nested-parens
  "Takes a string that holds multiple groups of nested parentheses separated by
  spaces. Returns a vector with the deepest level of nesting of parentheses of
  each group, in order.

  For example, (()()) has a maximum of two levels of nesting, while ((())) has
  three.

  (parse-nested-parens \"(()()) ((())) () ((())()())\")
  ;=> [2 3 1 3]"
  [paren-string]
  (->> (re-seq #"[^ ]+" paren-string)
       (mapv max-depth)))
