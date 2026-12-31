(** [triangle_area a b c] is the area of the triangle whose sides have the
    lengths [a], [b] and [c], rounded to 2 decimal places, if the three sides
    form a valid triangle. Otherwise it is [-1.0].

    Three sides make a valid triangle when the sum of any two sides is greater
    than the third side.

    Examples:
    - [triangle_area 3.0 4.0 5.0 = 6.0]
    - [triangle_area 1.0 2.0 10.0 = -1.0] *)
let triangle_area (a : float) (b : float) (c : float) : float =
  failwith "not implemented"
