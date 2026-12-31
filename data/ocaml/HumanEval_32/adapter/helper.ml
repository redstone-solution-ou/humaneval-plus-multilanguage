let eval_sum (xs : int list) (x : float) : float =
  xs
  |> List.mapi (fun i c -> float_of_int c *. (x ** float_of_int i))
  |> List.fold_left ( +. ) 0.

let check (c : int) (xs : int list) (expected : float) : unit =
  let result = find_zero xs in
  let value = eval_sum xs result in
  let d = 1e-6 *. Float.max 1. (Float.abs result) in
  let lo = eval_sum xs (result -. d) in
  let hi = eval_sum xs (result +. d) in
  let crosses =
    lo = 0. || hi = 0. || (lo < 0. && hi > 0.) || (lo > 0. && hi < 0.)
  in
  if not (Float.abs value <= 1e-4 || crosses) then begin
    Printf.eprintf
      "case %d: got %.17g, where the function is %.17g; expected a zero, for example %.17g\n"
      c result value expected;
    exit 1
  end
