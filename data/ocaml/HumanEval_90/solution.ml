(** [next_smallest lst] is the second smallest distinct element of [lst],
    or [None] if there is no such element.

    Examples:
    - [next_smallest [1; 2; 3; 4; 5] = Some 2]
    - [next_smallest [5; 1; 4; 3; 2] = Some 2]
    - [next_smallest [] = None]
    - [next_smallest [1; 1] = None] *)
let next_smallest (lst : int list) : int option =
  match List.sort_uniq Int.compare lst with
  | _ :: second :: _ -> Some second
  | _ -> None
