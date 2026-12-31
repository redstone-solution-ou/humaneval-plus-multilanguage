-module(solution).
-export([exchange/2]).

-doc """
Determines whether it is possible to exchange elements between two lists of
integers so that `Lst1` becomes a list of only even numbers.

There is no limit on the number of elements exchanged between `Lst1` and
`Lst2`.

Returns `"YES"` if some exchange of elements between `Lst1` and `Lst2` makes
all the elements of `Lst1` even. Otherwise, returns `"NO"`.

Both input lists are assumed to be non-empty.

Examples:

```
1> solution:exchange([1, 2, 3, 4], [1, 2, 3, 4]).
"YES"
2> solution:exchange([1, 2, 3, 4], [1, 5, 3, 4]).
"NO"
```
""".
-spec exchange(Lst1 :: [integer()], Lst2 :: [integer()]) -> string().
exchange(Lst1, Lst2) ->
    erlang:error(not_implemented).
