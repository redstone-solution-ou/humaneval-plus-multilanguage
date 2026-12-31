(* The most significant decimal digit of a non-negative integer. *)
let rec first_digit n = if n < 10 then n else first_digit (n / 10)

let is_odd n = n land 1 = 1

(** [special_filter nums] is the number of elements of [nums] that are greater
    than 10 and whose first and last decimal digits are both odd
    (1, 3, 5, 7, 9).

    For example:
    - [special_filter [15; -73; 14; -15] = 1]
    - [special_filter [33; -2; -3; 45; 21; 109] = 2] *)
let special_filter (nums : int list) : int =
  List.fold_left
    (fun count n ->
      if n > 10 && is_odd n && is_odd (first_digit n) then count + 1
      else count)
    0 nums
