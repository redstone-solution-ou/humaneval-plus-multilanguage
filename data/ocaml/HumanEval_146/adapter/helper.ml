let check c (nums : int list) (expected : int) =
  let result = special_filter nums in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
