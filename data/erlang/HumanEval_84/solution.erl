-module(solution).
-export([solve/1]).

%% @doc Given a non-negative integer N, return the sum of its decimal digits,
%% written in binary, as a string.
%%
%% Constraints: 0 =< N =< 10000.
%%
%% Examples:
%%
%% For N = 1000, the sum of the digits is 1:
%%   1> solution:solve(1000).
%%   "1"
%%
%% For N = 150, the sum of the digits is 6:
%%   2> solution:solve(150).
%%   "110"
%%
%% For N = 147, the sum of the digits is 12:
%%   3> solution:solve(147).
%%   "1100"
-spec solve(N :: non_neg_integer()) -> string().
solve(N) ->
    integer_to_list(digit_sum(N, 0), 2).

-spec digit_sum(non_neg_integer(), non_neg_integer()) -> non_neg_integer().
digit_sum(0, Acc) ->
    Acc;
digit_sum(N, Acc) ->
    digit_sum(N div 10, Acc + N rem 10).
