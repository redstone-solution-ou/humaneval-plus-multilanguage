(** [largest_smallest_integers lst] is the pair [(a, b)], where [a] is the
    largest of the negative integers of [lst], and [b] is the smallest of its
    positive integers. A component is [None] if [lst] has no such integer.

    Examples:
    - [largest_smallest_integers [2; 4; 1; 3; 5; 7] = (None, Some 1)]
    - [largest_smallest_integers [] = (None, None)]
    - [largest_smallest_integers [0] = (None, None)] *)
let largest_smallest_integers (lst : int list) : int option * int option =
  failwith "not implemented"
