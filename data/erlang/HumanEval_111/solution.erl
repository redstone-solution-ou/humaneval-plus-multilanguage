-module(solution).
-export([histogram/1]).

-doc """
Finds the most repeated letters of a string of space-separated lowercase letters.

Returns a map from each letter with the highest number of occurrences to that
number. If several letters have the same highest count, all of them are in the
map. The empty string gives an empty map.

`Test` is a string, that is, a list of Unicode code points, and it can hold
non-ASCII text. A letter is one code point (not a byte or a UTF-16 unit), and
each key of the map is a string that holds one letter, such as `"a"`.
Only the space character (`$\s`) separates letters.

Examples:

```
1> solution:histogram("a b c").
#{"a" => 1,"b" => 1,"c" => 1}
2> solution:histogram("a b b a").
#{"a" => 2,"b" => 2}
3> solution:histogram("a b c a b").
#{"a" => 2,"b" => 2}
4> solution:histogram("b b b b a").
#{"b" => 4}
5> solution:histogram("").
#{}
```
""".
-spec histogram(Test :: string()) -> #{string() => pos_integer()}.
histogram(Test) ->
    Counts = lists:foldl(
        fun(Letter, Acc) ->
            maps:update_with(Letter, fun(N) -> N + 1 end, 1, Acc)
        end,
        #{},
        split_on_spaces(Test)
    ),
    Max = lists:max([0 | maps:values(Counts)]),
    maps:filter(fun(_Letter, N) -> N =:= Max end, Counts).

%% Splits on the space code point and drops empty parts. It works on code
%% points, because string:lexemes/2 works on grapheme clusters and does not
%% split at a space that a combining mark follows.
-spec split_on_spaces(string()) -> [string()].
split_on_spaces([]) ->
    [];
split_on_spaces([$\s | Rest]) ->
    split_on_spaces(Rest);
split_on_spaces(Text) ->
    {Part, Rest} = lists:splitwith(fun(C) -> C =/= $\s end, Text),
    [Part | split_on_spaces(Rest)].
