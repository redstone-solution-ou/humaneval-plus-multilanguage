let float_close result expected =
  Float.equal result expected
  || result = expected
  || (Float.is_finite expected
      && Float.abs (result -. expected)
         <= 1e-06 +. (1e-7 *. Float.abs expected))

(* Each value pairs the equality and the printer of one element type. *)
let bools = (Bool.equal, string_of_bool)
let ints = (Int.equal, string_of_int)
let floats = (float_close, Printf.sprintf "%.17g")
let strings = (String.equal, Printf.sprintf "%S")

let check c (equal, show) l expected =
  let result = unique l in
  if not (List.equal equal result expected) then begin
    let show_list xs = "[" ^ String.concat "; " (List.map show xs) ^ "]" in
    Printf.eprintf "case %d: got %s, expected %s\n" c (show_list result)
      (show_list expected);
    exit 1
  end
