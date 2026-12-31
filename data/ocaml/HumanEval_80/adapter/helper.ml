let check c s expected =
  let result = is_happy s in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: is_happy %S returned %b, expected %b\n" c s result expected;
    exit 1
  end
