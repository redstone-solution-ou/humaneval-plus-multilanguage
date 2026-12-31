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
    erlang:error(not_implemented).
