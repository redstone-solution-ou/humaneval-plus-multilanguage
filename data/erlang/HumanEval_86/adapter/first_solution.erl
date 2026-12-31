-module(solution).
-export([anti_shuffle/1]).

%% @doc Takes a string and returns an ordered version of it.
%%
%% The ordered version of a string is a string where all words (separated
%% by spaces) are replaced by a new word where all the characters are
%% arranged in ascending order based on their ASCII value (code point).
%%
%% Note: You should keep the order of words and blank spaces in the sentence.
%%
%% For example:
%%
%% ```
%% 1> solution:anti_shuffle("Hi").
%% "Hi"
%% 2> solution:anti_shuffle("hello").
%% "ehllo"
%% 3> solution:anti_shuffle("Hello World!!!").
%% "Hello !!!Wdlor"
%% '''
-spec anti_shuffle(S :: string()) -> string().
anti_shuffle(S) ->
    sort_words(S).

%% Sorts each maximal run of non-space characters and keeps every space.
-spec sort_words(string()) -> string().
sort_words(S) ->
    case lists:splitwith(fun(Ch) -> Ch =/= $\s end, S) of
        {Word, []} ->
            lists:sort(Word);
        {Word, [$\s | Rest]} ->
            lists:sort(Word) ++ [$\s | sort_words(Rest)]
    end.
