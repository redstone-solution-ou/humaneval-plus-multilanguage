(** [has_close_elements numbers threshold] is [true] if any two numbers of the
    list [numbers], at different positions, are closer to each other than
    [threshold], and [false] otherwise.

    {[
      has_close_elements [1.0; 2.0; 3.0] 0.5 = false
      has_close_elements [1.0; 2.8; 3.0; 4.0; 5.0; 2.0] 0.3 = true
    ]} *)
let has_close_elements (numbers : float list) (threshold : float) : bool =
  let rec go = function
    | [] -> false
    | x :: rest ->
      List.exists (fun y -> Float.abs (x -. y) < threshold) rest || go rest
  in
  go numbers
