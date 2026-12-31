let check c (n : int) (expected : int) =
  let result = digits n in
  if result <> expected then begin
    Printf.eprintf "case %d: digits %d returned %d, expected %d\n" c n result expected;
    exit 1
  end
