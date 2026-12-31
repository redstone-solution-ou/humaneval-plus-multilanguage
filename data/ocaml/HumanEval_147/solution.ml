(* Number of ways to choose 3 elements among [m]. *)
let choose3 m = m * (m - 1) * (m - 2) / 6

(** [get_max_triples n] considers the integer sequence [a] of length [n]
    (with [n] positive), indexed from 1, where the element at index [i]
    (1 <= i <= n) is [i * i - i + 1].

    It returns the number of triples [(a_i, a_j, a_k)] of elements of [a]
    with [i < j < k] such that [a_i + a_j + a_k] is a multiple of 3.

    Example: [get_max_triples 5 = 1].

    Explanation: [a] is [1; 3; 7; 13; 21], and the only valid triple is
    [(1, 7, 13)]. *)
let get_max_triples (n : int) : int =
  (* An element is 0 modulo 3 when i mod 3 = 2, and 1 modulo 3 otherwise.
     A sum of three elements is a multiple of 3 only when all three have
     the same remainder. *)
  let zeros = (n + 1) / 3 in
  let ones = n - zeros in
  choose3 zeros + choose3 ones
