let show_int_list (l : int list) : string =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check (c : int) (paren_string : string) (expected : int list) : unit =
  let result = parse_nested_parens paren_string in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end
