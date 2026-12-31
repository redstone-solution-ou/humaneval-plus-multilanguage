(** [maximum arr k] is the list of the [k] largest elements of [arr], sorted
    in ascending order. Duplicates count as separate elements.

    Examples:
    - [maximum [-3; -4; 5] 3] is [[-4; -3; 5]]
    - [maximum [4; -4; 4] 2] is [[4; 4]]
    - [maximum [-3; 2; 1; 2; -1; -2; 1] 1] is [[2]]

    Notes:
    - The length of [arr] is between 1 and 1000.
    - The elements of [arr] are between -1000 and 1000.
    - [0 <= k <= List.length arr]; the result is [[]] when [k] is 0. *)
let maximum (arr : int list) (k : int) : int list =
  arr
  |> List.sort (fun a b -> Int.compare b a)
  |> List.take k
  |> List.rev
