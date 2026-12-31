(** [modp n p] is 2{^n} modulo [p], for [n >= 0] and [p >= 1].
    Be aware of numerics: 2{^n} itself may not fit in an [int].

    Examples:
    - [modp 3 5 = 3]
    - [modp 1101 101 = 2]
    - [modp 0 101 = 1]
    - [modp 3 11 = 8]
    - [modp 100 101 = 1] *)
let modp (n : int) (p : int) : int =
  failwith "not implemented"
