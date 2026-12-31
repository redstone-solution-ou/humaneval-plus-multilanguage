-module(solution).
-export([digit_sum/1]).

-doc """
Returns the sum of the ASCII codes of the uppercase characters in `S`.
All other characters are ignored.

Examples:

```
1> solution:digit_sum("").
0
2> solution:digit_sum("abAB").
131
3> solution:digit_sum("abcCd").
67
4> solution:digit_sum("helloE").
69
5> solution:digit_sum("woArBld").
131
6> solution:digit_sum("aAaaaXa").
153
```
""".
-spec digit_sum(string()) -> non_neg_integer().
digit_sum(S) ->
    lists:sum([C || C <- S, C >= $A, C =< $Z]).
