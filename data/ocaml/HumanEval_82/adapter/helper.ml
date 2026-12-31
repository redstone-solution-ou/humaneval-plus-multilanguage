let check (c : int) (s : string) (expected : bool) : unit =
  let result = prime_length s in
  if result <> expected then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
