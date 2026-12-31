let check c (strings : string list) (expected : string) : unit =
  let result =
    try concatenate strings
    with e ->
      Printf.eprintf "case %d: raised %s, expected \"%s\"\n" c
        (Printexc.to_string e) expected;
      exit 1
  in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got \"%s\", expected \"%s\"\n" c result expected;
    exit 1
  end
