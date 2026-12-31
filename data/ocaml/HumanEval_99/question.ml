(** [closest_integer value] takes a string [value] representing a number and
    returns the closest integer to it. If the number is equidistant from two
    integers, it is rounded away from zero.

    Examples:
    {[
      closest_integer "10" = 10
      closest_integer "15.3" = 15
    ]}

    Note: rounding away from zero means that if the given number is
    equidistant from two integers, the one to return is the one that is the
    farthest from zero. For example, [closest_integer "14.5"] should return
    [15] and [closest_integer "-14.5"] should return [-15]. *)
let closest_integer (value : string) : int =
  failwith "not implemented"
