let show_coords (coords : (int * int) list) : string =
  let show_pair (r, c) = Printf.sprintf "(%d, %d)" r c in
  "[" ^ String.concat "; " (List.map show_pair coords) ^ "]"

let check c (lst : int list list) (x : int) (expected : (int * int) list) =
  let result = get_row lst x in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_coords result) (show_coords expected);
    exit 1
  end
