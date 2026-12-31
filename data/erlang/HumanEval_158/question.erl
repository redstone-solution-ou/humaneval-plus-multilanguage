-module(solution).
-export([find_max/1]).

-doc """
Returns the word of `Words` with the maximum number of unique characters.

The list contains different words. If several words have the maximum number
of unique characters, returns the one that comes first in lexicographical
order.

## Examples

```erlang
1> solution:find_max(["name", "of", "string"]).
"string"
2> solution:find_max(["name", "enam", "game"]).
"enam"
3> solution:find_max(["aaaaaaa", "bb", "cc"]).
"aaaaaaa"
```
""".
-spec find_max(Words :: [string()]) -> string().
find_max(Words) ->
    erlang:error(not_implemented).
