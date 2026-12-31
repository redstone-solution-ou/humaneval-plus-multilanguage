-module(solution).
-export([triples_sum_to_zero/1]).

-doc """
Takes a list of integers and returns `true` if there are three distinct
elements in the list (elements at three different positions) that sum to
zero, and `false` otherwise.

Examples:

```
1> solution:triples_sum_to_zero([1, 3, 5, 0]).
false
2> solution:triples_sum_to_zero([1, 3, -2, 1]).
true
3> solution:triples_sum_to_zero([1, 2, 3, 7]).
false
4> solution:triples_sum_to_zero([2, 4, -5, 3, 9, 7]).
true
5> solution:triples_sum_to_zero([1]).
false
```
""".
-spec triples_sum_to_zero(Numbers :: [integer()]) -> boolean().
triples_sum_to_zero(Numbers) ->
    has_triple(Numbers).

%% True if three elements at different positions sum to zero.
has_triple([]) ->
    false;
has_triple([A | Rest]) ->
    has_pair(Rest, -A) orelse has_triple(Rest).

%% True if two elements at different positions sum to Target.
has_pair([], _Target) ->
    false;
has_pair([B | Rest], Target) ->
    lists:member(Target - B, Rest) orelse has_pair(Rest, Target).
