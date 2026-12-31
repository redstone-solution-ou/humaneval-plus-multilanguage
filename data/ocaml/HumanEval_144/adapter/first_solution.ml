let rec gcd a b = if b = 0 then abs a else gcd b (a mod b)

(* Divides both numbers by their greatest common divisor. *)
let reduce a b =
  let g = gcd a b in
  (a / g, b / g)

let parse_fraction s =
  match String.split_on_char '/' s with
  | [ num; den ] -> (int_of_string num, int_of_string den)
  | _ -> invalid_arg "parse_fraction"

(** [simplify x n] simplifies the expression [x * n]. It returns [true] if
    [x * n] evaluates to a whole number and [false] otherwise.

    Both [x] and [n] are string representations of a fraction, in the format
    [<numerator>/<denominator>], where both the numerator and the denominator
    are positive whole numbers.

    You can assume that [x] and [n] are valid fractions, and that they do not
    have zero as denominator.

    Examples:
    - [simplify "1/5" "5/1" = true]
    - [simplify "1/6" "2/1" = false]
    - [simplify "7/10" "10/2" = false] *)
let simplify (x : string) (n : string) : bool =
  let a, b = parse_fraction x in
  let c, d = parse_fraction n in
  (* Cancel the common factors instead of multiplying, to avoid overflow. *)
  let a, b = reduce a b in
  let c, d = reduce c d in
  let _, d = reduce a d in
  let _, b = reduce c b in
  abs b = 1 && abs d = 1
