let close (result : float) (expected : float) : bool =
  Float.equal result expected
  || Float.abs (result -. expected) <= 1e-06 +. (1e-7 *. Float.abs expected)

let check (c : int) (l : float list) (expected : float) : unit =
  let result = max_element l in
  if not (close result expected) then begin
    Printf.eprintf "case %d: got %.17g, expected %.17g\n" c result expected;
    exit 1
  end
