-module(solution).
-export([digits/1]).

%% @doc Given a positive integer N, return the product of its odd digits.
%% Return 0 if all digits are even.
%%
%% Examples:
%%
%%   1> solution:digits(1).
%%   1
%%   2> solution:digits(4).
%%   0
%%   3> solution:digits(235).
%%   15
-spec digits(N :: pos_integer()) -> non_neg_integer().
digits(N) ->
    case [D - $0 || D <- integer_to_list(N), (D - $0) rem 2 =:= 1] of
        [] -> 0;
        Odds -> lists:foldl(fun(D, Acc) -> D * Acc end, 1, Odds)
    end.
