-module(solution).
-export([fizz_buzz/1]).

%% @doc Returns the number of times the digit 7 appears in the non-negative
%% integers less than `N' which are divisible by 11 or 13.
%%
%% Examples:
%% ```
%% 1> solution:fizz_buzz(50).
%% 0
%% 2> solution:fizz_buzz(78).
%% 2
%% 3> solution:fizz_buzz(79).
%% 3
%% '''
-spec fizz_buzz(N :: integer()) -> non_neg_integer().
fizz_buzz(N) ->
    fizz_buzz(0, N, 0).

fizz_buzz(I, N, Acc) when I >= N ->
    Acc;
fizz_buzz(I, N, Acc) when I rem 11 =:= 0; I rem 13 =:= 0 ->
    fizz_buzz(I + 1, N, count_sevens(I, Acc));
fizz_buzz(I, N, Acc) ->
    fizz_buzz(I + 1, N, Acc).

%% Adds the number of digits 7 in a non-negative integer to Acc.
count_sevens(0, Acc) ->
    Acc;
count_sevens(I, Acc) when I rem 10 =:= 7 ->
    count_sevens(I div 10, Acc + 1);
count_sevens(I, Acc) ->
    count_sevens(I div 10, Acc).
