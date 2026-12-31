let check c interval1 interval2 expected =
  let result = intersection interval1 interval2 in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
