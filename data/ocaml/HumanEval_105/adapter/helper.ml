let show_strings l =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check c (arr : int list) (expected : string list) =
  let result = by_length arr in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_strings result)
      (show_strings expected);
    exit 1
  end
