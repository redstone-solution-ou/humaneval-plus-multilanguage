let check c s expected =
  let result = vowels_count s in
  if result <> expected then begin
    Printf.eprintf "case %d: vowels_count %S = %d, expected %d\n" c s result expected;
    exit 1
  end
