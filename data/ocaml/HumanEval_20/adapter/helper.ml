let close (r : float) (e : float) : bool =
  r = e || Float.abs (r -. e) <= 1e-06 +. 1e-7 *. Float.abs e

let check c (numbers : float list) ((ea, eb) : float * float) : unit =
  let (ra, rb) = find_closest_elements numbers in
  if not (close ra ea && close rb eb) then begin
    Printf.eprintf "case %d: got (%.17g, %.17g), expected (%.17g, %.17g)\n"
      c ra rb ea eb;
    exit 1
  end
