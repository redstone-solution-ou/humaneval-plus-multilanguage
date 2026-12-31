-module(solution).
-export([add_elements/2]).

-doc """
Given a non-empty list of integers `Arr` and an integer `K`, returns the sum
of the elements with at most two digits from the first `K` elements of `Arr`.
The minus sign of a negative integer does not count as a digit.

Example:

```
1> solution:add_elements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4).
24  % sum of 21 + 3
```

Constraints:

1. `1 =< length(Arr) =< 100`
2. `1 =< K =< length(Arr)`
""".
-spec add_elements(Arr :: [integer()], K :: pos_integer()) -> integer().
add_elements(Arr, K) ->
    lists:sum([X || X <- lists:sublist(Arr, K), abs(X) =< 99]).
