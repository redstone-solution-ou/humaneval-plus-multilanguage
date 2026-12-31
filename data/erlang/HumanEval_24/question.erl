-module(solution).
-export([largest_divisor/1]).

%% @doc For a given number N (N >= 2), find the largest number that divides
%% N evenly, smaller than N.
%%
%% Examples:
%%
%% ```
%% 1> solution:largest_divisor(15).
%% 5
%% '''
-spec largest_divisor(N :: pos_integer()) -> pos_integer().
largest_divisor(_N) ->
    erlang:error(not_implemented).
