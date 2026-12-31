-module(solution).
-export([remove_duplicates/1]).

-doc """
From a list of integers, remove all elements that occur more than once.
Keep the order of the remaining elements the same as in the input.

```
1> solution:remove_duplicates([1, 2, 3, 2, 4]).
[1,3,4]
```
""".
-spec remove_duplicates(Numbers :: [integer()]) -> [integer()].
remove_duplicates(Numbers) ->
    erlang:error(not_implemented).
