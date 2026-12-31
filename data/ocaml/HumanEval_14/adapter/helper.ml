let show_string_list l =
  "[" ^ String.concat "; " (List.map (fun s -> "\"" ^ s ^ "\"") l) ^ "]"

let check c (s : string) (expected : string list) =
  let result =
    try all_prefixes s
    with e ->
      Printf.eprintf "case %d: raised %s, expected %s\n" c
        (Printexc.to_string e)
        (show_string_list expected);
      exit 1
  in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_string_list result)
      (show_string_list expected);
    exit 1
  end
