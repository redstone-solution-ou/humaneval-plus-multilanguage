(** [largest_smallest_integers lst] is the pair [(a, b)], where [a] is the
    largest of the negative integers of [lst], and [b] is the smallest of its
    positive integers. A component is [None] if [lst] has no such integer.

    Examples:
    - [largest_smallest_integers [2; 4; 1; 3; 5; 7] = (None, Some 1)]
    - [largest_smallest_integers [] = (None, None)]
    - [largest_smallest_integers [0] = (None, None)] *)
let largest_smallest_integers (lst : int list) : int option * int option =
  let pick better best x =
    match best with
    | None -> Some x
    | Some y -> Some (better x y)
  in
  List.fold_left
    (fun (neg, pos) x ->
      if x < 0 then (pick Int.max neg x, pos)
      else if x > 0 then (neg, pick Int.min pos x)
      else (neg, pos))
    (None, None) lst
