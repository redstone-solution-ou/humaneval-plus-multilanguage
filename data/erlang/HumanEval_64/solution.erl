-module(solution).
-export([vowels_count/1]).

%% @doc Returns the number of vowels in `Word', a string representing a word.
%%
%% Vowels in this case are $a, $e, $i, $o and $u, in lower or upper case.
%% Here, $y (or $Y) is also a vowel, but only when it is at the end of the
%% given word.
%%
%% Examples:
%% ```
%% 1> solution:vowels_count("abcde").
%% 2
%% 2> solution:vowels_count("ACEDY").
%% 3
%% '''
-spec vowels_count(string()) -> non_neg_integer().
vowels_count(Word) ->
    count(Word, 0).

count([], Acc) ->
    Acc;
count([C], Acc) when C =:= $y; C =:= $Y ->
    Acc + 1;
count([C | Rest], Acc) ->
    case is_vowel(C) of
        true -> count(Rest, Acc + 1);
        false -> count(Rest, Acc)
    end.

is_vowel(C) ->
    lists:member(C, "aeiouAEIOU").
