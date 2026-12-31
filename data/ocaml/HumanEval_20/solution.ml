(** [find_closest_elements numbers] selects, from a list of numbers (of length
    at least two), the two that are the closest to each other and returns them
    in order (smaller number, larger number).

    {[
      find_closest_elements [1.0; 2.0; 3.0; 4.0; 5.0; 2.2] = (2.0, 2.2)
      find_closest_elements [1.0; 2.0; 3.0; 4.0; 5.0; 2.0] = (2.0, 2.0)
    ]} *)
let find_closest_elements (numbers : float list) : float * float =
  (* In sorted order, the closest two numbers are neighbours. *)
  let rec go ((lo, hi) as best) = function
    | a :: (b :: _ as rest) ->
      go (if b -. a < hi -. lo then (a, b) else best) rest
    | _ -> best
  in
  match List.sort Float.compare numbers with
  | a :: (b :: _ as rest) -> go (a, b) rest
  | _ -> invalid_arg "find_closest_elements: need at least two numbers"
