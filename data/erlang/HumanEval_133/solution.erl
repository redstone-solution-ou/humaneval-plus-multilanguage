-module(solution).
-export([sum_squares/1]).

-doc """
Returns the sum of the squares of the numbers in the list `Numbers`.

Each element is first rounded up to the nearest integer (its ceiling),
and then squared.

Examples:

```
> solution:sum_squares([1, 2, 3]).
14
> solution:sum_squares([1, 4, 9]).
98
> solution:sum_squares([1, 3, 5, 7]).
84
> solution:sum_squares([1.4, 4.2, 0]).
29
> solution:sum_squares([-2.4, 1, 1]).
6
```
""".
-spec sum_squares([number()]) -> non_neg_integer().
sum_squares(Numbers) ->
    lists:sum([square(ceil(N)) || N <- Numbers]).

-spec square(integer()) -> non_neg_integer().
square(N) ->
    N * N.
