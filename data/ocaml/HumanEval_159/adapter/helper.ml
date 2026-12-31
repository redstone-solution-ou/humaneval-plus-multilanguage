let check c number need remaining ((expected_total, expected_left) : int * int) =
  let total, left = eat number need remaining in
  if total <> expected_total || left <> expected_left then begin
    Printf.eprintf "case %d: got (%d, %d), expected (%d, %d)\n"
      c total left expected_total expected_left;
    exit 1
  end
