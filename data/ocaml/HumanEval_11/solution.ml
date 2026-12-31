(** [string_xor a b] is the binary XOR of [a] and [b], two strings that
    consist only of the characters ['0'] and ['1']. The result is also
    returned as a string of ['0'] and ['1'] characters.

    Example:
    - [string_xor "010" "110"] returns ["100"] *)
let string_xor (a : string) (b : string) : string =
  let len = min (String.length a) (String.length b) in
  String.init len (fun i -> if Char.equal a.[i] b.[i] then '0' else '1')
