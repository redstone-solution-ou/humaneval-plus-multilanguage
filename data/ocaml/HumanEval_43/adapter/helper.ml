let check c (l : int list) (expected : bool) =
  let result = pairs_sum_to_zero l in
  if result <> expected then begin
    Printf.eprintf "case %d: pairs_sum_to_zero [%s] returned %b, expected %b\n"
      c
      (String.concat "; " (List.map string_of_int l))
      result expected;
    exit 1
  end
