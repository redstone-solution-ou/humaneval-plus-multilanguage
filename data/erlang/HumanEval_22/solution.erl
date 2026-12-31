-module(solution).
-export([filter_integers/1]).

-doc """
Filters the given list of arbitrary Erlang terms, keeping only the integers,
in their original order.

Only the top-level elements are considered: integers inside nested terms are
not extracted.

## Examples

```erlang
1> solution:filter_integers(["a", 3.14, 5]).
[5]
2> solution:filter_integers([1, 2, 3, "abc", #{}, []]).
[1,2,3]
```
""".
-spec filter_integers(Values :: [term()]) -> [integer()].
filter_integers(Values) ->
    [V || V <- Values, is_integer(V)].
