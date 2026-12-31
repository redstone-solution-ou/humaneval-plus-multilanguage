-module(solution).
-export([filter_by_substring/2]).

-doc """
Filters a list of strings, keeping only the ones that contain the given
substring. The order of the strings is preserved.

## Examples

```erlang
1> solution:filter_by_substring([], "a").
[]
2> solution:filter_by_substring(["abc", "bacd", "cde", "array"], "a").
["abc","bacd","array"]
```
""".
-spec filter_by_substring(Strings :: [string()], Substring :: string()) -> [string()].
filter_by_substring(Strings, Substring) ->
    erlang:error(not_implemented).
