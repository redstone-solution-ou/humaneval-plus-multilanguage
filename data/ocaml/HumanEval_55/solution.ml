(** [fib n] is the [n]-th Fibonacci number, for [n >= 0], where [fib 0 = 0]
    and [fib 1 = 1].

    Examples:
    - [fib 10 = 55]
    - [fib 1 = 1]
    - [fib 8 = 21] *)
let fib (n : int) : int =
  let rec go a b k = if k <= 0 then a else go b (a + b) (k - 1) in
  go 0 1 n
