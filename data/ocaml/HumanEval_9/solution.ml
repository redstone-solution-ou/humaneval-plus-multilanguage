(** [rolling_max numbers] is the list of the rolling maximums of [numbers]:
    each element of the result is the largest element of [numbers] found up to
    and including that position.

    {[
      rolling_max [1; 2; 3; 2; 3; 4; 2] = [1; 2; 3; 3; 3; 4; 4]
    ]} *)
let rolling_max (numbers : int list) : int list =
  let step current x =
    let m = Int.max current x in
    (m, m)
  in
  snd (List.fold_left_map step min_int numbers)
