(** [sum_squares lst] transforms the entries of [lst] according to their
    0-based index, and returns the sum of all the resulting entries:

    - an entry whose index is a multiple of 3 is squared;
    - an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
    - every other entry is left unchanged.

    Examples:
    - [sum_squares [1; 2; 3] = 6]
    - [sum_squares [] = 0]
    - [sum_squares [-1; -5; 2; -1; -5] = -126] *)
let sum_squares (lst : int list) : int =
  failwith "not implemented"
