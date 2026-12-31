-module(solution).
-export([encrypt/1]).

-doc """
Returns the string `S` encrypted with the alphabet being rotated.

The alphabet is rotated in such a way that the letters shift down by
two multiplied by two places. Only the lowercase letters `a` to `z` are
rotated; every other character is left unchanged.

For example:

```
1> solution:encrypt("hi").
"lm"
2> solution:encrypt("asdfghjkl").
"ewhjklnop"
3> solution:encrypt("gf").
"kj"
4> solution:encrypt("et").
"ix"
```
""".
-spec encrypt(S :: string()) -> string().
encrypt(S) ->
    [rotate(C) || C <- S].

-spec rotate(char()) -> char().
rotate(C) when C >= $a, C =< $z ->
    $a + (C - $a + 2 * 2) rem 26;
rotate(C) ->
    C.
