-module(solution).
-export([filter_by_prefix/2]).

-doc """
Filters a list of strings, keeping only the ones that start with the given
prefix. The kept strings stay in their original order.

A string is a list of Unicode code points. A character is one code point, not
a byte, a UTF-16 unit or a grapheme cluster, and prefixes are compared code
point by code point.

Examples:

```
1> solution:filter_by_prefix([], "a").
[]
2> solution:filter_by_prefix(["abc", "bcd", "cde", "array"], "a").
["abc","array"]
```
""".
-spec filter_by_prefix(Strings :: [string()], Prefix :: string()) -> [string()].
filter_by_prefix(Strings, Prefix) ->
    [S || S <- Strings, lists:prefix(Prefix, S)].
