-module(solution).
-export([rolling_max/1]).

%% @doc From a given list of integers, generate a list of the rolling maximum
%% element found until the given moment in the sequence.
%%
%% Examples:
%%
%% ```
%% 1> solution:rolling_max([1, 2, 3, 2, 3, 4, 2]).
%% [1,2,3,3,3,4,4]
%% '''
-spec rolling_max(Numbers :: [integer()]) -> [integer()].
rolling_max([]) ->
    [];
rolling_max([First | Rest]) ->
    [First | rolling_max(Rest, First)].

-spec rolling_max([integer()], integer()) -> [integer()].
rolling_max([], _Max) ->
    [];
rolling_max([N | Rest], Max) ->
    NewMax = max(N, Max),
    [NewMax | rolling_max(Rest, NewMax)].
