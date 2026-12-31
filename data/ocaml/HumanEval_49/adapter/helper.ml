let check c n p expected =
  let result = modp n p in
  if result <> expected then begin
    Printf.eprintf "case %d: modp %d %d returned %d, expected %d\n" c n p
      result expected;
    exit 1
  end
