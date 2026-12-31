let check c text expected =
  let result = remove_vowels text in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
