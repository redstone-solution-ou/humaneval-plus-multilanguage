let check c operators operands expected =
  let result = do_algebra operators operands in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
