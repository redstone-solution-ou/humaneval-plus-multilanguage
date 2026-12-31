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
    lists:sort([X || X <- Xs, all_digits_odd(X)]).

-spec all_digits_odd(pos_integer()) -> boolean().
all_digits_odd(N) ->
    lists:all(fun(D) -> (D - $0) rem 2 =:= 1 end, integer_to_list(N)).
