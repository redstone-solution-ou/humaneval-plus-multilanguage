let show_real (r : real) : string =
  match r with
  | Int n -> Printf.sprintf "Int (%d)" n
  | Float x -> Printf.sprintf "Float (%.17g)" x
  | String s -> Printf.sprintf "String %S" s

let show_result (r : real option) : string =
  match r with
  | None -> "None"
  | Some v -> Printf.sprintf "Some (%s)" (show_real v)

let close (r : float) (e : float) : bool =
  r = e
  || (Float.is_nan r && Float.is_nan e)
  || Float.abs (r -. e) <= 1e-06 +. 1e-7 *. Float.abs e

let same (result : real option) (expected : real option) : bool =
  match result, expected with
  | None, None -> true
  | Some (Int r), Some (Int e) -> Int.equal r e
  | Some (Float r), Some (Float e) -> close r e
  | Some (String r), Some (String e) -> String.equal r e
  | _ -> false

let check c (a : real) (b : real) (expected : real option) =
  let result = compare_one a b in
  if not (same result expected) then begin
    Printf.eprintf "case %d: got %s, expected %s\n" c
      (show_result result) (show_result expected);
    exit 1
  end
