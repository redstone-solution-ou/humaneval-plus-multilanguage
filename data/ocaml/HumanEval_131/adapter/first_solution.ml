(** [digits n] is the product of the odd digits of the positive integer [n],
    or [0] if all the digits of [n] are even.

    For example:
    - [digits 1 = 1]
    - [digits 4 = 0]
    - [digits 235 = 15] *)
let digits (n : int) : int =
  let rec go n product found =
    if n = 0 then if found then product else 0
    else
      let d = n mod 10 in
      if d mod 2 = 1 then go (n / 10) (product * d) true
      else go (n / 10) product found
  in
  go n 1 false
