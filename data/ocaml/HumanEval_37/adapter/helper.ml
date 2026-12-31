let show_float (x : float) : string = Printf.sprintf "%.17g" x

let close (result : float) (expected : float) : bool =
  result = expected
  || Float.abs (result -. expected) <= 1e-06 +. (1e-7 *. Float.abs expected)

let show_list show l = "[" ^ String.concat "; " (List.map show l) ^ "]"

let check c eq show l expected =
  let result = sort_even l in
  if not (List.equal eq result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_list show result) (show_list show expected);
    exit 1
  end
