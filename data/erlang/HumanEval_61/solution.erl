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
    balanced(Brackets, 0).

%% Depth is the number of opening brackets that are not closed yet.
-spec balanced(string(), non_neg_integer()) -> boolean().
balanced([], Depth) ->
    Depth =:= 0;
balanced([$( | Rest], Depth) ->
    balanced(Rest, Depth + 1);
balanced([$) | _Rest], 0) ->
    false;
balanced([$) | Rest], Depth) ->
    balanced(Rest, Depth - 1);
balanced([_Other | Rest], Depth) ->
    balanced(Rest, Depth).
