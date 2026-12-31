-module(solution).
-export([count_nums/1]).

%% @doc Returns the number of elements of the list of integers `Arr' whose
%% sum of digits is greater than 0.
%%
%% If a number is negative, then its first signed digit is negative:
%% for example, -123 has the signed digits -1, 2 and 3.
%%
%% Examples:
%%
%% ```
%% 1> solution:count_nums([]).
%% 0
%% 2> solution:count_nums([-1, 11, -11]).
%% 1
%% 3> solution:count_nums([1, 1, 2]).
%% 3
%% '''
-spec count_nums(Arr :: [integer()]) -> non_neg_integer().
count_nums(Arr) ->
    length([N || N <- Arr, signed_digit_sum(N) > 0]).

%% The sum of the digits of N, where the first digit carries the sign of N.
-spec signed_digit_sum(integer()) -> integer().
signed_digit_sum(N) ->
    [First | Rest] = [D - $0 || D <- integer_to_list(abs(N))],
    case N < 0 of
        true -> lists:sum(Rest) - First;
        false -> lists:sum(Rest) + First
    end.
