-module(solution).
-export([count_distinct_characters/1]).

-doc """
Given a string, returns how many distinct characters it contains,
regardless of case.

The string is a list of Unicode code points. A character is one code point,
not a byte, a UTF-16 unit or a grapheme cluster. Characters are compared after
the string is converted to lowercase with the Unicode case mapping.

Examples:

```
1> solution:count_distinct_characters("xyzXYZ").
3
2> solution:count_distinct_characters("Jerry").
4
```
""".
-spec count_distinct_characters(String :: string()) -> non_neg_integer().
count_distinct_characters(String) ->
    length(lists:usort(string:lowercase(String))).
