-module(solution).
-export([correct_bracketing/1]).

%% @doc Brackets is a string of "(" and ")".
%% Returns `true' if every opening bracket has a corresponding closing
%% bracket, and `false' otherwise.
%%
%% Examples:
%%
%% 1> solution:correct_bracketing("(").
%% false
%% 2> solution:correct_bracketing("()").
%% true
%% 3> solution:correct_bracketing("(()())").
%% true
%% 4> solution:correct_bracketing(")(()").
%% false
-spec correct_bracketing(Brackets :: string()) -> boolean().
correct_bracketing(Brackets) ->
    erlang:error(not_implemented).
