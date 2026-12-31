-module(solution).
-export([match_parens/1]).

-doc """
You are given a list of two strings, both of which consist of open
parentheses `$(` or close parentheses `$)` only.

Your job is to check whether it is possible to concatenate the two strings
in some order so that the resulting string is good.

A string S is considered to be good if and only if all parentheses in S
are balanced. For example, the string `"(())()"` is good, while the string
`"())"` is not.

Returns `"Yes"` if there is a way to make a good string, and `"No"`
otherwise.

Examples:

```
1> solution:match_parens(["()(", ")"]).
"Yes"
2> solution:match_parens([")", ")"]).
"No"
```
""".
-spec match_parens(Strings :: [string()]) -> string().
match_parens([S1, S2]) ->
    erlang:error(not_implemented).
