-module(solution).
-export([cycpattern_check/2]).

-doc """
Returns `true` if `Pattern` or any of its rotations is a substring of `Word`,
and `false` otherwise.

Examples:

```
1> solution:cycpattern_check("abcd", "abd").
false
2> solution:cycpattern_check("hello", "ell").
true
3> solution:cycpattern_check("whassup", "psus").
false
4> solution:cycpattern_check("abab", "baa").
true
5> solution:cycpattern_check("efef", "eeff").
false
6> solution:cycpattern_check("himenss", "simen").
true
```
""".
-spec cycpattern_check(Word :: string(), Pattern :: string()) -> boolean().
cycpattern_check(Word, Pattern) ->
    lists:any(fun(Rotation) -> is_substring(Rotation, Word) end,
              rotations(Pattern)).

%% All rotations of a string. The unrotated string is always included,
%% so the empty string has itself as a rotation.
rotations(String) ->
    [lists:nthtail(N, String) ++ lists:sublist(String, N)
     || N <- lists:seq(0, length(String))].

%% Compares code points, at each position of the string.
is_substring(Sub, []) ->
    Sub =:= [];
is_substring(Sub, [_ | Rest] = String) ->
    lists:prefix(Sub, String) orelse is_substring(Sub, Rest).
