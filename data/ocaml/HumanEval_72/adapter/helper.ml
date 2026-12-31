let check c (q : int list) (w : int) (expected : bool) =
  let result = will_it_fly q w in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
