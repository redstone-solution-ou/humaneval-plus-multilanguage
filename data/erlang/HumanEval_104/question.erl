-module(solution).
-export([unique_digits/1]).

-doc """
Given a list of positive integers `Xs`, returns a sorted list of all
elements that do not have any even digit.

Note: the returned list is sorted in increasing order.

For example:

```erlang
1> solution:unique_digits([15, 33, 1422, 1]).
[1,15,33]
2> solution:unique_digits([152, 323, 1422, 10]).
[]
```
""".
-spec unique_digits(Xs :: [pos_integer()]) -> [pos_integer()].
unique_digits(Xs) ->
    erlang:error(not_implemented).
