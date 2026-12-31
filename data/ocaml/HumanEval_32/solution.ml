(** [poly xs x] evaluates the polynomial with coefficients [xs] at the point
    [x]. With [xs = [c0; c1; c2; ...; cn]], it returns
    [c0 + c1 * x + c2 * x^2 + ... + cn * x^n]. *)
let poly (xs : int list) (x : float) : float =
  xs
  |> List.mapi (fun i c -> float_of_int c *. (x ** float_of_int i))
  |> List.fold_left ( +. ) 0.

(** [find_zero xs] finds a zero of the polynomial with coefficients [xs], that
    is, a point [x] such that [poly xs x = 0.] (up to a small numerical error).

    It returns only one zero, even if there are many. Moreover, [xs] always has
    an even number of coefficients and a non-zero leading (last) coefficient,
    as this guarantees that a solution exists.

    Examples (results rounded to 2 decimals):
    - [find_zero [1; 2]] is [-0.5], for f(x) = 1 + 2x
    - [find_zero [-6; 11; -6; 1]] is [1.0], for
      f(x) = (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3 *)
let find_zero (xs : int list) : float =
  let f = poly xs in
  (* The size of the error at [x]: infinite when the value is not a number. *)
  let err x =
    let v = Float.abs (f x) in
    if Float.is_nan v then infinity else v
  in
  let closer a b = if err b < err a then b else a in
  let good x = err x <= 1e-9 in
  (* Newton's method from [x0], keeping the best point seen so far. *)
  let df = poly (List.tl (List.mapi (fun i c -> i * c) xs)) in
  let newton x0 =
    let rec go x best n =
      if err x = infinity then best
      else
        let best = closer best x in
        let d = df x in
        if n = 0 || f x = 0. || d = 0. || Float.is_nan d then best
        else go (x -. (f x /. d)) best (n - 1)
    in
    go x0 x0 1000
  in
  (* Bisection: double the radius until the signs at both ends differ, then
     halve the interval down to adjacent floats. *)
  let bisection () =
    let rec bracket r =
      if r < 1e30 && f (-.r) *. f r > 0. then bracket (2. *. r) else r
    in
    let rec bisect lo hi best =
      let mid = (lo +. hi) /. 2. in
      if f best = 0. || mid <= lo || mid >= hi then best
      else
        let best = closer best mid in
        if f mid *. f lo > 0. then bisect mid hi best
        else bisect lo mid best
    in
    let r = bracket 1. in
    bisect (-.r) r (closer (-.r) r)
  in
  let starts = [0.; 1.; -1.; 0.5; -0.5; 2.; -2.; 10.; -10.; 100.; -100.] in
  let best =
    List.fold_left
      (fun best x0 -> if good best then best else closer best (newton x0))
      0. starts
  in
  if good best then best else closer best (bisection ())
