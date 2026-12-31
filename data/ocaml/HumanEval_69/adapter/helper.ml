let check c lst expected =
  let result = search lst in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
