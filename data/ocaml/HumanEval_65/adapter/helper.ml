let check c x shift expected =
  let result = circular_shift x shift in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
