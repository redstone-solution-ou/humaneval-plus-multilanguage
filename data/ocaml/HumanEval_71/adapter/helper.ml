let close result expected =
  result = expected
  || Float.abs (result -. expected) <= 1e-06 +. (1e-7 *. Float.abs expected)

let check c x y z expected =
  let result : float = triangle_area x y z in
  if not (close result expected) then begin
    Printf.eprintf "case %d: got %.17g, expected %.17g\n" c result expected;
    exit 1
  end
