-module(solution).
-export([min_path/2]).

%% @doc Finds the minimum path of length K in a grid.
%%
%% Grid is a list of N rows with N columns each (N >= 2), and K is a positive
%% integer. Each cell of the grid contains a value. Every integer in the range
%% [1, N * N] inclusive appears exactly once on the cells of the grid.
%%
%% You have to find the minimum path of length K in the grid. You can start
%% from any cell, and in each step you can move to any of the neighbor cells,
%% in other words, you can go to cells which share an edge with your current
%% cell.
%%
%% Please note that a path of length K means visiting exactly K cells (not
%% necessarily distinct). You CANNOT go off the grid.
%%
%% A path A (of length K) is considered less than a path B (of length K) if,
%% after making the ordered lists of the values on the cells that A and B go
%% through (let's call them LstA and LstB), LstA is lexicographically less
%% than LstB. In other words, there exists an integer index I (1 =< I =< K)
%% such that lists:nth(I, LstA) < lists:nth(I, LstB), and for any J
%% (1 =< J < I) we have lists:nth(J, LstA) =:= lists:nth(J, LstB).
%%
%% It is guaranteed that the answer is unique.
%%
%% Returns the ordered list of the values on the cells that the minimum path
%% goes through.
%%
%% Examples:
%%
%% ```
%% 1> solution:min_path([[1, 2, 3], [4, 5, 6], [7, 8, 9]], 3).
%% [1,2,1]
%% 2> solution:min_path([[5, 9, 3], [4, 1, 6], [7, 8, 2]], 1).
%% [1]
%% '''
-spec min_path(Grid :: [[pos_integer()]], K :: pos_integer()) -> [pos_integer()].
min_path(Grid, K) ->
    Cells = maps:from_list(
        [{{R, C}, Value}
         || {R, Row} <- lists:enumerate(Grid),
            {C, Value} <- lists:enumerate(Row)]),
    [{Row1, Col1}] = [Pos || {Pos, 1} <- maps:to_list(Cells)],
    Neighbors = [{Row1 - 1, Col1}, {Row1 + 1, Col1},
                 {Row1, Col1 - 1}, {Row1, Col1 + 1}],
    Smallest = lists:min([maps:get(Pos, Cells)
                          || Pos <- Neighbors, maps:is_key(Pos, Cells)]),
    alternate(K, 1, Smallest).

%% Builds a list of K items that alternates between A and B, starting with A.
-spec alternate(non_neg_integer(), pos_integer(), pos_integer()) -> [pos_integer()].
alternate(0, _A, _B) ->
    [];
alternate(K, A, B) ->
    [A | alternate(K - 1, B, A)].
