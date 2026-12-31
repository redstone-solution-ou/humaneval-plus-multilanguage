(* [is_prime k] tests whether [k] is prime by trial division. *)
let is_prime k =
  let rec no_divisor d = d * d > k || (k mod d <> 0 && no_divisor (d + 1)) in
  k >= 2 && no_divisor 2

(** [count_up_to n] takes a non-negative integer [n] and returns the list of
    the prime numbers that are strictly less than [n], in increasing order.

    For example:
    - [count_up_to 5 = [2; 3]]
    - [count_up_to 11 = [2; 3; 5; 7]]
    - [count_up_to 0 = []]
    - [count_up_to 20 = [2; 3; 5; 7; 11; 13; 17; 19]]
    - [count_up_to 1 = []]
    - [count_up_to 18 = [2; 3; 5; 7; 11; 13; 17]] *)
let count_up_to (n : int) : int list =
  let rec collect k acc =
    if k < 2 then acc
    else collect (k - 1) (if is_prime k then k :: acc else acc)
  in
  collect (n - 1) []
