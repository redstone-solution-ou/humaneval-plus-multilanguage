(** [pairs_sum_to_zero l] is [true] if there are two distinct elements in the
    list [l] (that is, elements at two different positions) that sum to zero,
    and [false] otherwise.

    Examples:
    - [pairs_sum_to_zero [1; 3; 5; 0]] is [false]
    - [pairs_sum_to_zero [1; 3; -2; 1]] is [false]
    - [pairs_sum_to_zero [1; 2; 3; 7]] is [false]
    - [pairs_sum_to_zero [2; 4; -5; 3; 5; 7]] is [true]
    - [pairs_sum_to_zero [1]] is [false] *)
let pairs_sum_to_zero (l : int list) : bool =
  let rec go = function
    | [] -> false
    | x :: rest -> List.exists (fun y -> x + y = 0) rest || go rest
  in
  go l
