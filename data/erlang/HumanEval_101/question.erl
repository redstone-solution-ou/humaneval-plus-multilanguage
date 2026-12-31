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
words_string(_S) ->
    erlang:error(not_implemented).
