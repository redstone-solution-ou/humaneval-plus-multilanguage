(* Modular addition without overflow, for 0 <= a, b < m. *)
let add_mod a b m = if a >= m - b then a - (m - b) else a + b

(* Modular multiplication by repeated doubling, for 0 <= a, b < m. *)
let mul_mod a b m =
  let rec go acc a b =
    if b = 0 then acc
    else
      let acc = if b land 1 = 1 then add_mod acc a m else acc in
      go acc (add_mod a a m) (b lsr 1)
  in
  go 0 a b

let pow_mod base e m =
  let rec go acc base e =
    if e = 0 then acc
    else
      let acc = if e land 1 = 1 then mul_mod acc base m else acc in
      go acc (mul_mod base base m) (e lsr 1)
  in
  go 1 (base mod m) e

(* These bases make the Miller-Rabin test deterministic for 63-bit integers. *)
let bases = [ 2; 3; 5; 7; 11; 13; 17; 19; 23; 29; 31; 37 ]

let is_prime n =
  if n < 2 then false
  else if List.mem n bases then true
  else if List.exists (fun p -> n mod p = 0) bases then false
  else
    let rec split d s = if d land 1 = 0 then split (d lsr 1) (s + 1) else (d, s) in
    let d, s = split (n - 1) 0 in
    let passes a =
      let rec square x i =
        if x = n - 1 then true
        else if i >= s - 1 then false
        else square (mul_mod x x n) (i + 1)
      in
      let x = pow_mod a d n in
      x = 1 || square x 0
    in
    List.for_all passes bases

(** [prime_fib n] is the [n]-th number (counting from 1) that is both a
    Fibonacci number and a prime number.

    You may assume that [n >= 1] and that the result fits in an [int].

    Examples:
    - [prime_fib 1 = 2]
    - [prime_fib 2 = 3]
    - [prime_fib 3 = 5]
    - [prime_fib 4 = 13]
    - [prime_fib 5 = 89] *)
let prime_fib (n : int) : int =
  let rec go a b k =
    if is_prime a then if k <= 1 then a else go b (a + b) (k - 1)
    else go b (a + b) k
  in
  go 1 2 n
