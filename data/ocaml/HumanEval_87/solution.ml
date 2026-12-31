(* Coordinates of [x] in the row number [r], by descending column. *)
let matches_in_row x r row =
  let rec go c acc = function
    | [] -> acc
    | v :: rest -> go (c + 1) (if v = x then (r, c) :: acc else acc) rest
  in
  go 0 [] row

(** [get_row lst x] finds every occurrence of [x] in [lst], a two-dimensional
    data set given as a list of rows. Unlike in a matrix, each row may contain
    a different number of columns.

    The result is the list of coordinates [(row, column)] of the elements equal
    to [x], both counted from 0. The coordinates are sorted by row in ascending
    order, and within the same row by column in descending order.

    Examples:
    {[
      get_row
        [ [1; 2; 3; 4; 5; 6];
          [1; 2; 3; 4; 1; 6];
          [1; 2; 3; 4; 5; 1] ]
        1
      = [(0, 0); (1, 4); (1, 0); (2, 5); (2, 0)]

      get_row [] 1 = []

      get_row [ []; [1]; [1; 2; 3] ] 3 = [(2, 2)]
    ]} *)
let get_row (lst : int list list) (x : int) : (int * int) list =
  List.concat (List.mapi (matches_in_row x) lst)
