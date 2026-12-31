-module(solution).
-export([sort_numbers/1]).

%% @doc Sorts a space-delimited string of number words.
%%
%% `Numbers' is a string of number words separated by single spaces. The valid
%% words are "zero", "one", "two", "three", "four", "five", "six", "seven",
%% "eight" and "nine".
%% Returns the string with the numbers sorted from smallest to largest.
%%
%% Example:
%% ```
%% 1> solution:sort_numbers("three one five").
%% "one three five"
%% '''
-spec sort_numbers(Numbers :: string()) -> string().
sort_numbers(Numbers) ->
    erlang:error(not_implemented).
