let check c n expected =
  let result = solve n in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: solve %d returned %S, expected %S\n" c n result expected;
    exit 1
  end
