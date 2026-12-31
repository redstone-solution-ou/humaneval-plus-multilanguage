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
  (* Double the radius until the signs at both ends differ. *)
  let rec bracket r =
    if f (-.r) *. f r > 0. then bracket (2. *. r) else r
  in
  let closer a b = if Float.abs (f b) < Float.abs (f a) then b else a in
  (* Bisect down to adjacent floats, keeping the best point seen so far. *)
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
