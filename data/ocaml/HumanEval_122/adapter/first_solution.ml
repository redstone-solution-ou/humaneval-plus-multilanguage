(** [add_elements arr k] is the sum of the elements with at most two digits
    among the first [k] elements of the non-empty list [arr]. The minus sign of
    a negative number does not count as a digit.

    Example:

    - [add_elements [111; 21; 3; 4000; 5; 6; 7; 8; 9] 4 = 24]
      (the sum of [21 + 3])

    Constraints:
    + [1 <= List.length arr <= 100]
    + [1 <= k <= List.length arr] *)
let add_elements (arr : int list) (k : int) : int =
  let rec go acc k = function
    | x :: rest when k > 0 ->
      let acc = if abs x < 100 then acc + x else acc in
      go acc (k - 1) rest
    | _ -> acc
  in
  go 0 k arr
