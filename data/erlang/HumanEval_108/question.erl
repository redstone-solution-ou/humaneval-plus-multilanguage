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
count_nums(_Arr) ->
    erlang:error(not_implemented).
