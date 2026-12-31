let check c arr expected =
  let result = can_arrange arr in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
