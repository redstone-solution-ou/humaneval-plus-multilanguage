let check c num expected =
  let result = Solution.even_odd_count num in
  if result <> expected then begin
    let (re, ro) = result and (ee, eo) = expected in
    Printf.eprintf "case %d: got (%d, %d), expected (%d, %d)\n" c re ro ee eo;
    exit 1
  end
