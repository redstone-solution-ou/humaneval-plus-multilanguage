let check c s expected =
  let result = digit_sum s in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
