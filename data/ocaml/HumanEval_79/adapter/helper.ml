let check c decimal expected =
  let result = decimal_to_binary decimal in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
