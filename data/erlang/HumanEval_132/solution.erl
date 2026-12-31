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
    %% A subsequence need not be contiguous, so the string has a nested
    %% subsequence exactly when "[[]]" is a subsequence of it: at least two
    %% "]" come after the second "[".
    AfterFirst = after_open(String),
    AfterSecond = after_open(AfterFirst),
    length([C || C <- AfterSecond, C =:= $]]) >= 2.

%% The text after the first opening bracket, or "" when there is none.
-spec after_open(string()) -> string().
after_open([]) -> [];
after_open([$[ | Rest]) -> Rest;
after_open([_ | Rest]) -> after_open(Rest).
