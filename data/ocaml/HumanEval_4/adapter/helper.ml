let close (result : float) (expected : float) : bool =
  Float.equal result expected
  || Float.abs (result -. expected) <= 1e-06 +. (1e-7 *. Float.abs expected)

let check (c : int) (numbers : float list) (expected : float) : unit =
  let result =
    try mean_absolute_deviation numbers
    with e ->
      Printf.eprintf "case %d: raised %s, expected %.17g\n" c
        (Printexc.to_string e) expected;
      exit 1
  in
  if not (close result expected) then begin
    Printf.eprintf "case %d: got %.17g, expected %.17g\n" c result expected;
    exit 1
  end
