let show_int_list (xs : int list) : string =
  "[" ^ String.concat "; " (List.map string_of_int xs) ^ "]"

let check c (nums : int list) (expected : int list) =
  let result =
    try order_by_points nums
    with e ->
      Printf.eprintf "case %d: raised %s, expected %s\n" c
        (Printexc.to_string e) (show_int_list expected);
      exit 1
  in
  if not (List.equal Int.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_int_list result) (show_int_list expected);
    exit 1
  end
