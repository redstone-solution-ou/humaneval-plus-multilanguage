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
    erlang:error(not_implemented).
