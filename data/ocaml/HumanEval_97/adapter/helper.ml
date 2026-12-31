let check c a b expected =
  let result = multiply a b in
  if result <> expected then begin
    Printf.eprintf "case %d: multiply (%d) (%d) returned %d, expected %d\n"
      c a b result expected;
    exit 1
  end
