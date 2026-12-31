let check c numbers threshold expected =
  let result = has_close_elements numbers threshold in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
