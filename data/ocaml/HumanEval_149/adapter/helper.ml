let show_string_list (l : string list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check (c : int) (words : string list) (expected : string list) : unit =
  let result = sorted_list_sum words in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_string_list result) (show_string_list expected);
    exit 1
  end
