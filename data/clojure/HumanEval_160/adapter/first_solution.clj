(ns solution)

(defn- power
  "Raises base to a non-negative exponent, with arbitrary precision."
  [base exponent]
  (cond
    (zero? exponent) 1N
    (or (zero? base) (= 1 base)) (bigint base)
    :else (bigint (.pow (biginteger base) (int exponent)))))

(defn- collapse
  "Applies, from left to right, the operators that are keys of fns.
  Returns the remaining [operators operands], both as vectors."
  [fns [operators operands]]
  (reduce (fn [[ops vals] [op x]]
            (if-let [f (get fns op)]
              [ops (conj (pop vals) (f (peek vals) x))]
              [(conj ops op) (conj vals x)]))
          [[] [(first operands)]]
          (map vector operators (rest operands))))

(defn- flip-expression
  "Reverses both the operators and the operands."
  [[operators operands]]
  [(reverse operators) (reverse operands)])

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
  (->> [operators (map bigint operands)]
       ;; "**" is right-associative: collapse it on the reversed expression.
       flip-expression
       (collapse {"**" (fn [exponent base] (power base exponent))})
       flip-expression
       ;; The operands are never negative here, so quot is floor division.
       (collapse {"*" * "//" quot})
       (collapse {"+" + "-" -})
       second
       first))
