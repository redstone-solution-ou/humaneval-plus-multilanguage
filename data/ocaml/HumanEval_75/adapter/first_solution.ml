(* Number of prime factors of [n], counted with multiplicity, for [n >= 1];
   [p] is the smallest candidate divisor and [acc] the count so far. *)
let rec count_prime_factors n p acc =
  if n = 1 then acc
  else if p * p > n then acc + 1
  else if n mod p = 0 then count_prime_factors (n / p) p (acc + 1)
  else count_prime_factors n (p + 1) acc

(** [is_multiply_prime a] is [true] if [a] is the product of exactly three
    prime numbers (not necessarily distinct), and [false] otherwise.

    You may assume that [a] is less than 100.

    Example:
    - [is_multiply_prime 30 = true], since [30 = 2 * 3 * 5]. *)
let is_multiply_prime (a : int) : bool =
  a > 1 && count_prime_factors a 2 0 = 3
