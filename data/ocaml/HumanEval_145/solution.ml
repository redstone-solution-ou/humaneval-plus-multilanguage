(* Sum of the decimal digits of [n]; the leading digit carries the sign. *)
let digit_sum n =
  let rec go acc n =
    if n / 10 = 0 then acc + n
    else go (acc + abs (n mod 10)) (n / 10)
  in
  go 0 n

(** [order_by_points nums] sorts the integers of [nums] in ascending order
    according to the sum of their digits. The leading digit of a negative
    number counts as negative: the sum of the digits of [-12] is
    [-1 + 2 = 1].

    Note: if several items have the same sum of digits, they are ordered by
    their index in the original list.

    For example:
    - [order_by_points [1; 11; -1; -11; -12] = [-1; -11; 1; -12; 11]]
    - [order_by_points [] = []] *)
let order_by_points (nums : int list) : int list =
  List.stable_sort (fun a b -> Int.compare (digit_sum a) (digit_sum b)) nums
