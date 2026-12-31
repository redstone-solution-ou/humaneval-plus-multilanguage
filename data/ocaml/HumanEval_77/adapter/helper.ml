let check c a expected =
  let result = is_cube a in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: is_cube (%d) returned %b, expected %b\n" c a result
      expected;
    exit 1
  end
