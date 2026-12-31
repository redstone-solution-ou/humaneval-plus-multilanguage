let check c n expected =
  let result = largest_divisor n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: largest_divisor %d returned %d, expected %d\n"
      c n result expected;
    exit 1
  end
