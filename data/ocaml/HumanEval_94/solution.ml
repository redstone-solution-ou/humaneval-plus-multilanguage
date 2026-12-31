let is_prime n =
  let rec no_divisor_from d =
    d > n / d || (n mod d <> 0 && no_divisor_from (d + 2))
  in
  n = 2 || (n > 2 && n mod 2 <> 0 && no_divisor_from 3)

let rec digit_sum n = if n = 0 then 0 else (n mod 10) + digit_sum (n / 10)

(** You are given a list of integers.
    You need to find the largest prime value and return the sum of its digits.
    You may assume that the list contains at least one prime.

    Examples:
    - [skjkasdkd [0; 3; 2; 1; 3; 5; 7; 4; 5; 5; 5; 2; 181; 32; 4; 32; 3; 2; 32; 324; 4; 3]]
      returns [10]
    - [skjkasdkd [1; 0; 1; 8; 2; 4597; 2; 1; 3; 40; 1; 2; 1; 2; 4; 2; 5; 1]]
      returns [25]
    - [skjkasdkd [1; 3; 1; 32; 5107; 34; 83278; 109; 163; 23; 2323; 32; 30; 1; 9; 3]]
      returns [13]
    - [skjkasdkd [0; 724; 32; 71; 99; 32; 6; 0; 5; 91; 83; 0; 5; 6]] returns [11]
    - [skjkasdkd [0; 81; 12; 3; 1; 21]] returns [3]
    - [skjkasdkd [0; 8; 1; 2; 1; 7]] returns [7] *)
let skjkasdkd (lst : int list) : int =
  let largest =
    List.fold_left
      (fun best n -> if n > best && is_prime n then n else best)
      0 lst
  in
  digit_sum largest
