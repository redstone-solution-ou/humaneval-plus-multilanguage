let close result expected =
  result = expected
  || (Float.is_nan result && Float.is_nan expected)
  || Float.abs (result -. expected) <= 1e-06 +. 1e-7 *. Float.abs expected
     && Float.is_finite result && Float.is_finite expected

let check c a h expected =
  let result = triangle_area a h in
  if not (close result expected) then begin
    Printf.eprintf "case %d: got %.17g, expected %.17g\n" c result expected;
    exit 1
  end
