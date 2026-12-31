(ns solution)

(defn separate-paren-groups
  "Takes a string containing multiple groups of nested parentheses. Separates
  those groups into individual strings and returns a vector of them, in order.
  Separate groups are balanced (each open paren is properly closed) and not
  nested within each other. Ignores any spaces in the input string.

  (separate-paren-groups \"( ) (( )) (( )( ))\")
  ;; => [\"()\" \"(())\" \"(()())\"]"
  [paren-string]
  (loop [chars (seq paren-string)
         depth 0
         current []
         groups []]
    (if-let [[c & more] chars]
      (case c
        \( (recur more (inc depth) (conj current c) groups)
        \) (let [depth (dec depth)
                 current (conj current c)]
             (if (zero? depth)
               (recur more depth [] (conj groups (apply str current)))
               (recur more depth current groups)))
        (recur more depth current groups))
      groups)))
