(** [sort_array array] is a sorted copy of [array], an array of non-negative
    integers. The copy is in ascending order if the sum of the first and the
    last elements of [array] is odd, and in descending order if that sum is
    even.

    The given array is not modified.

    Examples:
    - [sort_array [||]] is [[||]]
    - [sort_array [|5L|]] is [[|5L|]]
    - [sort_array [|2L; 4L; 3L; 0L; 1L; 5L|]] is
      [[|0L; 1L; 2L; 3L; 4L; 5L|]]
    - [sort_array [|2L; 4L; 3L; 0L; 1L; 5L; 6L|]] is
      [[|6L; 5L; 4L; 3L; 2L; 1L; 0L|]] *)
let sort_array (array : int64 array) : int64 array =
  failwith "not implemented"
