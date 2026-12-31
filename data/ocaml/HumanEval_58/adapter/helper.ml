let show_int_list (l : int list) : string =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check (c : int) (l1 : int list) (l2 : int list) (expected : int list) : unit =
  let result = common l1 l2 in
  if not (List.equal Int.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end
