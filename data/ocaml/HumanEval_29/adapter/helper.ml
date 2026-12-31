let show_strings (l : string list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") l) ^ "]"

let check (c : int) (strings : string list) (prefix : string)
    (expected : string list) : unit =
  let result = filter_by_prefix strings prefix in
  if not (List.equal String.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_strings result)
      (show_strings expected);
    exit 1
  end
