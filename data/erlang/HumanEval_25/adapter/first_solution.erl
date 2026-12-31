-module(solution).
-export([factorize/1]).

-doc """
Returns the list of prime factors of the integer `N`, in order from smallest
to largest.

Each factor is listed as many times as it appears in the factorization, so
`N` is equal to the product of all the factors in the list.

## Examples

```erlang
1> solution:factorize(8).
[2,2,2]
2> solution:factorize(25).
[5,5]
3> solution:factorize(70).
[2,5,7]
```
""".
-spec factorize(N :: pos_integer()) -> [pos_integer()].
factorize(N) ->
    factorize(N, 2, []).

%% Trial division: Acc holds the factors found so far, largest first.
factorize(1, _Divisor, Acc) ->
    lists:reverse(Acc);
factorize(N, Divisor, Acc) when Divisor * Divisor > N ->
    lists:reverse([N | Acc]);
factorize(N, Divisor, Acc) when N rem Divisor =:= 0 ->
    factorize(N div Divisor, Divisor, [Divisor | Acc]);
factorize(N, Divisor, Acc) ->
    factorize(N, next_divisor(Divisor), Acc).

next_divisor(2) -> 3;
next_divisor(Divisor) -> Divisor + 2.
