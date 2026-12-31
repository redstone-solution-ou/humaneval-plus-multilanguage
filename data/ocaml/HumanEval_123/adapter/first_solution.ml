(** [get_odd_collatz n] is the list of the odd numbers in the Collatz sequence
    of the positive integer [n], sorted in increasing order.

    The Collatz conjecture is a conjecture in mathematics that concerns a
    sequence defined as follows: start with any positive integer [n]. Then each
    term is obtained from the previous term as follows: if the previous term is
    even, the next term is one half of the previous term. If the previous term
    is odd, the next term is 3 times the previous term plus 1. The conjecture is
    that no matter what value of [n], the sequence will always reach 1.

    Notes:
    - The Collatz sequence of 1 is [[1]].
    - The returned list is sorted in increasing order.
    - Every odd term of the sequence fits in an [int], but an even term
      [3 * x + 1] can exceed [max_int].

    For example, [get_odd_collatz 5 = [1; 5]]: the Collatz sequence for 5 is
    [[5; 16; 8; 4; 2; 1]], so the odd numbers are only 1 and 5. *)
let get_odd_collatz (n : int) : int list =
  (* For an odd x, go directly to (3x + 1) / 2 = x + x / 2 + 1. This value is
     below 2^63, so it fits in the 63 bits of an int read as unsigned, and the
     logical shift halves it correctly. *)
  let rec collect acc x =
    if x = 1 then 1 :: acc
    else if x land 1 = 0 then collect acc (x lsr 1)
    else collect (x :: acc) (x + (x lsr 1) + 1)
  in
  List.sort Int.compare (collect [] n)
