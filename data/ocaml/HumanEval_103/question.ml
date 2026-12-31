(** [rounded_avg n m] is the average of the integers from [n] through [m]
    (including [n] and [m]), rounded to the nearest integer and converted to
    a binary string with the prefix ["0b"]. An average that is exactly halfway
    between two integers is rounded to the even one.

    [n] and [m] are positive. The result is [None] if [n] is greater than [m].

    Examples:
    - [rounded_avg 1 5 = Some "0b11"]
    - [rounded_avg 7 5 = None]
    - [rounded_avg 10 20 = Some "0b1111"]
    - [rounded_avg 20 33 = Some "0b11010"] *)
let rounded_avg (n : int) (m : int) : string option =
  failwith "not implemented"
