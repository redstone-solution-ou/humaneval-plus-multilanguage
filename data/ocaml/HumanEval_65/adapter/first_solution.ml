(** [circular_shift x shift] circularly shifts the decimal digits of the
    non-negative integer [x] to the right by [shift] positions ([shift >= 0])
    and returns the result as a string.
    If [shift] is greater than the number of digits, the digits are returned
    in reverse order.

    Examples:
    - [circular_shift 12 1 = "21"]
    - [circular_shift 12 2 = "12"] *)
let circular_shift (x : int) (shift : int) : string =
  let s = string_of_int x in
  let n = String.length s in
  if shift > n then String.init n (fun i -> s.[n - 1 - i])
  else String.sub s (n - shift) shift ^ String.sub s 0 (n - shift)
