let show_option = function
  | None -> "None"
  | Some n -> Printf.sprintf "Some (%d)" n

let check c lst expected =
  let result = next_smallest lst in
  if not (Option.equal Int.equal result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_option result) (show_option expected);
    exit 1
  end
