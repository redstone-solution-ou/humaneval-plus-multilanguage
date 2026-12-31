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
  failwith "not implemented"
