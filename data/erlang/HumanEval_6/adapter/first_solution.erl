-module(solution).
-export([parse_nested_parens/1]).

-doc """
The input to this function is a string that contains multiple groups of nested
parentheses, separated by spaces. For each group, return the deepest level of
nesting of parentheses.

For example, `(()())` has a maximum of two levels of nesting, while `((()))`
has three.

```
1> solution:parse_nested_parens("(()()) ((())) () ((())()())").
[2,3,1,3]
```
""".
-spec parse_nested_parens(ParenString :: string()) -> [non_neg_integer()].
parse_nested_parens(ParenString) ->
    [max_depth(Group, 0, 0) || Group <- string:lexemes(ParenString, " ")].

%% Walks over one group, with the current depth and the deepest level so far.
max_depth([$( | Rest], Depth, Max) ->
    max_depth(Rest, Depth + 1, max(Max, Depth + 1));
max_depth([$) | Rest], Depth, Max) ->
    max_depth(Rest, Depth - 1, Max);
max_depth([], _Depth, Max) ->
    Max.
