let check c brackets expected =
  let result = correct_bracketing brackets in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
