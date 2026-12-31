(** [median l] is the median of the elements of the non-empty list [l]: the
    middle element in sorted order, or the mean of the two middle elements when
    the length of [l] is even. The elements of [l] can be in any order.

    Examples:
    - [median [3.0; 1.0; 2.0; 4.0; 5.0]] is [3.0]
    - [median [-10.0; 4.0; 6.0; 1000.0; 10.0; 20.0]] is [8.0] *)
let median (l : float list) : float =
  let a = Array.of_list l in
  Array.sort Float.compare a;
  let n = Array.length a in
  if n = 0 then invalid_arg "median: empty list"
  else if n mod 2 = 1 then a.(n / 2)
  else (a.((n / 2) - 1) +. a.(n / 2)) /. 2.0
