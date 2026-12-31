-module(solution).
-export([by_length/1]).

%% @doc Given a list of integers, sort the integers that are between 1 and 9
%% inclusive, reverse the resulting list, and then replace each digit by its
%% corresponding name from
%% "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
%%
%% For example:
%%
%%   Arr = [2, 1, 1, 4, 5, 8, 2, 3]
%%         -> sort Arr -> [1, 1, 2, 2, 3, 4, 5, 8]
%%         -> reverse Arr -> [8, 5, 4, 3, 2, 2, 1, 1]
%%
%%   1> solution:by_length([2, 1, 1, 4, 5, 8, 2, 3]).
%%   ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
%%
%% If the list is empty, return an empty list:
%%
%%   2> solution:by_length([]).
%%   []
%%
%% If the list has any strange number, ignore it:
%%
%%   Arr = [1, -1, 55]
%%         -> sort Arr -> [-1, 1, 55]
%%         -> reverse Arr -> [55, 1, -1]
%%
%%   3> solution:by_length([1, -1, 55]).
%%   ["One"]
-spec by_length(Arr :: [integer()]) -> [string()].
by_length(Arr) ->
    Digits = [N || N <- Arr, N >= 1, N =< 9],
    [digit_name(D) || D <- lists:reverse(lists:sort(Digits))].

-spec digit_name(1..9) -> string().
digit_name(1) -> "One";
digit_name(2) -> "Two";
digit_name(3) -> "Three";
digit_name(4) -> "Four";
digit_name(5) -> "Five";
digit_name(6) -> "Six";
digit_name(7) -> "Seven";
digit_name(8) -> "Eight";
digit_name(9) -> "Nine".
