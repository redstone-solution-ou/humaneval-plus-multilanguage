(** [change_base x base] converts the non-negative number [x] to the numerical
    base [base], and returns the string representation of the result.
    Base numbers are less than 10.

    Examples:
    - [change_base 8 3 = "22"]
    - [change_base 8 2 = "1000"]
    - [change_base 7 2 = "111"] *)
let change_base (x : int) (base : int) : string =
  let rec digits n acc =
    if n = 0 then acc
    else digits (n / base) (string_of_int (n mod base) :: acc)
  in
  if x = 0 then "0" else String.concat "" (digits x [])
