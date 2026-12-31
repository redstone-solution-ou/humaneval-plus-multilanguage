-module(solution).
-export([get_max_triples/1]).

-doc """
Counts the triples of a generated list whose sum is a multiple of 3.

Given a positive integer `N`, let `A` be the list of `N` integers whose
`I`-th element (1-based, `1 =< I =< N`) is `I * I - I + 1`.

Returns the number of triples `{A_I, A_J, A_K}` of elements of `A` at
positions `I < J < K` such that `A_I + A_J + A_K` is a multiple of 3.

## Example

```
1> solution:get_max_triples(5).
1
```

Here `A = [1, 3, 7, 13, 21]`, and the only valid triple is `{1, 7, 13}`.
""".
-spec get_max_triples(N :: pos_integer()) -> non_neg_integer().
get_max_triples(N) ->
    erlang:error(not_implemented).
