let check c (n : int) (expected : int) =
  let result = fibfib n in
  if not (Int.equal result expected) then begin
    Printf.eprintf "case %d: got %d, expected %d\n" c result expected;
    exit 1
  end
