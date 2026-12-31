let close (result : float) (expected : float) : bool =
  Float.abs (result -. expected) <= 1e-06 +. 1e-7 *. Float.abs expected

let show (xs : float list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%.17g") xs) ^ "]"

let check (c : int) (xs : float list) (expected : float list) : unit =
  let result = derivative xs in
  let ok =
    List.compare_lengths result expected = 0
    && List.for_all2 close result expected
  in
  if not ok then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show result)
      (show expected);
    exit 1
  end
