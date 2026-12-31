(** [is_cube a] is [true] if the integer [a] is the cube of some integer,
    and [false] otherwise. [a] may be negative.

    You may assume that the input is always valid.

    Examples:
    - [is_cube 1 = true]
    - [is_cube 2 = false]
    - [is_cube (-1) = true]
    - [is_cube 64 = true]
    - [is_cube 0 = true]
    - [is_cube 180 = false] *)
let is_cube (a : int) : bool =
  (* The root of a 63-bit integer is below 2^21, so the rounded floating-point
     root is exact whenever [a] is a cube. *)
  let r = int_of_float (Float.round (Float.cbrt (float_of_int a))) in
  r * r * r = a
