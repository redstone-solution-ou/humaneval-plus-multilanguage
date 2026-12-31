let check c s expected =
  let result = strlen s in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: strlen %S returned %d, expected %d\n" c s result
      expected;
    exit 1
  end
