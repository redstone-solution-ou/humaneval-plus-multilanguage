(** A real number, given as an integer, a float, or its decimal text.
    In a [String], the decimal separator is either ['.'] or [',']. *)
type real =
  | Int of int
  | Float of float
  | String of string

(** [compare_one a b] is [Some] of the larger of the two numbers [a] and [b],
    returned unchanged, in its original representation. It is [None] if the
    two values are equal. Numbers are compared by their values as floats,
    whatever their representations.

    Note: if a real number is represented as a string, the decimal separator
    might be [.] or [,].

    Examples:
    - [compare_one (Int 1) (Float 2.5) = Some (Float 2.5)]
    - [compare_one (Int 1) (String "2,3") = Some (String "2,3")]
    - [compare_one (String "5,1") (String "6") = Some (String "6")]
    - [compare_one (String "1") (Int 1) = None] *)
let compare_one (a : real) (b : real) : real option =
  failwith "not implemented"
