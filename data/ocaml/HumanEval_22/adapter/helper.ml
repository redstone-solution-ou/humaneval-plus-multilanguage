let show_int64_list (l : int64 list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%LdL") l) ^ "]"

let check (c : int) (values : value list) (expected : int64 list) : unit =
  let result = filter_integers values in
  if not (List.equal Int64.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int64_list result) (show_int64_list expected);
    exit 1
  end
