let check (c : int) (s0 : string) (s1 : string) (expected : bool) : unit =
  let result = same_chars s0 s1 in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: same_chars %S %S returned %b, expected %b\n" c s0
      s1 result expected;
    exit 1
  end
