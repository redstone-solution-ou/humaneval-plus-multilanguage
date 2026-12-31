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
    first_enclosed_vowel(lists:reverse(Word)).

%% Returns the first vowel of the list that has a consonant on each side.
-spec first_enclosed_vowel(string()) -> string().
first_enclosed_vowel([A, B, C | Rest]) ->
    case is_vowel(B) andalso not is_vowel(A) andalso not is_vowel(C) of
        true -> [B];
        false -> first_enclosed_vowel([B, C | Rest])
    end;
first_enclosed_vowel(_) ->
    "".

-spec is_vowel(char()) -> boolean().
is_vowel(Char) ->
    lists:member(Char, "aeiouAEIOU").
