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
    erlang:error(not_implemented).
