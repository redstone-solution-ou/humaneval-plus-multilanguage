let check c x n expected =
  let result = simplify x n in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: simplify %S %S returned %b, expected %b\n" c x n
      result expected;
    exit 1
  end
