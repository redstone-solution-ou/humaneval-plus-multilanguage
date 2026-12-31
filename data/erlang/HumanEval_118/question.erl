-module(solution).
-export([get_closest_vowel/1]).

-doc """
Finds the vowel closest to the right end of `Word` that stands between two
consonants (case sensitive).

Vowels at the beginning and at the end of the word don't count. Returns the
vowel as a one-character string, or the empty string `""` if no vowel meets
the above condition.

You may assume that `Word` contains English letters only.

Examples:

```
1> solution:get_closest_vowel("yogurt").
"u"
2> solution:get_closest_vowel("FULL").
"U"
3> solution:get_closest_vowel("quick").
[]
4> solution:get_closest_vowel("ab").
[]
```

Note that the shell prints the empty string `""` as `[]`.
""".
-spec get_closest_vowel(Word :: string()) -> string().
get_closest_vowel(Word) ->
    erlang:error(not_implemented).
