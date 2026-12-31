(** [make_palindrome s] is the shortest palindrome that begins with [s].

    The string [s] is encoded in UTF-8, and its characters are Unicode code
    points: a palindrome reads the same in both directions, character by
    character.

    The idea of the algorithm is simple:
    - Find the longest suffix of [s] that is a palindrome.
    - Append to [s] the reverse of the prefix that comes before this suffix.

    Examples:
    - [make_palindrome ""] is [""]
    - [make_palindrome "cat"] is ["catac"]
    - [make_palindrome "cata"] is ["catac"] *)
let make_palindrome (s : string) : string =
  failwith "not implemented"
