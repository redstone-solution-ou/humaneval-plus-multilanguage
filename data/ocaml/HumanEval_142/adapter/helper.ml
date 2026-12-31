let check c (lst : int list) (expected : int) =
  let result = sum_squares lst in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
