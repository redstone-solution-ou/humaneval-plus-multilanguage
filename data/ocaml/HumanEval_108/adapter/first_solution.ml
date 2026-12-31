(* Sum of the digits of [n], where the leading digit carries the sign of [n].
   The remainder is taken before [abs], so that [min_int] is handled too. *)
let rec signed_digit_sum n =
  if n > -10 && n < 10 then n
  else abs (n mod 10) + signed_digit_sum (n / 10)

(** [count_nums nums] is the number of elements of [nums] whose sum of digits
    is greater than 0.

    If a number is negative, then its first signed digit is negative:
    for example, [-123] has the signed digits [-1], [2] and [3].

    Examples:
    - [count_nums [] = 0]
    - [count_nums [-1; 11; -11] = 1]
    - [count_nums [1; 1; 2] = 3] *)
let count_nums (nums : int list) : int =
  List.fold_left
    (fun count n -> if signed_digit_sum n > 0 then count + 1 else count)
    0 nums
