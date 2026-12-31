(** [add lst] is the sum of the even elements of the non-empty list [lst]
    that are at odd indices (indices start at 0).

    Examples:
    - [add [4; 2; 6; 7] = 2] *)
let add (lst : int list) : int =
  let rec go acc = function
    | _ :: x :: rest -> go (if x mod 2 = 0 then acc + x else acc) rest
    | [ _ ] | [] -> acc
  in
  go 0 lst
