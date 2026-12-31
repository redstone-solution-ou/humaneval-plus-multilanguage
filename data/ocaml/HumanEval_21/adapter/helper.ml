let close result expected =
  Float.equal result expected
  || Float.abs (result -. expected) <= 1e-06 +. 1e-7 *. Float.abs expected

let show_floats xs =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%.17g") xs) ^ "]"

let check c numbers expected =
  let result =
    try rescale_to_unit numbers
    with e ->
      Printf.eprintf "case %d: raised %s, expected %s\n" c
        (Printexc.to_string e) (show_floats expected);
      exit 1
  in
  if not (List.compare_lengths result expected = 0
          && List.for_all2 close result expected)
  then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_floats result) (show_floats expected);
    exit 1
  end
