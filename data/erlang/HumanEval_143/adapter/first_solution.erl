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
words_in_sentence(Sentence) ->
    Words = string:lexemes(Sentence, " \t\n\r\v\f"),
    lists:flatten(lists:join(" ", [W || W <- Words, is_prime(length(W))])).

-spec is_prime(non_neg_integer()) -> boolean().
is_prime(N) when N < 2 ->
    false;
is_prime(N) ->
    is_prime(N, 2).

-spec is_prime(pos_integer(), pos_integer()) -> boolean().
is_prime(N, D) when D * D > N ->
    true;
is_prime(N, D) when N rem D =:= 0 ->
    false;
is_prime(N, D) ->
    is_prime(N, D + 1).
