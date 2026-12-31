(** The FibFib number sequence is a sequence similar to the Fibonacci sequence,
    defined as follows:
    - [fibfib 0 = 0]
    - [fibfib 1 = 0]
    - [fibfib 2 = 1]
    - [fibfib n = fibfib (n - 1) + fibfib (n - 2) + fibfib (n - 3)]

    Write a function to efficiently compute the [n]-th element of the FibFib
    number sequence. You may assume that [n] is non-negative and that the
    result fits in an [int].

    Examples:
    - [fibfib 1 = 0]
    - [fibfib 5 = 4]
    - [fibfib 8 = 24] *)
let fibfib (n : int) : int =
  let rec go a b c k =
    if k <= 0 then a else go b c (a + b + c) (k - 1)
  in
  go 0 0 1 n
