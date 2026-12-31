-module(solution).
-export([make_palindrome/1]).

-doc """
Finds the shortest palindrome that begins with the supplied string.

The idea of the algorithm is simple:

- Find the longest suffix of the supplied string that is a palindrome.
- Append to the end of the string the reverse of the prefix that comes
  before the palindromic suffix.

## Examples

```
1> solution:make_palindrome("").
[]
2> solution:make_palindrome("cat").
"catac"
3> solution:make_palindrome("cata").
"catac"
```
""".
-spec make_palindrome(String :: string()) -> string().
make_palindrome(String) ->
    String ++ lists:reverse(prefix_before_palindrome(String)).

%% Returns the prefix that comes before the longest palindromic suffix.
-spec prefix_before_palindrome(string()) -> string().
prefix_before_palindrome([]) ->
    [];
prefix_before_palindrome([Char | Rest] = String) ->
    case is_palindrome(String) of
        true -> [];
        false -> [Char | prefix_before_palindrome(Rest)]
    end.

%% Tests whether the given string is a palindrome.
-spec is_palindrome(string()) -> boolean().
is_palindrome(String) ->
    String =:= lists:reverse(String).
