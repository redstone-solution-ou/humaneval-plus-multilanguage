let show_strings (items : string list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%S") items) ^ "]"

let check (c : int) (grades : float list) (expected : string list) : unit =
  let result = numerical_letter_grade grades in
  if result <> expected then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_strings result) (show_strings expected);
    exit 1
  end
