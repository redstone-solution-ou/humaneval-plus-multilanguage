(** [strange_sort_list lst] returns the elements of [lst] in strange order.

    Strange sorting starts with the minimum value, then takes the maximum of
    the remaining integers, then the minimum of the remaining ones, and so on.

    Examples:
    - [strange_sort_list [1; 2; 3; 4] = [1; 4; 2; 3]]
    - [strange_sort_list [5; 5; 5; 5] = [5; 5; 5; 5]]
    - [strange_sort_list [] = []] *)
let strange_sort_list (lst : int list) : int list =
  let sorted = Array.of_list lst in
  Array.sort Int.compare sorted;
  let n = Array.length sorted in
  List.init n (fun i ->
      if i mod 2 = 0 then sorted.(i / 2) else sorted.(n - 1 - (i / 2)))
