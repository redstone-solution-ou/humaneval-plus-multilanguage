let check c n expected =
  let result = fizz_buzz n in
  if result <> expected then begin
    Printf.eprintf "case %d: fizz_buzz %d returned %d, expected %d\n" c n result expected;
    exit 1
  end
