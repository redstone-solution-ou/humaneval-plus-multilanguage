-module(solution).
-export([below_zero/1]).

%% @doc You're given a list of deposit and withdrawal operations on a bank
%% account that starts with a zero balance. Your task is to detect if at any
%% point the balance of the account falls below zero, and at that point the
%% function should return `true'. Otherwise it should return `false'.
%%
%% Examples:
%% ```
%% 1> solution:below_zero([1, 2, 3]).
%% false
%% 2> solution:below_zero([1, 2, -4, 5]).
%% true
%% '''
-spec below_zero(Operations :: [integer()]) -> boolean().
below_zero(Operations) ->
    below_zero(Operations, 0).

below_zero(_Operations, Balance) when Balance < 0 ->
    true;
below_zero([], _Balance) ->
    false;
below_zero([Operation | Rest], Balance) ->
    below_zero(Rest, Balance + Operation).
