let show_int_list l =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check c a b (expected : int list) =
  let result =
    try generate_integers a b
    with e ->
      Printf.eprintf "case %d: raised %s, expected %s\n" c
        (Printexc.to_string e) (show_int_list expected);
      exit 1
  in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end
