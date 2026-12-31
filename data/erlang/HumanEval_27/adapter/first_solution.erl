-module(solution).
-export([flip_case/1]).

-doc """
For a given string, flip lowercase characters to uppercase and uppercase
characters to lowercase. All other characters stay unchanged.

The string is a list of Unicode code points and may hold non-ASCII text: a
character is one code point, not a byte or a UTF-16 unit. The full Unicode case
mappings apply, so one character can become several (`ß` becomes `SS`).
Titlecase characters, such as `ǅ`, stay unchanged. A capital sigma `Σ` at the
end of a word becomes the final form `ς`, and `σ` elsewhere.

```erlang
1> solution:flip_case("Hello").
"hELLO"
```
""".
-spec flip_case(String :: string()) -> string().
flip_case(String) ->
    flip(String, []).

%% Before holds the characters already seen, the most recent one first.
flip([], _Before) ->
    [];
flip([16#03A3 = C | Rest], Before) ->
    Sigma = case next_is_cased(Before) andalso not next_is_cased(Rest) of
                true -> 16#03C2;
                false -> 16#03C3
            end,
    [Sigma | flip(Rest, [C | Before])];
flip([C | Rest], Before) ->
    flip_char(C) ++ flip(Rest, [C | Before]).

flip_char(C) ->
    Same = [C],
    case {string:lowercase(Same), string:uppercase(Same)} of
        {Same, Upper} -> Upper;
        {Lower, Same} -> Lower;
        %% A titlecase character is neither lowercase nor uppercase.
        {_, _} -> Same
    end.

%% Whether the first character that is not case-ignorable has a case.
next_is_cased([]) ->
    false;
next_is_cased([C | Rest]) ->
    case is_case_ignorable(C) of
        true -> next_is_cased(Rest);
        false -> is_cased(C)
    end.

is_cased(C) ->
    string:lowercase([C]) =/= [C] orelse string:uppercase([C]) =/= [C].

%% Common punctuation inside words, modifiers, combining marks and
%% format characters.
is_case_ignorable(C) when C < 16#80 ->
    lists:member(C, [$', $., $:, $^, $`]);
is_case_ignorable(C) ->
    lists:member(C, [16#A8, 16#AD, 16#AF, 16#B4, 16#B7, 16#B8,
                     16#2018, 16#2019, 16#2024, 16#2027, 16#FEFF])
        orelse (C >= 16#2B0 andalso C =< 16#36F)
        orelse (C >= 16#483 andalso C =< 16#489)
        orelse (C >= 16#1AB0 andalso C =< 16#1ACE)
        orelse (C >= 16#1DC0 andalso C =< 16#1DFF)
        orelse (C >= 16#200B andalso C =< 16#200F)
        orelse (C >= 16#202A andalso C =< 16#202E)
        orelse (C >= 16#2060 andalso C =< 16#2064)
        orelse (C >= 16#20D0 andalso C =< 16#20F0)
        orelse (C >= 16#FE00 andalso C =< 16#FE0F)
        orelse (C >= 16#FE20 andalso C =< 16#FE2F)
        orelse (C >= 16#1F3FB andalso C =< 16#1F3FF).
