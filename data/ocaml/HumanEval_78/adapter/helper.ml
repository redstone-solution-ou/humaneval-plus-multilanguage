let check c num expected =
  let result = hex_key num in
  if result <> expected then begin
    Printf.eprintf "case %d: hex_key %S = %d, expected %d\n" c num result expected;
    exit 1
  end
