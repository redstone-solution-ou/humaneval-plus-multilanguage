(** [get_max_triples n] considers the integer sequence [a] of length [n]
    (with [n] positive), indexed from 1, where the element at index [i]
    (1 <= i <= n) is [i * i - i + 1].

    It returns the number of triples [(a_i, a_j, a_k)] of elements of [a]
    with [i < j < k] such that [a_i + a_j + a_k] is a multiple of 3.

    Example: [get_max_triples 5 = 1].

    Explanation: [a] is [1; 3; 7; 13; 21], and the only valid triple is
    [(1, 7, 13)]. *)
let get_max_triples (n : int) : int =
  failwith "not implemented"
