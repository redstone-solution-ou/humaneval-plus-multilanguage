let check c txt expected =
  let result = ends_with_single_letter txt in
  if result <> expected then begin
    Printf.eprintf "case %d: ends_with_single_letter %S returned %b, expected %b\n"
      c txt result expected;
    exit 1
  end
