let show_option = function
  | None -> "None"
  | Some x -> Printf.sprintf "Some (%d)" x

let show_pair (a, b) =
  Printf.sprintf "(%s, %s)" (show_option a) (show_option b)

let check c (lst : int list) (expected : int option * int option) =
  let result = largest_smallest_integers lst in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_pair result)
      (show_pair expected);
    exit 1
  end
