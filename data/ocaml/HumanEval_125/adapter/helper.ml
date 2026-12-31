let show_result = function
  | Words ws ->
    "Words [" ^ String.concat "; " (List.map (Printf.sprintf "%S") ws) ^ "]"
  | Count n -> Printf.sprintf "Count %d" n

let check c txt expected =
  let result = split_words txt in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_result result)
      (show_result expected);
    exit 1
  end
