-module(solution).
-export([closest_integer/1]).

%% @doc Takes a string that represents a number and returns the closest
%% integer to it. If the number is equidistant from two integers, round it
%% away from zero.
%%
%% Examples:
%%
%% ```
%% 1> solution:closest_integer("10").
%% 10
%% 2> solution:closest_integer("15.3").
%% 15
%% '''
%%
%% Note:
%% Rounding away from zero means that if the given number is equidistant
%% from two integers, the one to return is the one that is the farthest
%% from zero. For example, `closest_integer("14.5")' returns `15' and
%% `closest_integer("-14.5")' returns `-15'.
-spec closest_integer(Value :: string()) -> integer().
closest_integer(Value) ->
    erlang:error(not_implemented).
