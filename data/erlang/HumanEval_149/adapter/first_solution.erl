-module(solution).
-export([sorted_list_sum/1]).

%% @doc Takes a list of strings, removes the strings that have an odd
%% length, and returns the remaining strings in sorted order.
%%
%% The argument is always a list of strings, never a list of numbers,
%% and it may contain duplicates, which are kept in the result.
%% The result is sorted by the length of each string, in ascending order.
%% Strings of the same length are sorted alphabetically.
%%
%% Examples:
%%
%% 1> solution:sorted_list_sum(["aa", "a", "aaa"]).
%% ["aa"]
%% 2> solution:sorted_list_sum(["ab", "a", "aaa", "cd"]).
%% ["ab","cd"]
-spec sorted_list_sum(Words :: [string()]) -> [string()].
sorted_list_sum(Words) ->
    Keyed = [{length(W), W} || W <- Words, length(W) rem 2 =:= 0],
    [W || {_Length, W} <- lists:sort(Keyed)].
