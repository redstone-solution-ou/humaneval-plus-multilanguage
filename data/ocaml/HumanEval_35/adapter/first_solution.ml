(** [max_element l] is the maximum element of the list [l].

    Raises [Invalid_argument] if [l] is empty.

    Examples:
    - [max_element [1.; 2.; 3.]] is [3.]
    - [max_element [5.; 3.; -5.; 2.; -3.; 3.; 9.; 0.; 123.; 1.; -10.]] is [123.] *)
let max_element (l : float list) : float =
  match l with
  | [] -> invalid_arg "max_element: empty list"
  | x :: xs -> List.fold_left Float.max x xs
