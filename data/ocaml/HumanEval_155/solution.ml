(** [even_odd_count num] is the pair [(even, odd)] of the number of even
    decimal digits and the number of odd decimal digits of the integer [num].

    Examples:
    - [even_odd_count (-12) = (1, 1)]
    - [even_odd_count 123 = (1, 2)] *)
let even_odd_count (num : int) : int * int =
  (* The parity of the last digit is the parity of [n]. Division truncates
     toward zero, so negative numbers (even [min_int]) need no [abs]. *)
  let rec go n even odd =
    let even, odd =
      if n mod 2 = 0 then (even + 1, odd) else (even, odd + 1)
    in
    let rest = n / 10 in
    if rest = 0 then (even, odd) else go rest even odd
  in
  go num 0 0
