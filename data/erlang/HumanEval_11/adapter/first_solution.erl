-module(solution).
-export([string_xor/2]).

-doc """
The inputs are two strings `A` and `B` consisting only of the characters
`$0` and `$1`. Performs a binary XOR on these inputs and returns the result,
also as a string.

```erlang
1> solution:string_xor("010", "110").
"100"
```
""".
-spec string_xor(A :: string(), B :: string()) -> string().
string_xor(A, B) ->
    lists:zipwith(fun xor_char/2, A, B, trim).

-spec xor_char(char(), char()) -> char().
xor_char(X, X) -> $0;
xor_char(_, _) -> $1.
