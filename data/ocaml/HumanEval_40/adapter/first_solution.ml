(* Whether two elements at distinct positions of the list sum to [target]. *)
let rec has_pair_with_sum target = function
  | [] -> false
  | x :: rest ->
    List.mem (target - x) rest || has_pair_with_sum target rest

(* Whether three elements at distinct positions of the list sum to zero. *)
let rec has_zero_triple = function
  | [] -> false
  | x :: rest -> has_pair_with_sum (-x) rest || has_zero_triple rest

(** [triples_sum_to_zero l] is [true] if there are three elements at distinct
    positions in the list of integers [l] that sum to zero, and [false]
    otherwise.

    Examples:
    - [triples_sum_to_zero [1; 3; 5; 0]] is [false]
    - [triples_sum_to_zero [1; 3; -2; 1]] is [true]
    - [triples_sum_to_zero [1; 2; 3; 7]] is [false]
    - [triples_sum_to_zero [2; 4; -5; 3; 9; 7]] is [true]
    - [triples_sum_to_zero [1]] is [false] *)
let triples_sum_to_zero (l : int list) : bool =
  has_zero_triple l
