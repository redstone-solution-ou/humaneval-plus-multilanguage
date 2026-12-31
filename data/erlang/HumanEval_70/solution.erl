-module(solution).
-export([strange_sort_list/1]).

%% @doc Returns the integers of `List' in strange order.
%%
%% Strange sorting starts with the minimum value, then takes the maximum
%% of the remaining integers, then the minimum of the remaining ones,
%% and so on.
%%
%% Examples:
%%
%% ```
%% 1> solution:strange_sort_list([1, 2, 3, 4]).
%% [1,4,2,3]
%% 2> solution:strange_sort_list([5, 5, 5, 5]).
%% [5,5,5,5]
%% 3> solution:strange_sort_list([]).
%% []
%% '''
-spec strange_sort_list(List :: [integer()]) -> [integer()].
strange_sort_list(List) ->
    Ascending = lists:sort(List),
    alternate(Ascending, lists:reverse(Ascending), length(List)).

%% Takes N items in total, alternately from the heads of the two lists.
alternate(_, _, 0) ->
    [];
alternate([X | Rest], Other, N) ->
    [X | alternate(Other, Rest, N - 1)].
