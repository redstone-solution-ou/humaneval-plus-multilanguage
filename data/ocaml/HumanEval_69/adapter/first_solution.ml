(** [search lst] is the greatest integer [n] in [lst] such that [n > 0] and
    [n] appears at least [n] times in [lst], or [-1] if there is no such
    integer.

    [lst] is a non-empty list of positive integers.

    Examples:
    - [search [4; 1; 2; 2; 3; 1] = 2]
    - [search [1; 2; 2; 3; 3; 3; 4; 4; 4] = 3]
    - [search [5; 5; 4; 4; 4] = -1] *)
let search (lst : int list) : int =
  let counts = Hashtbl.create 16 in
  let count n = Option.value (Hashtbl.find_opt counts n) ~default:0 in
  List.iter (fun n -> Hashtbl.replace counts n (count n + 1)) lst;
  Hashtbl.fold
    (fun n freq best -> if n > 0 && freq >= n then max n best else best)
    counts (-1)
