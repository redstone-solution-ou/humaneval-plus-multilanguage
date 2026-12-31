(* Replaces the elements of [l] at even indices by those of [evens], in order. *)
let rec merge evens l =
  match evens, l with
  | e :: es, _ :: odd :: rest -> e :: odd :: merge es rest
  | e :: _, [ _ ] -> [ e ]
  | _, _ -> []

(** [sort_even l] is a list of the same length as [l] that is identical to [l]
    at the odd indices, while its values at the even indices are the values of
    [l] at the even indices, but sorted in ascending order (according to the
    polymorphic [compare]). Indices start at 0.

    Examples:
    - [sort_even [1; 2; 3]] returns [[1; 2; 3]]
    - [sort_even [5; 6; 3; 4]] returns [[3; 6; 5; 4]] *)
let sort_even (l : 'a list) : 'a list =
  let evens = List.filteri (fun i _ -> i mod 2 = 0) l in
  merge (List.sort compare evens) l
