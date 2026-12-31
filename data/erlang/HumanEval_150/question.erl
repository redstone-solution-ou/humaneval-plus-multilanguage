-module(solution).
-export([x_or_y/3]).

%% @doc Returns the value of `X' if `N' is a prime number, and the value of
%% `Y' otherwise.
%%
%% Examples:
%%
%% ```
%% 1> solution:x_or_y(7, 34, 12).
%% 34
%% 2> solution:x_or_y(15, 8, 5).
%% 5
%% '''
-spec x_or_y(N :: integer(), X :: integer(), Y :: integer()) -> integer().
x_or_y(N, X, Y) ->
    erlang:error(not_implemented).
