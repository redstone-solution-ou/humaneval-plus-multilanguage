(** Given two positive integers [a] and [b], return the even digits between
    [a] and [b] (inclusive), in ascending order. The bounds may be given in
    either order.

    For example:
    - [generate_integers 2 8 = [2; 4; 6; 8]]
    - [generate_integers 8 2 = [2; 4; 6; 8]]
    - [generate_integers 10 14 = []] *)
let generate_integers (a : int) (b : int) : int list =
  let lo = min a b and hi = max a b in
  List.filter (fun d -> lo <= d && d <= hi) [2; 4; 6; 8]
