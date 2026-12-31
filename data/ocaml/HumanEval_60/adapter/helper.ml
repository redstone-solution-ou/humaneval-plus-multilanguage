let check c n expected =
  let result = sum_to_n n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: sum_to_n %d returned %d, expected %d\n" c n result expected;
    exit 1
  end
