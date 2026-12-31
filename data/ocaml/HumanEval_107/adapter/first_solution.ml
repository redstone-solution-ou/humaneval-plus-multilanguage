let is_palindrome (n : int) : bool =
  let rec reverse acc m =
    if m = 0 then acc else reverse ((acc * 10) + (m mod 10)) (m / 10)
  in
  reverse 0 n = n

(** [even_odd_palindrome n] is the pair [(even, odd)] of the number of even and
    the number of odd integer palindromes in the range from [1] to [n],
    inclusive.

    Example 1: [even_odd_palindrome 3 = (1, 2)].
    The integer palindromes are 1, 2, 3. One of them is even, and two of them
    are odd.

    Example 2: [even_odd_palindrome 12 = (4, 6)].
    The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
    even, and six of them are odd.

    Notes:
    - [1 <= n <= 1000]
    - The first component is the number of even palindromes, and the second one
      is the number of odd palindromes. *)
let even_odd_palindrome (n : int) : int * int =
  let rec count i even odd =
    if i > n then (even, odd)
    else if not (is_palindrome i) then count (i + 1) even odd
    else if i mod 2 = 0 then count (i + 1) (even + 1) odd
    else count (i + 1) even (odd + 1)
  in
  count 1 0 0
