let check c sentence expected =
  let result = words_in_sentence sentence in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
