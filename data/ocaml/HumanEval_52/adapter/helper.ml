let check c (l : float list) (t : float) (expected : bool) : unit =
  let result = below_threshold l t in
  if result <> expected then begin
    Printf.eprintf "case %d: below_threshold returned %b, expected %b\n" c
      result expected;
    exit 1
  end
