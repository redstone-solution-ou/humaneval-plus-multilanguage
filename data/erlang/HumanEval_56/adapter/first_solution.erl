-module(solution).
-export([correct_bracketing/1]).

%% @doc Brackets is a string of "<" and ">".
%% Returns true if every opening bracket has a corresponding closing bracket,
%% and false otherwise.
%%
%% Examples:
%%
%% 1> solution:correct_bracketing("<").
%% false
%% 2> solution:correct_bracketing("<>").
%% true
%% 3> solution:correct_bracketing("<<><>>").
%% true
%% 4> solution:correct_bracketing("><<>").
%% false
-spec correct_bracketing(Brackets :: string()) -> boolean().
correct_bracketing(Brackets) ->
    correct_bracketing(Brackets, 0).

%% Depth is the number of brackets that are currently open.
correct_bracketing([], Depth) ->
    Depth =:= 0;
correct_bracketing([$< | Rest], Depth) ->
    correct_bracketing(Rest, Depth + 1);
correct_bracketing([$> | _Rest], 0) ->
    false;
correct_bracketing([$> | Rest], Depth) ->
    correct_bracketing(Rest, Depth - 1).
