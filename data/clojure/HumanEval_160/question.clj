(ns solution)

(defn do-algebra
  "Given two vectors, operators and operands, builds the algebraic expression
  that they describe and returns the value of this expression.

  operators holds basic algebra operations, as strings, and operands holds
  integers. The operator at index i stands between the operands at indexes
  i and i + 1.

  The basic algebra operations:
    Addition       (\"+\")
    Subtraction    (\"-\")
    Multiplication (\"*\")
    Floor division (\"//\")
    Exponentiation (\"**\")

  The usual precedence rules apply: \"**\" binds tightest and is
  right-associative, then come \"*\" and \"//\", then \"+\" and \"-\", which are
  all left-associative.

  Example:
    (do-algebra [\"+\" \"*\" \"-\"] [2 3 4 5])
    ;; 2 + 3 * 4 - 5
    ;; => 9N

  Notes:
    The number of operators is equal to the number of operands minus one.
    The operands are non-negative integers (longs).
    There is at least one operator, and there are at least two operands.
    The result can be far out of the range of a long, so it is a BigInt."
  [operators operands]
  (throw (UnsupportedOperationException. "not implemented")))
