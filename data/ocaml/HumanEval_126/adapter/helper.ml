let check c (lst : int list) (expected : bool) =
  let result = is_sorted lst in
  if result <> expected then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
