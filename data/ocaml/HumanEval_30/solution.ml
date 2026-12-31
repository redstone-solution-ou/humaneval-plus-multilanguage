(** [get_positive l] returns only the positive numbers of the list [l],
    in their original order.

    {[
      get_positive [-1.; 2.; -4.; 5.; 6.]
      (* = [2.; 5.; 6.] *)

      get_positive [5.; 3.; -5.; 2.; -3.; 3.; 9.; 0.; 123.; 1.; -10.]
      (* = [5.; 3.; 2.; 3.; 9.; 123.; 1.] *)
    ]} *)
let get_positive (l : float list) : float list =
  List.filter (fun x -> x > 0.) l
