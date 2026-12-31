(** Rounds [x] to 2 decimal places, from its exact decimal value. *)
let round2 (x : float) : float = float_of_string (Printf.sprintf "%.2f" x)

(** [triangle_area a b c] is the area of the triangle whose sides have the
    lengths [a], [b] and [c], rounded to 2 decimal places, if the three sides
    form a valid triangle. Otherwise it is [-1.0].

    Three sides make a valid triangle when the sum of any two sides is greater
    than the third side.

    Examples:
    - [triangle_area 3.0 4.0 5.0 = 6.0]
    - [triangle_area 1.0 2.0 10.0 = -1.0] *)
let triangle_area (a : float) (b : float) (c : float) : float =
  if a +. b <= c || a +. c <= b || b +. c <= a then -1.0
  else
    let s = (a +. b +. c) /. 2.0 in
    round2 (sqrt (s *. (s -. a) *. (s -. b) *. (s -. c)))
