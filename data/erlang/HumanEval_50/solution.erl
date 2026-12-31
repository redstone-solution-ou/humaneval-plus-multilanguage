-module(solution).
-export([encode_shift/1, decode_shift/1]).

-doc """
Returns the encoded string, made by shifting every character by 5 in the
alphabet.
""".
-spec encode_shift(S :: string()) -> string().
encode_shift(S) ->
    [mod(Ch + 5 - $a, 26) + $a || Ch <- S].

%% Modulo with a result that is never negative (for B > 0).
-spec mod(integer(), pos_integer()) -> non_neg_integer().
mod(A, B) ->
    ((A rem B) + B) rem B.

-doc """
Takes as input a string encoded with `encode_shift/1`. Returns the decoded
string.

A string is a list of Unicode code points, and each character is one code
point (not a byte or a UTF-16 unit). The input can hold characters outside
of `a..z`, including non-ASCII text. They are shifted back by 5 with the same
arithmetic as in `encode_shift/1` (the offset from `$a`, modulo 26, never
negative), so every character of the result is in `a..z`.
""".
-spec decode_shift(S :: string()) -> string().
decode_shift(S) ->
    [mod(Ch - 5 - $a, 26) + $a || Ch <- S].
