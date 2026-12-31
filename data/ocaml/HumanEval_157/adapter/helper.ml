let check c x y z (expected : bool) =
  let result = right_angle_triangle x y z in
  if result <> expected then begin
    Printf.eprintf "case %d: got %B, expected %B\n" c result expected;
    exit 1
  end
