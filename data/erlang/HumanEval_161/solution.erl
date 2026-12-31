-module(solution).
-export([solve/1]).

-doc """
Swaps the case of every letter of the string `S`: a lowercase letter becomes
uppercase and an uppercase letter becomes lowercase. All the other characters
stay as they are. If `S` contains no letters, returns `S` reversed.

`S` is a list of Unicode code points, and a character is one code point (not a
byte, a UTF-16 unit or a grapheme cluster). A letter is any code point of the
Unicode general category L, so non-ASCII letters count too. A letter that is
neither uppercase nor lowercase (for example a CJK ideograph or a titlecase
letter) stays as it is, but it still counts as a letter. The full Unicode case
mappings apply to each letter on its own, so one letter can become several
code points (for example, U+00DF becomes "SS").

Examples:

```
1> solution:solve("1234").
"4321"
2> solution:solve("ab").
"AB"
3> solution:solve("#a@C").
"#A@c"
```
""".
-spec solve(S :: string()) -> string().
solve(S) ->
    case lists:any(fun is_letter/1, S) of
        true -> lists:flatmap(fun swap_case/1, S);
        false -> lists:reverse(S)
    end.

-spec is_letter(char()) -> boolean().
is_letter(C) ->
    re:run([C], "^\\p{L}", [unicode, {capture, none}]) =:= match.

-spec swap_case(char()) -> string().
swap_case(C) ->
    case is_letter(C) of
        true ->
            case {string:lowercase([C]), string:uppercase([C])} of
                {[C], Upper} -> Upper;
                {Lower, [C]} -> Lower;
                %% A titlecase letter differs from both of its mappings.
                {_, _} -> [C]
            end;
        false ->
            [C]
    end.
