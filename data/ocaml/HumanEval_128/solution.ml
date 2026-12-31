(** [prod_signs arr] is the sum of the magnitudes of the integers in [arr],
    multiplied by the product of the signs of all of its elements, where each
    sign is represented by [1], [-1] or [0].

    It is [None] if [arr] is empty.

    Examples:
    - [prod_signs [1; 2; 2; -4] = Some (-9)]
    - [prod_signs [0; 1] = Some 0]
    - [prod_signs [] = None] *)
let prod_signs (arr : int list) : int option =
  match arr with
  | [] -> None
  | _ ->
    let sum, sign =
      List.fold_left
        (fun (sum, sign) x -> (sum + abs x, sign * compare x 0))
        (0, 1) arr
    in
    Some (sum * sign)
