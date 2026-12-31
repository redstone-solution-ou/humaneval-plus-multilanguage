let show_int_list l =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check c (arr : int list) (expected : int list) =
  let result = sort_array arr in
  if not (List.equal Int.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end
