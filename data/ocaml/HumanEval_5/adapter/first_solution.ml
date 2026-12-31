(** [intersperse numbers delimiter] inserts [delimiter] between every two
    consecutive elements of the list [numbers].

    {[
      intersperse [] 4 = []
      intersperse [1; 2; 3] 4 = [1; 4; 2; 4; 3]
    ]} *)
let intersperse (numbers : int list) (delimiter : int) : int list =
  match numbers with
  | [] -> []
  | first :: rest ->
    let add acc x = x :: delimiter :: acc in
    List.rev (List.fold_left add [ first ] rest)
