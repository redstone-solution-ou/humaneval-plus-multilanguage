-module(solution).
-export([split_words/1]).

-doc """
Splits a string into words, or counts some of its letters.

- If `Txt` contains whitespace, returns the list of its words, split on
  whitespace.
- Otherwise, if `Txt` contains a comma, returns the list of its words, split
  on commas (`$,`).
- Otherwise, returns the number of lower-case letters (`$a` to `$z`) that have
  an odd position in the alphabet, where `$a` has position 0, `$b` has
  position 1, ... and `$z` has position 25.

Examples:

```
> solution:split_words("Hello world!").
["Hello","world!"]
> solution:split_words("Hello,world!").
["Hello","world!"]
> solution:split_words("abcdef").
3
```
""".
-spec split_words(Txt :: string()) -> [string()] | non_neg_integer().
split_words(Txt) ->
    case lists:any(fun(C) -> lists:member(C, " \n\r\t") end, Txt) of
        true ->
            split_whitespace(Txt, [], []);
        false ->
            case lists:member($,, Txt) of
                %% A word is not empty: two commas in a row, or a comma at
                %% an end of the text, give no word.
                true -> [W || W <- string:split(Txt, ",", all), W =/= []];
                false -> length([C || C <- Txt, is_odd_lower(C)])
            end
    end.

%% Splits on runs of whitespace, without empty words.
split_whitespace([], Word, Words) ->
    lists:reverse(add_word(Word, Words));
split_whitespace([C | Rest], Word, Words) ->
    case is_space(C) of
        true -> split_whitespace(Rest, [], add_word(Word, Words));
        false -> split_whitespace(Rest, [C | Word], Words)
    end.

add_word([], Words) -> Words;
add_word(Word, Words) -> [lists:reverse(Word) | Words].

is_space(C) when C >= 9, C =< 13 -> true;
is_space(C) when C >= 28, C =< 32 -> true;
is_space(C) when C >= 16#2000, C =< 16#200A -> true;
is_space(C) ->
    lists:member(C, [16#85, 16#A0, 16#1680, 16#2028, 16#2029,
                     16#202F, 16#205F, 16#3000]).

-spec is_odd_lower(char()) -> boolean().
is_odd_lower(C) ->
    C >= $a andalso C =< $z andalso (C - $a) rem 2 =:= 1.
