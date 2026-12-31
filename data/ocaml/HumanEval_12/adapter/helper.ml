let show_result (r : string option) : string =
  match r with
  | None -> "None"
  | Some s -> Printf.sprintf "Some \"%s\"" s

let check (c : int) (strings : string list) (expected : string option) : unit =
  let fail_case got =
    Printf.eprintf "case %d: got %s, expected %s\n" c got (show_result expected);
    exit 1
  in
  match longest strings with
  | result ->
    if not (Option.equal String.equal result expected) then
      fail_case (show_result result)
  | exception e -> fail_case ("exception " ^ Printexc.to_string e)
