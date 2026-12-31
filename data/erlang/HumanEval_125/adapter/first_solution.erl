-module(solution).
-export([split_words/1]).

-define(WHITESPACE, " \t\n\v\f\r").

-doc """
Splits a string into words, or counts some of its letters.

- If `Txt` contains a space, returns the list of its words, split on
  whitespace (spaces, tabs, line breaks).
- Otherwise, if `Txt` contains a comma, returns the list of its words, split
  on commas (any other whitespace in the text separates words too).
- Otherwise, returns the number of lower-case letters (`$a` to `$z`) that have
  an odd position in the alphabet, where `$a` has position 0, `$b` has
  position 1, ... and `$z` has position 25.

Consecutive separators count as one, and separators at the start or at the end
of the text are ignored, so the list never contains an empty word.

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
    case {lists:member($\s, Txt), lists:member($,, Txt)} of
        {true, _} ->
            string:tokens(Txt, ?WHITESPACE);
        {false, true} ->
            string:tokens(Txt, [$, | ?WHITESPACE]);
        {false, false} ->
            length([C || C <- Txt, is_odd_lower(C)])
    end.

-spec is_odd_lower(char()) -> boolean().
is_odd_lower(C) ->
    C >= $a andalso C =< $z andalso (C - $a) rem 2 =:= 1.
