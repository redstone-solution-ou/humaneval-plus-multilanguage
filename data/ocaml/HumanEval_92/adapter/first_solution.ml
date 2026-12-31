(** A number that is either an integer or a floating-point value. *)
type number =
  | Int of int64
  | Float of float

(* [is_sum a b c] is true if [a + b = c], without wrap-around on overflow. *)
let is_sum (a : int64) (b : int64) (c : int64) : bool =
  let s = Int64.add a b in
  (* The addition overflows when the sign of [s] differs from both signs. *)
  let overflow =
    Int64.compare (Int64.logand (Int64.logxor a s) (Int64.logxor b s)) 0L < 0
  in
  (not overflow) && Int64.equal s c

(** [any_int x y z] takes 3 numbers. It returns [true] if one of the numbers is
    equal to the sum of the other two, and all the numbers are integers. It
    returns [false] in any other case.

    Only [Int] values count as integers: a [Float] never does, even when it has
    no fractional part, as in [Float 3.0]. The sums are the mathematical ones:
    a sum that does not fit in an [int64] is not equal to any of the numbers.

    Examples:
    - [any_int (Int 5L) (Int 2L) (Int 7L)] returns [true]
    - [any_int (Int 3L) (Int 2L) (Int 2L)] returns [false]
    - [any_int (Int 3L) (Int (-2L)) (Int 1L)] returns [true]
    - [any_int (Float 3.6) (Float (-2.2)) (Int 2L)] returns [false] *)
let any_int (x : number) (y : number) (z : number) : bool =
  match x, y, z with
  | Int a, Int b, Int c -> is_sum a b c || is_sum a c b || is_sum b c a
  | _ -> false
