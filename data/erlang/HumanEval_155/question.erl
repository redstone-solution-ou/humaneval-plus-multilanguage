-module(solution).
-export([even_odd_count/1]).

%% @doc Given an integer, return a tuple `{EvenCount, OddCount}' that has the
%% number of even and odd decimal digits of the integer, respectively.
%%
%% Examples:
%%
%% ```
%% 1> solution:even_odd_count(-12).
%% {1,1}
%% 2> solution:even_odd_count(123).
%% {1,2}
%% '''
-spec even_odd_count(Num :: integer()) -> {EvenCount :: non_neg_integer(), OddCount :: non_neg_integer()}.
even_odd_count(Num) ->
    erlang:error(not_implemented).
