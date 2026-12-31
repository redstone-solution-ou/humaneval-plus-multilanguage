(** [solution lst] is the sum of all the odd elements of the non-empty list
    [lst] that are in even positions (positions are counted from 0).

    Examples:
    - [solution [5; 8; 7; 1]] is [12]
    - [solution [3; 3; 3; 3; 3]] is [9]
    - [solution [30; 13; 24; 321]] is [0] *)
let solution (lst : int list) : int =
  let rec go acc = function
    | [] -> acc
    | x :: rest ->
      let acc = if x mod 2 <> 0 then acc + x else acc in
      (match rest with
       | [] -> acc
       | _ :: tl -> go acc tl)
  in
  go 0 lst
