let check c numbers expected =
  let result = sort_numbers numbers in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
