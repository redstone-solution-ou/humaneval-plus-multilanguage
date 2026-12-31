-module(solution).
-export([has_close_elements/2]).

%% @doc Checks whether any two numbers in the list `Numbers' are closer to
%% each other than the given `Threshold'.
%%
%% Examples:
%%
%% ```
%% 1> solution:has_close_elements([1.0, 2.0, 3.0], 0.5).
%% false
%% 2> solution:has_close_elements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3).
%% true
%% '''
-spec has_close_elements(Numbers :: [float()], Threshold :: float()) -> boolean().
has_close_elements(Numbers, Threshold) ->
    any_adjacent_close(lists:sort(Numbers), Threshold).

%% In a sorted list, the closest two numbers are always adjacent.
-spec any_adjacent_close([float()], float()) -> boolean().
any_adjacent_close([A, B | _], Threshold) when B - A < Threshold ->
    true;
any_adjacent_close([_ | Rest], Threshold) ->
    any_adjacent_close(Rest, Threshold);
any_adjacent_close([], _Threshold) ->
    false.
