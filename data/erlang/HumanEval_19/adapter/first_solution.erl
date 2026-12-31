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
    Words = string:lexemes(Numbers, " "),
    Sorted = lists:sort(fun(A, B) -> word_value(A) =< word_value(B) end, Words),
    lists:flatten(lists:join(" ", Sorted)).

-spec word_value(string()) -> 0..9.
word_value("zero") -> 0;
word_value("one") -> 1;
word_value("two") -> 2;
word_value("three") -> 3;
word_value("four") -> 4;
word_value("five") -> 5;
word_value("six") -> 6;
word_value("seven") -> 7;
word_value("eight") -> 8;
word_value("nine") -> 9.
