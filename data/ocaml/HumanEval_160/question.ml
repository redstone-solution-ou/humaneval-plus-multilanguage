(** [do_algebra operators operands] builds the algebraic expression obtained by
    placing each operator of [operators] between the consecutive integers of
    [operands], and returns the value of this expression.

    The basic algebra operations are:
    - ["+"]: addition
    - ["-"]: subtraction
    - ["*"]: multiplication
    - ["//"]: floor division
    - ["**"]: exponentiation

    The usual precedence rules apply: ["**"] binds tightest and is right
    associative, then come ["*"] and ["//"], then ["+"] and ["-"], which are
    all left associative. Any number to the power 0 is 1, including 0.

    Example:
    {[
      do_algebra ["+"; "*"; "-"] [2; 3; 4; 5] = 9
      (* 2 + 3 * 4 - 5 = 9 *)
    ]}

    Notes:
    - The length of [operators] is equal to the length of [operands] minus one.
    - [operands] is a list of non-negative integers, each less than 2^30.
    - [operators] has at least one operator, and [operands] has at least two
      operands.
    - The final result fits in an [int], but intermediate values (for example a
      large power that is then divided) may not. *)
let do_algebra (operators : string list) (operands : int list) : int =
  failwith "not implemented"
