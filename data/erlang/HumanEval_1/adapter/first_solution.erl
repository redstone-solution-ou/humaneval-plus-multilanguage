-module(solution).
-export([separate_paren_groups/1]).

-doc """
Separates the groups of nested parentheses in a string.

`ParenString` contains multiple groups of nested parentheses. Returns the list
of those groups, each as a separate string, in the order of the input.

Separate groups are balanced (each open parenthesis is properly closed) and
not nested within each other. Ignore any spaces in the input string.

## Examples

```erlang
1> solution:separate_paren_groups("( ) (( )) (( )( ))").
["()","(())","(()())"]
```
""".
-spec separate_paren_groups(ParenString :: string()) -> [string()].
separate_paren_groups(ParenString) ->
    separate(ParenString, 0, [], []).

%% Depth is the current nesting depth, Group is the current group (reversed),
%% and Groups holds the finished groups (reversed).
separate([], _Depth, _Group, Groups) ->
    lists:reverse(Groups);
separate([$( | Rest], Depth, Group, Groups) ->
    separate(Rest, Depth + 1, [$( | Group], Groups);
separate([$) | Rest], 1, Group, Groups) ->
    separate(Rest, 0, [], [lists:reverse(Group, ")") | Groups]);
separate([$) | Rest], Depth, Group, Groups) ->
    separate(Rest, Depth - 1, [$) | Group], Groups);
separate([_ | Rest], Depth, Group, Groups) ->
    separate(Rest, Depth, Group, Groups).
