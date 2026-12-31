(** [monotonic l] is [true] if the elements of [l] are monotonically
    increasing or monotonically decreasing, and [false] otherwise.
    Equal neighbours are allowed in both directions.

    {[
      monotonic [1; 2; 4; 20] = true
      monotonic [1; 20; 4; 10] = false
      monotonic [4; 1; 0; -10] = true
    ]} *)
let monotonic (l : int list) : bool =
  failwith "not implemented"
