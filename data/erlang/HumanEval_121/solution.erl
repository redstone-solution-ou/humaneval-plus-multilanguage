-module(solution).
-export([solution/1]).

-doc """
Returns the sum of all the odd elements of `Numbers` that are in even positions.

`Numbers` is a non-empty list of integers. Positions are counted from 0, so the
first element is in an even position.

## Examples

```erlang
1> solution:solution([5, 8, 7, 1]).
12
2> solution:solution([3, 3, 3, 3, 3]).
9
3> solution:solution([30, 13, 24, 321]).
0
```
""".
-spec solution(Numbers :: [integer(), ...]) -> integer().
solution(Numbers) ->
    sum_even_positions(Numbers, 0).

%% The head of the list is always in an even position.
sum_even_positions([], Sum) ->
    Sum;
sum_even_positions([X], Sum) ->
    Sum + odd_value(X);
sum_even_positions([X, _ | Rest], Sum) ->
    sum_even_positions(Rest, Sum + odd_value(X)).

%% `rem` gives -1 for negative odd integers, so compare with 0.
odd_value(X) when X rem 2 =/= 0 -> X;
odd_value(_) -> 0.
