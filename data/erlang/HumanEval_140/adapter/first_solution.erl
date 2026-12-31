-module(solution).
-export([fix_spaces/1]).

%% @doc Replaces the spaces of the string Text.
%%
%% Each run of one or two consecutive spaces is replaced with the same number
%% of underscores, and each run of more than two consecutive spaces is replaced
%% with a single "-". All the other characters stay the same.
%%
%% Text is a list of Unicode code points: a character is a code point, not a
%% byte or a UTF-16 unit, and the text can have non-ASCII characters. Only the
%% space character ($\s, U+0020) is a space.
%%
%% Examples:
%%
%%   fix_spaces("Example") =:= "Example"
%%   fix_spaces("Example 1") =:= "Example_1"
%%   fix_spaces(" Example 2") =:= "_Example_2"
%%   fix_spaces(" Example   3") =:= "_Example-3"
-spec fix_spaces(Text :: string()) -> string().
fix_spaces(Text) ->
    replace_spaces(Text).

replace_spaces([$\s, $\s, $\s | Rest]) ->
    [$- | replace_spaces(skip_spaces(Rest))];
replace_spaces([$\s, $\s | Rest]) ->
    [$_, $_ | replace_spaces(Rest)];
replace_spaces([$\s | Rest]) ->
    [$_ | replace_spaces(Rest)];
replace_spaces([Char | Rest]) ->
    [Char | replace_spaces(Rest)];
replace_spaces([]) ->
    [].

skip_spaces([$\s | Rest]) ->
    skip_spaces(Rest);
skip_spaces(Rest) ->
    Rest.
