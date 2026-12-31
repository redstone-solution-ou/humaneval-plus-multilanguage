let check c n expected =
  let result = special_factorial n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: special_factorial %d returned %d, expected %d\n"
      c n result expected;
    exit 1
  end
