(** [is_sorted lst] is [true] if the integers of [lst] are sorted in ascending
    order, and [false] otherwise. If [lst] has more than one duplicate of the
    same number (that is, a number that occurs three times or more), the result
    is [false]. You may assume that no number is negative.

    Examples:
    - [is_sorted [5] = true]
    - [is_sorted [1; 2; 3; 4; 5] = true]
    - [is_sorted [1; 3; 2; 4; 5] = false]
    - [is_sorted [1; 2; 3; 4; 5; 6] = true]
    - [is_sorted [1; 2; 3; 4; 5; 6; 7] = true]
    - [is_sorted [1; 3; 2; 4; 5; 6; 7] = false]
    - [is_sorted [1; 2; 2; 3; 3; 4] = true]
    - [is_sorted [1; 2; 2; 2; 3; 4] = false] *)
let is_sorted (lst : int list) : bool =
  failwith "not implemented"
