let close result expected =
  result = expected
  || Float.abs (result -. expected) <= 1e-06 +. (1e-7 *. Float.abs expected)

let show_floats l =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%.17g") l) ^ "]"

let check c n expected =
  let result = Solution.tri n in
  if not (List.compare_lengths result expected = 0
          && List.for_all2 close result expected)
  then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_floats result) (show_floats expected);
    exit 1
  end
