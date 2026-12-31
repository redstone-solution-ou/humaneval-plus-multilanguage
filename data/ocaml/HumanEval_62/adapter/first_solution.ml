(** [derivative xs] is the derivative of the polynomial whose coefficients
    are [xs], in the same form.

    The coefficients are listed from the constant term upwards: the list
    [[a0; a1; a2; ...]] represents [a0 + a1 * x + a2 * x^2 + ...].

    Examples:
    {[
      derivative [3.; 1.; 2.; 4.; 5.] = [1.; 4.; 12.; 20.]
      derivative [1.; 2.; 3.] = [2.; 6.]
    ]} *)
let derivative (xs : float list) : float list =
  match xs with
  | [] -> []
  | _ :: rest -> List.mapi (fun i a -> float_of_int (i + 1) *. a) rest
