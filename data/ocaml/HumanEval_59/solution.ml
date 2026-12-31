(** [largest_prime_factor n] is the largest prime factor of [n].
    Assume that [n > 1] and that [n] is not a prime.

    {[
      largest_prime_factor 13195 = 29
      largest_prime_factor 2048 = 2
    ]} *)
let largest_prime_factor (n : int) : int =
  (* Invariant: [n] has no prime factor smaller than [d]. *)
  let rec go n d =
    if d > n / d then n
    else if n mod d = 0 then go (n / d) d
    else go n (d + 1)
  in
  go n 2
