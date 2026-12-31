-module(solution).
-export([special_factorial/1]).

%% @doc Returns the Brazilian factorial of N, which is defined as:
%%
%%   brazilian_factorial(N) = N! * (N-1)! * (N-2)! * ... * 1!
%%
%% where N > 0.
%%
%% The function receives an integer and returns the special factorial of
%% this integer.
%%
%% For example:
%%
%%   1> solution:special_factorial(4).
%%   288
-spec special_factorial(N :: pos_integer()) -> pos_integer().
special_factorial(N) ->
    erlang:error(not_implemented).
