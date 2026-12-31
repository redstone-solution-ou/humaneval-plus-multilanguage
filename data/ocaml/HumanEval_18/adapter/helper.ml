let check c s sub expected =
  let result = how_many_times s sub in
  if result <> expected then begin
    Printf.eprintf "case %d: how_many_times %S %S returned %d, expected %d\n"
      c s sub result expected;
    exit 1
  end
