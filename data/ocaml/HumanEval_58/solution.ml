(** [common l1 l2] is the list of the distinct elements that occur in both
    [l1] and [l2], sorted in increasing order.

    Examples:
    {[
      common [1; 4; 3; 34; 653; 2; 5] [5; 7; 1; 5; 9; 653; 121]
      (* = [1; 5; 653] *)

      common [5; 3; 2; 8] [3; 2]
      (* = [2; 3] *)
    ]} *)
let common (l1 : int list) (l2 : int list) : int list =
  l1
  |> List.sort_uniq Int.compare
  |> List.filter (fun x -> List.mem x l2)
