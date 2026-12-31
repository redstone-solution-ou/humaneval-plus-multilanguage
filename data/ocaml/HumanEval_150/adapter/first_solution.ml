let is_prime n =
  let rec no_divisor_from d =
    d > n / d || (n mod d <> 0 && no_divisor_from (d + 1))
  in
  n >= 2 && no_divisor_from 2

(** [x_or_y n x y] is [x] if [n] is a prime number, and [y] otherwise.

    Numbers less than 2 (including negative numbers) are not prime.

    Examples:
    - [x_or_y 7 34 12 = 34]
    - [x_or_y 15 8 5 = 5] *)
let x_or_y (n : int) (x : int) (y : int) : int =
  if is_prime n then x else y
