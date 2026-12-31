-module(solution).
-export([min_sub_array_sum/1]).

%% @doc Given a non-empty list of integers `Nums', find the minimum sum of any
%% non-empty sub-array (contiguous sublist) of `Nums'.
%%
%% Examples:
%% ```
%% 1> solution:min_sub_array_sum([2, 3, 4, 1, 2, 4]).
%% 1
%% 2> solution:min_sub_array_sum([-1, -2, -3]).
%% -6
%% '''
-spec min_sub_array_sum(Nums :: [integer(), ...]) -> integer().
min_sub_array_sum(Nums) ->
    [First | Rest] = Nums,
    min_sum(Rest, First, First).

%% Current is the minimum sum of a sub-array that ends at the previous element;
%% Best is the minimum sum seen so far.
-spec min_sum([integer()], integer(), integer()) -> integer().
min_sum([], _Current, Best) ->
    Best;
min_sum([N | Rest], Current, Best) ->
    Next = min(N, Current + N),
    min_sum(Rest, Next, min(Best, Next)).
