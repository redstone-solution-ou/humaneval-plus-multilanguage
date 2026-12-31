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
    erlang:error(not_implemented).
