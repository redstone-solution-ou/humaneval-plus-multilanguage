(** [multiply a b] is the product of the unit digits of [a] and [b].
    The sign of a number does not affect its unit digit: the unit digit
    of [-15] is [5].

    The input is always valid.

    Examples:
    - [multiply 148 412 = 16]
    - [multiply 19 28 = 72]
    - [multiply 2020 1851 = 0]
    - [multiply 14 (-15) = 20] *)
let multiply (a : int) (b : int) : int =
  abs (a mod 10) * abs (b mod 10)
