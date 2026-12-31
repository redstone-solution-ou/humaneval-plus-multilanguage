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
    [S || S <- Strings, contains(S, Substring)].

%% Compares code points, so a match may start or end inside a grapheme cluster.
-spec contains(string(), string()) -> boolean().
contains([], Substring) ->
    Substring =:= [];
contains([_ | Rest] = String, Substring) ->
    lists:prefix(Substring, String) orelse contains(Rest, Substring).
