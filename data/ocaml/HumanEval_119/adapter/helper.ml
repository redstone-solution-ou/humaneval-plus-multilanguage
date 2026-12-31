let check c (pair : string * string) (expected : string) =
  let result = match_parens pair in
  if not (String.equal result expected) then begin
    Printf.eprintf "case %d: got %S, expected %S\n" c result expected;
    exit 1
  end
