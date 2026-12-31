(** [below_threshold l t] is [true] if all the numbers in the list [l] are
    strictly below the threshold [t], and [false] otherwise.

    {[
      below_threshold [1.; 2.; 4.; 10.] 100. = true
      below_threshold [1.; 20.; 4.; 10.] 5. = false
    ]} *)
let below_threshold (l : float list) (t : float) : bool =
  List.for_all (fun x -> x < t) l
