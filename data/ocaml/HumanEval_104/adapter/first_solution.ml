(* [all_digits_odd n] is true when the positive integer [n] has no even
   digit. *)
let rec all_digits_odd n =
  n = 0 || (n mod 2 <> 0 && all_digits_odd (n / 10))

(** [unique_digits x] takes a list [x] of positive integers and returns the
    sorted list of all the elements that do not have any even digit.

    Note: the returned list should be sorted in increasing order.

    For example:
    {[
      unique_digits [15; 33; 1422; 1] = [1; 15; 33]
      unique_digits [152; 323; 1422; 10] = []
    ]} *)
let unique_digits (x : int list) : int list =
  x |> List.filter all_digits_odd |> List.sort Int.compare
