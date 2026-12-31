(** [hex_key num] is the number of hexadecimal digits of [num] that are primes
    (a prime is a natural number greater than 1 that is not a product of two
    smaller natural numbers).

    Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
    Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
    So the digits to count are: 2, 3, 5, 7, B (= decimal 11) and
    D (= decimal 13).

    You may assume that [num] is always a correct hexadecimal number or the
    empty string, and that the symbols A, B, C, D, E, F are always uppercase.

    Examples:
    - [hex_key "AB" = 1]
    - [hex_key "1077E" = 2]
    - [hex_key "ABED1A33" = 4]
    - [hex_key "123456789ABCDEF0" = 6]
    - [hex_key "2020" = 2] *)
let hex_key (num : string) : int =
  String.fold_left
    (fun count digit ->
      match digit with
      | '2' | '3' | '5' | '7' | 'B' | 'D' -> count + 1
      | _ -> count)
    0 num
