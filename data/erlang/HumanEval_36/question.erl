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
fizz_buzz(_N) ->
    erlang:error(not_implemented).
