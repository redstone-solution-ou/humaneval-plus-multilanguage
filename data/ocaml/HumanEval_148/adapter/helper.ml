let show_string_list l =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check c planet1 planet2 (expected : string list) =
  let result = bf planet1 planet2 in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_string_list result) (show_string_list expected);
    exit 1
  end
