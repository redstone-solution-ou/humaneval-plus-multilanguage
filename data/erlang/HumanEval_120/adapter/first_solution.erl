-module(solution).
-export([maximum/2]).

%% @doc Given a list `Arr' of integers and a non-negative integer `K', return
%% a list of length `K', sorted in ascending order, with the `K' largest
%% numbers in `Arr'.
%%
%% Example 1:
%%
%%   1> solution:maximum([-3, -4, 5], 3).
%%   [-4,-3,5]
%%
%% Example 2:
%%
%%   2> solution:maximum([4, -4, 4], 2).
%%   [4,4]
%%
%% Example 3:
%%
%%   3> solution:maximum([-3, 2, 1, 2, -1, -2, 1], 1).
%%   [2]
%%
%% Notes:
%%   1. The length of `Arr' is in the range 1..1000.
%%   2. The elements of `Arr' are in the range -1000..1000.
%%   3. 0 =< K =< length(Arr).
-spec maximum(Arr :: [integer()], K :: non_neg_integer()) -> [integer()].
maximum(Arr, K) ->
    lists:nthtail(length(Arr) - K, lists:sort(Arr)).
