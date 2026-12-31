(ns solution)

(defn separate-paren-groups
  "Takes a string containing multiple groups of nested parentheses. Separates
  those groups into individual strings and returns a vector of them, in order.
  Separate groups are balanced (each open paren is properly closed) and not
  nested within each other. Ignores any spaces in the input string.

  (separate-paren-groups \"( ) (( )) (( )( ))\")
  ;; => [\"()\" \"(())\" \"(()())\"]"
  [paren-string]
  (throw (UnsupportedOperationException. "not implemented")))
