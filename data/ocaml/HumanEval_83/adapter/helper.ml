let check c n expected =
  let result = starts_one_ends n in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
