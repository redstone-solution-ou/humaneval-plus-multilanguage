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
    %% I * I - I + 1 is 0 modulo 3 when I rem 3 =:= 2, and 1 modulo 3 otherwise.
    %% A sum is a multiple of 3 only when the three residues are equal.
    Zeros = (N + 1) div 3,
    Ones = N - Zeros,
    choose3(Zeros) + choose3(Ones).

%% The number of ways to choose 3 elements out of M.
-spec choose3(non_neg_integer()) -> non_neg_integer().
choose3(M) ->
    M * (M - 1) * (M - 2) div 6.
