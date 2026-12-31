(** [right_angle_triangle a b c] takes the lengths of the three sides of a
    triangle, in any order. It returns [true] if the three sides form a
    right-angled triangle, and [false] otherwise.

    A right-angled triangle is a triangle in which one angle is a right angle,
    that is, 90 degrees. The check is exact: no tolerance is applied to the
    lengths.

    Examples:
    - [right_angle_triangle 3. 4. 5. = true]
    - [right_angle_triangle 1. 2. 3. = false] *)
let right_angle_triangle (a : float) (b : float) (c : float) : bool =
  let a2 = a *. a and b2 = b *. b and c2 = c *. c in
  a2 = b2 +. c2 || b2 = a2 +. c2 || c2 = a2 +. b2
