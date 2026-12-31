let show_string_list l =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check c paren_string expected =
  let result = separate_paren_groups paren_string in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_string_list result) (show_string_list expected);
    exit 1
  end
