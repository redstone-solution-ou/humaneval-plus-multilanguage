let check c lst1 lst2 expected =
  let result = exchange lst1 lst2 in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
