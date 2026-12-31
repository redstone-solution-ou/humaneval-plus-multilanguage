let close (r : float) (e : float) : bool =
  r = e || Float.abs (r -. e) <= 1e-06 +. 1e-7 *. Float.abs e

let show (l : float list) : string =
  "[" ^ String.concat "; " (List.map (Printf.sprintf "%.17g") l) ^ "]"

let check c (l : float list) (expected : float list) =
  let result = get_positive l in
  if not (List.length result = List.length expected
          && List.for_all2 close result expected)
  then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c (show result) (show expected);
    exit 1
  end
