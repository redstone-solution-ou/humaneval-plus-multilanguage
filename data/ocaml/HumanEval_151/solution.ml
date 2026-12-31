(** A number that is either an integer or a floating-point value. *)
type number = Int of int | Float of float

(** [double_the_difference numbers] is the sum of the squares of the odd
    integers in [numbers]. Negative numbers and numbers that are not integers
    are ignored. Every [Float] value counts as a non-integer, even one with no
    fractional part, such as [Float 5.0].

    If the input list is empty, the result is [0].

    Examples:
    - [double_the_difference [Int 1; Int 3; Int 2; Int 0]] is [10]
      (1 + 9 + 0 + 0)
    - [double_the_difference [Int (-1); Int (-2); Int 0]] is [0]
    - [double_the_difference [Int 9; Int (-2)]] is [81]
    - [double_the_difference [Int 0]] is [0] *)
let double_the_difference (numbers : number list) : int =
  List.fold_left
    (fun sum number ->
      match number with
      | Int n when n > 0 && n mod 2 = 1 -> sum + (n * n)
      | Int _ | Float _ -> sum)
    0 numbers
