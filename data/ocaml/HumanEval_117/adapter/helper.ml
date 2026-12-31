let show_list l =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check c s n (expected : string list) =
  let result = select_words s n in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_list result)
      (show_list expected);
    exit 1
  end
