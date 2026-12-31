let check c arr k expected =
  let result = add_elements arr k in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
