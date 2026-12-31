-module(solution).
-export([smallest_change/1]).

%% @doc Given a list `Arr' of integers, find the minimum number of elements
%% that need to be changed to make the list palindromic. A palindromic list
%% is a list that is read the same backwards and forwards. In one change, you
%% can change one element to any other element.
%%
%% For example:
%% ```
%% 1> solution:smallest_change([1, 2, 3, 5, 4, 7, 9, 6]).
%% 4
%% 2> solution:smallest_change([1, 2, 3, 4, 3, 2, 2]).
%% 1
%% 3> solution:smallest_change([1, 2, 3, 2, 1]).
%% 0
%% '''
-spec smallest_change(Arr :: [integer()]) -> non_neg_integer().
smallest_change(Arr) ->
    count_mismatches(Arr, lists:reverse(Arr), length(Arr) div 2, 0).

%% Compares the first N elements of the list and of its reverse.
count_mismatches(_, _, 0, Count) ->
    Count;
count_mismatches([X | Front], [X | Back], N, Count) ->
    count_mismatches(Front, Back, N - 1, Count);
count_mismatches([_ | Front], [_ | Back], N, Count) ->
    count_mismatches(Front, Back, N - 1, Count + 1).
