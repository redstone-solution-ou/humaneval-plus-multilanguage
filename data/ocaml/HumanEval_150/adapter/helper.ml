let check c n x y expected =
  let result = x_or_y n x y in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: x_or_y (%d) (%d) (%d) returned %d, expected %d\n"
      c n x y result expected;
    exit 1
  end
