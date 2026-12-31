-module(solution).
-export([intersperse/2]).

-doc """
Inserts the number `Delimiter` between every two consecutive elements of the
list `Numbers`.

## Examples

```erlang
1> solution:intersperse([], 4).
[]
2> solution:intersperse([1, 2, 3], 4).
[1,4,2,4,3]
```
""".
-spec intersperse(Numbers :: [integer()], Delimiter :: integer()) -> [integer()].
intersperse(Numbers, Delimiter) ->
    lists:join(Delimiter, Numbers).
