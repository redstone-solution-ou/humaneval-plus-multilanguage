let check c (s : string) (expected : string) =
  let result = decode_shift s in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
