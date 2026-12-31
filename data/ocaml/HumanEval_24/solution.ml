(* The largest proper divisor of [n] is [n / p], where [p] is the smallest
   prime factor of [n]. *)
let smallest_factor n =
  let rec go d =
    if d > n / d then n
    else if n mod d = 0 then d
    else go (d + 1)
  in
  go 2

(** [largest_divisor n] is the largest number that divides [n] evenly and is
    smaller than [n]. Assumes [n >= 2].

    {[
      largest_divisor 15 = 5
    ]} *)
let largest_divisor (n : int) : int =
  n / smallest_factor n
