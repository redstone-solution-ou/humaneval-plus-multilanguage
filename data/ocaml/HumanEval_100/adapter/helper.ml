let show_int_list l =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check c n expected =
  let result = make_a_pile n in
  if result <> expected then begin
    Printf.eprintf "case %d: make_a_pile %d returned %s, expected %s\n" c n
      (show_int_list result) (show_int_list expected);
    exit 1
  end
