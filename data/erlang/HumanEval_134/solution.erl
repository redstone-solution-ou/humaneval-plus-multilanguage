-module(solution).
-export([check_if_last_char_is_a_letter/1]).

-doc """
Returns `true` if the last character of the string `Txt` is an alphabetical
character (`a` to `z` or `A` to `Z`) and is not a part of a word, and `false`
otherwise.

Note: a "word" is a group of characters separated by space.

Examples:

    1> solution:check_if_last_char_is_a_letter("apple pie").
    false
    2> solution:check_if_last_char_is_a_letter("apple pi e").
    true
    3> solution:check_if_last_char_is_a_letter("apple pi e ").
    false
    4> solution:check_if_last_char_is_a_letter("").
    false
""".
-spec check_if_last_char_is_a_letter(Txt :: string()) -> boolean().
check_if_last_char_is_a_letter(Txt) ->
    case lists:reverse(Txt) of
        [Last] -> is_letter(Last);
        [Last, $\s | _] -> is_letter(Last);
        _ -> false
    end.

is_letter(Char) when Char >= $a, Char =< $z -> true;
is_letter(Char) when Char >= $A, Char =< $Z -> true;
is_letter(_) -> false.
