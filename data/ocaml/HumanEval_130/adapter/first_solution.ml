(* Value of the sequence at an even index. *)
let even_term i = 1. +. (float_of_int i /. 2.)

(** Everyone knows the Fibonacci sequence, it was studied deeply by
    mathematicians in the last couple of centuries. However, what people do not
    know is the Tribonacci sequence.

    The Tribonacci sequence is defined by the recurrence:
    - tri(1) = 3
    - tri(n) = 1 + n / 2, if n is even.
    - tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.

    For example:
    - tri(2) = 1 + (2 / 2) = 2
    - tri(4) = 3
    - tri(3) = tri(2) + tri(1) + tri(4) = 2 + 3 + 3 = 8

    Given a non-negative integer [n], [tri n] returns the list of the first
    [n + 1] numbers of the Tribonacci sequence, from tri(0) to tri(n), as
    floats.

    Examples:
    - [tri 3 = [1.; 3.; 2.; 8.]] *)
let tri (n : int) : float list =
  (* [prev_odd] is the term at the last odd index before [i]. *)
  let rec go i prev_odd acc =
    if i > n then List.rev acc
    else if i mod 2 = 0 then go (i + 1) prev_odd (even_term i :: acc)
    else
      let t =
        if i = 1 then 3.
        else even_term (i - 1) +. prev_odd +. even_term (i + 1)
      in
      go (i + 1) t (t :: acc)
  in
  go 0 0. []
