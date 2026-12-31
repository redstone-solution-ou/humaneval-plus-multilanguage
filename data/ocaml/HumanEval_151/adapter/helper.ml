let check c (numbers : number list) (expected : int) =
  let result = double_the_difference numbers in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
