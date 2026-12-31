(** [remove_duplicates numbers] removes from [numbers] every element that
    occurs more than once. The remaining elements keep the same order as in
    the input.

    {[
      remove_duplicates [1; 2; 3; 2; 4] = [1; 3; 4]
    ]} *)
let remove_duplicates (numbers : int list) : int list =
  let counts = Hashtbl.create 64 in
  let count n = Option.value (Hashtbl.find_opt counts n) ~default:0 in
  List.iter (fun n -> Hashtbl.replace counts n (count n + 1)) numbers;
  List.filter (fun n -> count n = 1) numbers
