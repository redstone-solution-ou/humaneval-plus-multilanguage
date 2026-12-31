let check c (n : int) (expected : bool) =
  let result = is_equal_to_sum_even n in
  if result <> expected then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
