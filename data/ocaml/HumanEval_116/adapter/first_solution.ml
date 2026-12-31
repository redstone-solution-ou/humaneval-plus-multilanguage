(* Number of ones in the binary representation of the absolute value of [n]. *)
let count_ones n =
  let rec go acc n = if n = 0 then acc else go (acc + 1) (n land (n - 1)) in
  go 0 (abs n)

(** [sort_array arr] is the list of the integers of [arr], sorted in ascending
    order of the number of ones in their binary representation. Integers with
    the same number of ones are sorted in ascending order of their value.

    For a negative integer, count the ones in the binary representation of its
    absolute value.

    Examples:
    - [sort_array [1; 5; 2; 3; 4] = [1; 2; 4; 3; 5]]
    - [sort_array [-2; -3; -4; -5; -6] = [-4; -2; -6; -5; -3]]
    - [sort_array [1; 0; 2; 3; 4] = [0; 1; 2; 4; 3]] *)
let sort_array (arr : int list) : int list =
  let compare_by_ones a b =
    match Int.compare (count_ones a) (count_ones b) with
    | 0 -> Int.compare a b
    | c -> c
  in
  List.sort compare_by_ones arr
