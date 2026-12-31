(** [sort_even l] is a list of the same length as [l] that is identical to [l]
    at the odd indices, while its values at the even indices are the values of
    [l] at the even indices, but sorted in ascending order (according to the
    polymorphic [compare]). Indices start at 0.

    Examples:
    - [sort_even [1; 2; 3]] returns [[1; 2; 3]]
    - [sort_even [5; 6; 3; 4]] returns [[3; 6; 5; 4]] *)
let sort_even (l : 'a list) : 'a list =
  failwith "not implemented"
