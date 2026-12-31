let show_string_list (l : string list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check (c : int) (lst : string list) (expected : string list) : unit =
  let result =
    try odd_count lst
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
