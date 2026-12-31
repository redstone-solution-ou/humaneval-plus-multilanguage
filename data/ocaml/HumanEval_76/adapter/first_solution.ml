(* Divides [x] by [n] until it reaches 1, for [x <> 0] and [abs n >= 2].
   Division avoids the overflow that repeated multiplication could cause. *)
let rec reduces_to_one x n =
  x = 1 || (x mod n = 0 && reduces_to_one (x / n) n)

(** [is_simple_power x n] is [true] if the number [x] is a simple power of [n],
    and [false] otherwise.

    [x] is a simple power of [n] if there is an integer [k >= 0] such that
    [n] raised to the power [k] equals [x]. Any [n] to the power 0 is 1, and
    both [x] and [n] may be zero or negative.

    For example:
    - [is_simple_power 1 4 = true]
    - [is_simple_power 2 2 = true]
    - [is_simple_power 8 2 = true]
    - [is_simple_power 3 2 = false]
    - [is_simple_power 3 1 = false]
    - [is_simple_power 5 3 = false] *)
let is_simple_power (x : int) (n : int) : bool =
  match n with
  | 0 -> x = 0 || x = 1
  | 1 -> x = 1
  | -1 -> x = 1 || x = -1
  | _ -> x <> 0 && reduces_to_one x n
