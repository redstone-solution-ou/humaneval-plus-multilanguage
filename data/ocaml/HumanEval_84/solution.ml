let rec digit_sum n =
  if n < 10 then n else (n mod 10) + digit_sum (n / 10)

let rec to_binary n =
  if n < 2 then string_of_int n
  else to_binary (n / 2) ^ string_of_int (n mod 2)

(** [solve n] is the sum of the decimal digits of the non-negative integer
    [n], written in binary.

    Constraints: [0 <= n <= 10000].

    The result has no leading zeros and no prefix; it is ["0"] when the sum
    is [0].

    Examples:
    - [solve 1000 = "1"] (the sum of the digits is 1)
    - [solve 150 = "110"] (the sum of the digits is 6)
    - [solve 147 = "1100"] (the sum of the digits is 12) *)
let solve (n : int) : string =
  to_binary (digit_sum n)
