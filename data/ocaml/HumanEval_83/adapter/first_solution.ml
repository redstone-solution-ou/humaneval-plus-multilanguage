(** [starts_one_ends n] is the count of the [n]-digit positive integers that
    start or end with the digit 1.

    [n] is a positive integer, small enough for the count to fit in an
    [int]. *)
let starts_one_ends (n : int) : int =
  (* For n >= 2: 10^(n-1) start with 1, 9 * 10^(n-2) end with 1, and
     10^(n-2) do both, which gives 18 * 10^(n-2). *)
  let rec scale acc k = if k <= 0 then acc else scale (acc * 10) (k - 1) in
  if n = 1 then 1 else scale 18 (n - 2)
