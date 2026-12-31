let string_of_int_list l =
  "[" ^ String.concat "; " (List.map string_of_int l) ^ "]"

let check c (n : int) (expected : int list) =
  let result = count_up_to n in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (string_of_int_list result)
      (string_of_int_list expected);
    exit 1
  end
