let check c grid capacity expected =
  let result = max_fill grid capacity in
  if result <> expected then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
