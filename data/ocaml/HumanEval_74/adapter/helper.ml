let show_string_list (l : string list) : string =
  "[" ^ String.concat "; " (List.map (fun s -> "\"" ^ s ^ "\"") l) ^ "]"

let check (c : int) (lst1 : string list) (lst2 : string list)
    (expected : string list) : unit =
  let result = total_match lst1 lst2 in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_string_list result)
      (show_string_list expected);
    exit 1
  end
