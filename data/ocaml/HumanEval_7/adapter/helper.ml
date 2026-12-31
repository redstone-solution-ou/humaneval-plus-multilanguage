let show_string_list (l : string list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check (c : int) (strings : string list) (substring : string) (expected : string list) : unit =
  let result = filter_by_substring strings substring in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_string_list result) (show_string_list expected);
    exit 1
  end
