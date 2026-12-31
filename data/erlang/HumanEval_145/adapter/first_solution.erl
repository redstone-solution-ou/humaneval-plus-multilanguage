-module(solution).
-export([order_by_points/1]).

-doc """
Sorts the given list of integers in ascending order according to the
sum of their digits.

Note: if there are several items with similar sum of their digits,
order them based on their index in the original list.

For example:

```erlang
1> solution:order_by_points([1, 11, -1, -11, -12]).
[-1,-11,1,-12,11]
2> solution:order_by_points([]).
[]
```
""".
-spec order_by_points(Nums :: [integer()]) -> [integer()].
order_by_points(Nums) ->
    %% lists:keysort/2 is stable, so ties keep their original order.
    Keyed = [{digit_sum(N), N} || N <- Nums],
    [N || {_, N} <- lists:keysort(1, Keyed)].

%% The sum of the decimal digits; the leading digit of a negative
%% number carries the minus sign.
-spec digit_sum(integer()) -> integer().
digit_sum(N) when N < 0 ->
    [First | Rest] = digits(-N),
    lists:sum(Rest) - First;
digit_sum(N) ->
    lists:sum(digits(N)).

-spec digits(non_neg_integer()) -> [0..9].
digits(N) ->
    [D - $0 || D <- integer_to_list(N)].
