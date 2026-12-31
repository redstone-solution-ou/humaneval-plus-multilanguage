-module(solution).
-export([longest/1]).

-doc """
Returns the longest string of the list `Strings`.

If several strings have the same greatest length, returns the first of them.
Returns the atom `undefined` if the list is empty.

Each string is a list of Unicode code points, and its length is the number of
its code points (not of bytes or UTF-16 units). The text can be non-ASCII.

Examples:

```
1> solution:longest([]).
undefined
2> solution:longest(["a", "b", "c"]).
"a"
3> solution:longest(["a", "bb", "ccc"]).
"ccc"
```
""".
-spec longest(Strings :: [string()]) -> string() | undefined.
longest(Strings) ->
    case Strings of
        [] -> undefined;
        [First | Rest] -> longest(Rest, First, length(First))
    end.

%% Keeps the best string so far and its length. Only a strictly longer
%% string replaces it, so the first one wins a tie.
longest([], Best, _BestLen) ->
    Best;
longest([String | Rest], Best, BestLen) ->
    case length(String) of
        Len when Len > BestLen -> longest(Rest, String, Len);
        _ -> longest(Rest, Best, BestLen)
    end.
