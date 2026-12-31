let check c (arr : int array) (expected : int) =
  let result = smallest_change arr in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
