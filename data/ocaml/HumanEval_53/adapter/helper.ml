let check (c : int) (x : int) (y : int) (expected : int) : unit =
  let result =
    try add x y
    with e ->
      Printf.eprintf "case %d: raised %s, expected %d\n" c
        (Printexc.to_string e) expected;
      exit 1
  in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
