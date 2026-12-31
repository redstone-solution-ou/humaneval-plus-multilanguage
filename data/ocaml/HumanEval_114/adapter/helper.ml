let check c (nums : int array) (expected : int) =
  let result = Solution.min_sub_array_sum nums in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
