let show_words words =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") words) ^ "]"

let check c (s : string) (expected : string list) =
  let result = words_string s in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_words result)
      (show_words expected);
    exit 1
  end
