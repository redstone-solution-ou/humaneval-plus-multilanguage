let check c text expected =
  let result = is_palindrome text in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: is_palindrome %S returned %b, expected %b\n" c
      text result expected;
    exit 1
  end
