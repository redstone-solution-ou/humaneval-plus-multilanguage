let show_int_list l =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check c (n : int) (expected : int list) =
  let result = f n in
  if not (List.equal Int.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end
