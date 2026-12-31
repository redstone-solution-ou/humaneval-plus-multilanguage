-module(solution).
-export([unique/1]).

-doc """
Returns the unique elements of `List`, sorted in ascending order.

Elements are ordered by the standard term order. Elements that compare equal
with `==` (such as `1` and `1.0`) are duplicates, and only the first of them
in `List` is kept.

```
1> solution:unique([5, 3, 5, 2, 3, 3, 9, 0, 123]).
[0,2,3,5,9,123]
```
""".
-spec unique([T]) -> [T] when T :: term().
unique(List) ->
    erlang:error(not_implemented).
