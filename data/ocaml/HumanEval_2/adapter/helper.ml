let close result expected =
  Float.equal result expected
  || Float.abs (result -. expected) <= 1e-06 +. 1e-7 *. Float.abs expected

let check c number expected =
  let result = Solution.truncate_number number in
  if not (close result expected) then begin
    Printf.eprintf "case %d: truncate_number %.17g returned %.17g, expected %.17g\n"
      c number result expected;
    exit 1
  end
