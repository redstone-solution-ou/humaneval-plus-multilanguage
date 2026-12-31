-module(solution).
-export([file_name_check/1]).

-doc """
Checks whether a string is a valid file name.

Returns `"Yes"` if the file's name is valid, and `"No"` otherwise.

A file's name is considered to be valid if and only if all the following
conditions are met:

- There are no more than three digits (`$0`-`$9`) in the file's name.
- The file's name contains exactly one dot (`$.`).
- The substring before the dot is not empty, and it starts with a letter of
  the Latin alphabet (`$a`-`$z` and `$A`-`$Z`).
- The substring after the dot is one of these: `"txt"`, `"exe"`, `"dll"`.

The file's name is a list of Unicode code points, and it may contain non-ASCII
text. A character is one code point, not a byte, a UTF-16 unit or a grapheme
cluster.

Examples:

```
1> solution:file_name_check("example.txt").
"Yes"
2> solution:file_name_check("1example.dll"). % the name should start with a Latin letter
"No"
```
""".
-spec file_name_check(FileName :: string()) -> string().
file_name_check(_FileName) ->
    erlang:error(not_implemented).
