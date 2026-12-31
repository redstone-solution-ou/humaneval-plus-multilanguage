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
    erlang:error(not_implemented).
