(** [sort_third l] is a list of the same length as [l]. At the indices that
    are not divisible by three, it holds the same values as [l]. At the indices
    that are divisible by three, it holds the values of [l] at those indices,
    sorted in increasing order. Indices start at 0.

    Examples:
    - [sort_third [1; 2; 3]] is [[1; 2; 3]]
    - [sort_third [5; 6; 3; 4; 8; 9; 2]] is [[2; 6; 3; 4; 8; 9; 5]] *)
let sort_third (l : int list) : int list =
  let thirds =
    List.sort Int.compare (List.filteri (fun i _ -> i mod 3 = 0) l)
  in
  let rec merge i rest sorted =
    match rest, sorted with
    | [], _ -> []
    | _ :: xs, y :: ys when i mod 3 = 0 -> y :: merge (i + 1) xs ys
    | x :: xs, _ -> x :: merge (i + 1) xs sorted
  in
  merge 0 l thirds
