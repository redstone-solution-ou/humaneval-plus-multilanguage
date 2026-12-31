-module(solution).
-export([words_in_sentence/1]).

%% @doc You are given a string representing a sentence. The sentence contains
%% some words separated by a space. Return a string that contains the words
%% from the original sentence whose lengths are prime numbers, separated by a
%% space. The order of the words in the new string is the same as in the
%% original one.
%%
%% Example 1:
%%   1> solution:words_in_sentence("This is a test").
%%   "is"
%%
%% Example 2:
%%   2> solution:words_in_sentence("lets go for swimming").
%%   "go for"
%%
%% Constraints:
%%   * 1 =< length(Sentence) =< 100
%%   * Sentence contains only letters and the spaces between the words
-spec words_in_sentence(Sentence :: string()) -> string().
words_in_sentence(_Sentence) ->
    erlang:error(not_implemented).
