let check c class_name extensions expected =
  let result = strongest_extension class_name extensions in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
