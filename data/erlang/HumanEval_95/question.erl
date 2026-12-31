-module(solution).
-export([check_dict_case/1]).

-doc """
Given a map, returns `true` if all keys are strings in lower case or all
keys are strings in upper case, else returns `false`.

A string is a list of code points. A string is in lower (upper) case if it
has at least one letter and all its letters are in lower (upper) case; other
characters, such as digits and underscores, are allowed.

The function returns `false` if the given map is empty.

Examples:

```
1> solution:check_dict_case(#{"a" => "apple", "b" => "banana"}).
true
2> solution:check_dict_case(#{"a" => "apple", "A" => "banana", "B" => "banana"}).
false
3> solution:check_dict_case(#{"a" => "apple", 8 => "banana"}).
false
4> solution:check_dict_case(#{"Name" => "John", "Age" => "36", "City" => "Houston"}).
false
5> solution:check_dict_case(#{"STATE" => "NC", "ZIP" => "12345"}).
true
```
""".
-spec check_dict_case(Map :: #{term() => term()}) -> boolean().
check_dict_case(_Map) ->
    erlang:error(not_implemented).
