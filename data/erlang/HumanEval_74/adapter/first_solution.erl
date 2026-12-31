-module(solution).
-export([total_match/2]).

-doc """
Takes two lists of strings and returns the list whose strings have the
smaller total number of characters.

If the two lists have the same total number of characters, returns the
first list.

A string is a list of Unicode code points, and a character is one code point
(not a byte, a UTF-16 unit or a grapheme cluster).

Examples:

```
1> solution:total_match([], []).
[]
2> solution:total_match(["hi", "admin"], ["hI", "Hi"]).
["hI","Hi"]
3> solution:total_match(["hi", "admin"], ["hi", "hi", "admin", "project"]).
["hi","admin"]
4> solution:total_match(["hi", "admin"], ["hI", "hi", "hi"]).
["hI","hi","hi"]
5> solution:total_match(["4"], ["1", "2", "3", "4", "5"]).
["4"]
```
""".
-spec total_match(Lst1 :: [string()], Lst2 :: [string()]) -> [string()].
total_match(Lst1, Lst2) ->
    case total_chars(Lst1) =< total_chars(Lst2) of
        true -> Lst1;
        false -> Lst2
    end.

-spec total_chars([string()]) -> non_neg_integer().
total_chars(Strings) ->
    lists:sum([length(S) || S <- Strings]).
