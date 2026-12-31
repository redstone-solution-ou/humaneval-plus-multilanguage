-module(solution).
-export([select_words/2]).

-doc """
Returns the list of all words of the string `S` that contain exactly `N`
consonants, in the order in which these words appear in `S`.

If the string `S` is empty, the function returns an empty list.

Note: you may assume that the input string contains only letters and spaces.

Examples:

```erlang
1> solution:select_words("Mary had a little lamb", 4).
["little"]
2> solution:select_words("Mary had a little lamb", 3).
["Mary","lamb"]
3> solution:select_words("simple white space", 2).
[]
4> solution:select_words("Hello world", 4).
["world"]
5> solution:select_words("Uncle sam", 3).
["Uncle"]
```
""".
-spec select_words(S :: string(), N :: non_neg_integer()) -> [string()].
select_words(S, N) ->
    Separators = [$\s, $\t, $\n, $\r, $\v, $\f, "\r\n"],
    [Word || Word <- string:lexemes(S, Separators), count_consonants(Word) =:= N].

count_consonants(Word) ->
    length([C || C <- Word, not is_vowel(C)]).

is_vowel(C) ->
    lists:member(C, "aeiouAEIOU").
