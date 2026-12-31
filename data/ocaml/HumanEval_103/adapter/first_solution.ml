(* Binary digits of a non-negative integer, without a prefix. *)
let binary_digits k =
  let rec go k acc =
    let acc = string_of_int (k land 1) :: acc in
    if k < 2 then String.concat "" acc else go (k lsr 1) acc
  in
  go k []

(** [rounded_avg n m] is the average of the integers from [n] through [m]
    (including [n] and [m]), rounded to the nearest integer and converted to
    a binary string with the prefix ["0b"]. An average that is exactly halfway
    between two integers is rounded to the even one.

    [n] and [m] are positive. The result is [None] if [n] is greater than [m].

    Examples:
    - [rounded_avg 1 5 = Some "0b11"]
    - [rounded_avg 7 5 = None]
    - [rounded_avg 10 20 = Some "0b1111"]
    - [rounded_avg 20 33 = Some "0b11010"] *)
let rounded_avg (n : int) (m : int) : string option =
  if n > m then None
  else
    (* The average of consecutive integers is the midpoint of the ends. *)
    let sum = n + m in
    let half = sum / 2 in
    let rounded =
      if sum land 1 = 1 && half land 1 = 1 then half + 1 else half
    in
    Some ("0b" ^ binary_digits rounded)
