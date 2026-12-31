let check c x y expected =
  let result = choose_num x y in
  if result <> expected then begin
    Printf.eprintf "case %d: choose_num %d %d returned %d, expected %d\n"
      c x y result expected;
    exit 1
  end
