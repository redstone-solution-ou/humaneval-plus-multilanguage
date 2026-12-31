(* [has_odd_divisor n d] is [true] if the odd number [n] has an odd divisor
   [k] with [d <= k] and [k * k <= n]. *)
let rec has_odd_divisor n d =
  d <= n / d && (n mod d = 0 || has_odd_divisor n (d + 2))

(** [is_prime n] is [true] if [n] is a prime number, and [false] otherwise.
    Numbers less than 2, including negative numbers, are not prime.

    Examples:
    - [is_prime 6 = false]
    - [is_prime 101 = true]
    - [is_prime 11 = true]
    - [is_prime 13441 = true]
    - [is_prime 61 = true]
    - [is_prime 4 = false]
    - [is_prime 1 = false] *)
let is_prime (n : int) : bool =
  if n < 2 then false
  else if n mod 2 = 0 then n = 2
  else not (has_odd_divisor n 3)
