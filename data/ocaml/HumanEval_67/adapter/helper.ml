let check c s n expected =
  let result = fruit_distribution s n in
  if result <> expected then begin
    Printf.eprintf "case %d: fruit_distribution %S %d returned %d, expected %d\n"
      c s n result expected;
    exit 1
  end
