-module(solution).
-export([is_nested/1]).

-doc """
Takes a string that contains only square brackets.

Returns `true` if and only if there is a valid subsequence of brackets
where at least one bracket in the subsequence is nested.

Examples:

```
1> solution:is_nested("[[]]").
true
2> solution:is_nested("[]]]]]]][[[[[]").
false
3> solution:is_nested("[][]").
false
4> solution:is_nested("[]").
false
5> solution:is_nested("[[][]]").
true
6> solution:is_nested("[[]][[").
true
```
""".
-spec is_nested(String :: string()) -> boolean().
is_nested(String) ->
    %% A nested valid subsequence exists exactly when "[[]]" is a subsequence.
    is_subsequence("[[]]", String).

-spec is_subsequence(string(), string()) -> boolean().
is_subsequence([], _) ->
    true;
is_subsequence(_, []) ->
    false;
is_subsequence([C | Pattern], [C | Rest]) ->
    is_subsequence(Pattern, Rest);
is_subsequence(Pattern, [_ | Rest]) ->
    is_subsequence(Pattern, Rest).
