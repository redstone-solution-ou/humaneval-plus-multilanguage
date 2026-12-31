(** [circular_shift x shift] circularly shifts the decimal digits of the
    non-negative integer [x] to the right by [shift] positions ([shift >= 0])
    and returns the result as a string.
    If [shift] is greater than the number of digits, the digits are returned
    in reverse order.

    Examples:
    - [circular_shift 12 1 = "21"]
    - [circular_shift 12 2 = "12"] *)
let circular_shift (x : int) (shift : int) : string =
  failwith "not implemented"
