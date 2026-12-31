-module(solution).
-export([sum_to_n/1]).

%% @doc Returns the sum of the integers from 1 to N.
%%
%% Examples:
%%
%% 1> solution:sum_to_n(30).
%% 465
%% 2> solution:sum_to_n(100).
%% 5050
%% 3> solution:sum_to_n(5).
%% 15
%% 4> solution:sum_to_n(10).
%% 55
%% 5> solution:sum_to_n(1).
%% 1
-spec sum_to_n(N :: integer()) -> integer().
sum_to_n(N) ->
    case N < 1 of
        true -> 0;
        false -> N * (N + 1) div 2
    end.
