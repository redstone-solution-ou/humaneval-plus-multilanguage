let check c s expected =
  let result = is_nested s in
  if result <> expected then begin
    Printf.eprintf "case %d: is_nested %S returned %b, expected %b\n"
      c s result expected;
    exit 1
  end
