let check c a b expected =
  let result = Solution.greatest_common_divisor a b in
  if result <> expected then begin
    Printf.eprintf "case %d: greatest_common_divisor %d %d = %d, expected %d\n"
      c a b result expected;
    exit 1
  end
