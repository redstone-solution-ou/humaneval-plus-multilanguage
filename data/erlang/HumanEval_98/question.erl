-module(solution).

-export([count_upper/1]).

-doc """
Given a string `S`, returns the number of uppercase vowels
(`A`, `E`, `I`, `O`, `U`) at even indices. Indices start at 0.

For example:

```erlang
1> solution:count_upper("aBCdEf").
1
2> solution:count_upper("abcdefg").
0
3> solution:count_upper("dBBE").
0
```
""".
-spec count_upper(S :: string()) -> non_neg_integer().
count_upper(S) ->
    erlang:error(not_implemented).
