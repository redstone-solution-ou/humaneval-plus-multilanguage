let check (c : int) (arr : int list) (expected : bool) : unit =
  let result = move_one_ball arr in
  if not (Bool.equal result expected) then begin
    Printf.eprintf "case %d: got %b, expected %b\n" c result expected;
    exit 1
  end
