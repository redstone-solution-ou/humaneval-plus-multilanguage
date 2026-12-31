let check c a b expected =
  let result = cycpattern_check a b in
  if result <> expected then begin
    Printf.eprintf "case %d: got %B, expected %B\n" c result expected;
    exit 1
  end
