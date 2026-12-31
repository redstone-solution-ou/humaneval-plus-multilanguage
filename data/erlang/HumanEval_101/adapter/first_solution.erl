-module(solution).
-export([words_string/1]).

-doc """
Splits a string of words into the list of its words.

The words in `S` are separated by commas or whitespace (spaces, tabs, line
breaks and other Unicode whitespace). Several separators in a row count as one,
and separators at the start or the end of the string are ignored, so the result
never contains an empty word. A string without words gives `[]`.

Examples:

```
> solution:words_string("Hi, my name is John").
["Hi", "my", "name", "is", "John"]
> solution:words_string("One, two, three, four, five, six").
["One", "two", "three", "four", "five", "six"]
```
""".
-spec words_string(S :: string()) -> [string()].
words_string(S) ->
    split(S, [], []).

%% Word is the current word, reversed; Words is the list of finished words, reversed.
split([], Word, Words) ->
    lists:reverse(add_word(Word, Words));
split([C | Rest], Word, Words) ->
    case is_separator(C) of
        true -> split(Rest, [], add_word(Word, Words));
        false -> split(Rest, [C | Word], Words)
    end.

add_word([], Words) -> Words;
add_word(Word, Words) -> [lists:reverse(Word) | Words].

is_separator($,) -> true;
is_separator($\s) -> true;
is_separator(C) when C >= 16#09, C =< 16#0D -> true;
is_separator(C) when C >= 16#1C, C =< 16#1F -> true;
is_separator(16#85) -> true;
is_separator(16#A0) -> true;
is_separator(16#1680) -> true;
is_separator(C) when C >= 16#2000, C =< 16#200A -> true;
is_separator(16#2028) -> true;
is_separator(16#2029) -> true;
is_separator(16#202F) -> true;
is_separator(16#205F) -> true;
is_separator(16#3000) -> true;
is_separator(_) -> false.
