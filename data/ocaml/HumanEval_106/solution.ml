let rec factorial i = if i <= 1 then 1 else i * factorial (i - 1)

(** [f n] is the list of size [n] whose element at position [i] is the
    factorial of [i] if [i] is even, or the sum of the numbers from 1 to [i]
    otherwise. Positions start from 1.

    The factorial of [i] is the product of the numbers from 1 to [i]
    (1 * 2 * ... * i).

    You may assume that [n] is non-negative and small enough for every element
    to fit in an [int].

    Example:
    - [f 5 = [1; 2; 6; 24; 15]] *)
let f (n : int) : int list =
  List.init n (fun k ->
      let i = k + 1 in
      if i mod 2 = 0 then factorial i else i * (i + 1) / 2)
