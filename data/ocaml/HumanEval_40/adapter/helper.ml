let check (c : int) (l : int list) (expected : bool) : unit =
  let result = triples_sum_to_zero l in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
