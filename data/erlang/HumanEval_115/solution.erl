-module(solution).
-export([max_fill/2]).

%% @doc You are given a rectangular grid of wells. Each row represents a
%% single well, and each 1 in a row represents a single unit of water.
%% Each well has a corresponding bucket that can be used to extract water
%% from it, and all buckets have the same capacity.
%% Your task is to use the buckets to empty the wells.
%% Return the number of times you need to lower the buckets.
%%
%% Example 1:
%%   1> solution:max_fill([[0,0,1,0], [0,1,0,0], [1,1,1,1]], 1).
%%   6
%%
%% Example 2:
%%   2> solution:max_fill([[0,0,1,1], [0,0,0,0], [1,1,1,1], [0,1,1,1]], 2).
%%   5
%%
%% Example 3:
%%   3> solution:max_fill([[0,0,0], [0,0,0]], 5).
%%   0
%%
%% Constraints:
%%   * all wells have the same length
%%   * 1 =< length(Grid) =< 100
%%   * 1 =< length(Row) =< 100 for each Row of Grid
%%   * each element of a row is 0 or 1
%%   * 1 =< Capacity =< 10
-spec max_fill(Grid :: [[0 | 1]], Capacity :: pos_integer()) -> non_neg_integer().
max_fill(Grid, Capacity) ->
    lists:sum([(lists:sum(Row) + Capacity - 1) div Capacity || Row <- Grid]).
