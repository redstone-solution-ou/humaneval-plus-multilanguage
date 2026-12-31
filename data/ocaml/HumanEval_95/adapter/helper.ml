let check c dict expected =
  let result = check_dict_case dict in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
