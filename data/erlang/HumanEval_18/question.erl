-module(solution).
-export([how_many_times/2]).

-doc """
Find how many times a given substring can be found in the original string.
Count overlapping cases.

```
1> solution:how_many_times("", "a").
0
2> solution:how_many_times("aaa", "a").
3
3> solution:how_many_times("aaaa", "aa").
3
```
""".
-spec how_many_times(String :: string(), Substring :: string()) -> non_neg_integer().
how_many_times(String, Substring) ->
    erlang:error(not_implemented).
