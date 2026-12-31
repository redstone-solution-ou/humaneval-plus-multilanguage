(** The Brazilian factorial is defined as:
    [brazilian_factorial n = n! * (n-1)! * (n-2)! * ... * 1!]
    where [n > 0].

    [special_factorial n] is the Brazilian factorial of the integer [n].
    You may assume that [n > 0] and that the result fits in an [int].

    For example:
    - [special_factorial 4 = 288] *)
let special_factorial (n : int) : int =
  let rec go i fact acc =
    if i > n then acc
    else
      let fact = fact * i in
      go (i + 1) fact (acc * fact)
  in
  go 1 1 1
