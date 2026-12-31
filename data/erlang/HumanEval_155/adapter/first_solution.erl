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
    count_digits(integer_to_list(abs(Num)), 0, 0).

%% The code points of the digits $0..$9 have the same parity as the digits.
count_digits([], Even, Odd) ->
    {Even, Odd};
count_digits([Digit | Rest], Even, Odd) when Digit rem 2 =:= 0 ->
    count_digits(Rest, Even + 1, Odd);
count_digits([_Digit | Rest], Even, Odd) ->
    count_digits(Rest, Even, Odd + 1).
