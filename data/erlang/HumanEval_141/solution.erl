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
file_name_check(FileName) ->
    %% Split at the first dot. A second dot would be in the extension, which
    %% then is not one of the allowed ones.
    case lists:splitwith(fun(C) -> C =/= $. end, FileName) of
        {[First | _] = Base, [$. | Extension]} ->
            Valid = is_letter(First)
                andalso lists:member(Extension, ["txt", "exe", "dll"])
                andalso count_digits(Base) =< 3,
            case Valid of
                true -> "Yes";
                false -> "No"
            end;
        _ ->
            "No"
    end.

%% A letter is one of the 52 letters of the Latin alphabet, $a-$z and $A-$Z.
is_letter(C) ->
    (C >= $a andalso C =< $z) orelse (C >= $A andalso C =< $Z).

count_digits(String) ->
    length([C || C <- String, C >= $0, C =< $9]).
