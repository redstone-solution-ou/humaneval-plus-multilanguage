-module(solution).
-export([sum_squares/1]).

%% @doc Transforms the entries of a list of integers according to their
%% index, and returns the sum of all the resulting entries.
%%
%% Indexes are zero-based: the first entry of the list has index 0.
%%
%% - An entry whose index is a multiple of 3 is squared.
%% - An entry whose index is a multiple of 4 and not a multiple of 3 is cubed.
%% - An entry whose index is not a multiple of 3 or 4 is left unchanged.
%%
%% The sum of an empty list is 0.
%%
%% Examples:
%%
%% ```
%% 1> solution:sum_squares([1, 2, 3]).
%% 6
%% 2> solution:sum_squares([]).
%% 0
%% 3> solution:sum_squares([-1, -5, 2, -1, -5]).
%% -126
%% '''
-spec sum_squares(Lst :: [integer()]) -> integer().
sum_squares(Lst) ->
    sum_squares(Lst, 0, 0).

-spec sum_squares([integer()], non_neg_integer(), integer()) -> integer().
sum_squares([], _Index, Sum) ->
    Sum;
sum_squares([X | Rest], Index, Sum) ->
    sum_squares(Rest, Index + 1, Sum + transform(Index, X)).

-spec transform(non_neg_integer(), integer()) -> integer().
transform(Index, X) when Index rem 3 =:= 0 -> X * X;
transform(Index, X) when Index rem 4 =:= 0 -> X * X * X;
transform(_Index, X) -> X.
