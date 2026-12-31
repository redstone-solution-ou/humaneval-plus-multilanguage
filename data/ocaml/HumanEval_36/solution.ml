(* Number of digits equal to 7 in the decimal representation of [k]. *)
let count_sevens (k : int) : int =
  let rec go acc k =
    if k = 0 then acc
    else go (if k mod 10 = 7 then acc + 1 else acc) (k / 10)
  in
  go 0 k

(** [fizz_buzz n] is the number of times the digit 7 appears in the
    non-negative integers less than [n] which are divisible by 11 or 13.

    {[
      fizz_buzz 50 = 0
      fizz_buzz 78 = 2
      fizz_buzz 79 = 3
    ]} *)
let fizz_buzz (n : int) : int =
  let rec loop acc i =
    if i >= n then acc
    else if i mod 11 = 0 || i mod 13 = 0 then
      loop (acc + count_sevens i) (i + 1)
    else loop acc (i + 1)
  in
  loop 0 0
