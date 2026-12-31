-module(solution).
-export([generate_integers/2]).

%% @doc Given two positive integers A and B, return the even digits between
%% A and B (inclusive), in ascending order.
%%
%% For example:
%%
%% 1> solution:generate_integers(2, 8).
%% [2,4,6,8]
%% 2> solution:generate_integers(8, 2).
%% [2,4,6,8]
%% 3> solution:generate_integers(10, 14).
%% []
-spec generate_integers(A :: pos_integer(), B :: pos_integer()) -> [pos_integer()].
generate_integers(A, B) ->
    Low = min(A, B),
    High = max(A, B),
    [D || D <- [2, 4, 6, 8], D >= Low, D =< High].
