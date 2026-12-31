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
    erlang:error(not_implemented).
