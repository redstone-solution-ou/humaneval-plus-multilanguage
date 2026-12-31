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
    erlang:error(not_implemented).
