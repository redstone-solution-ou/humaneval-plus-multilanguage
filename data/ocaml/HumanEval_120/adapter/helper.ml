let show_int_list (xs : int list) : string =
  "[" ^ String.concat "; " (List.map string_of_int xs) ^ "]"

let check (c : int) (arr : int list) (k : int) (expected : int list) : unit =
  let result = maximum arr k in
  if not (List.equal Int.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end
