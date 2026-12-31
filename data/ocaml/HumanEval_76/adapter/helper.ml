let check c x n expected =
  let result = is_simple_power x n in
  if result <> expected then begin
    Printf.eprintf "case %d: is_simple_power (%d) (%d) returned %b, expected %b\n"
      c x n result expected;
    exit 1
  end
