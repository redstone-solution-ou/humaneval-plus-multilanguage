let check c n expected =
  let result = is_prime n in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: is_prime (%d) returned %b, expected %b\n" c n
      result expected;
    exit 1
  end
