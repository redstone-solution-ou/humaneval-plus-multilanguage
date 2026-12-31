-module(solution).
-export([encode_cyclic/1, decode_cyclic/1]).

-doc """
Returns the string encoded by cycling groups of three characters.

The string is split into groups of three characters, and the first character
of each group moves to the end of the group. A last group of fewer than three
characters is left unchanged.
""".
-spec encode_cyclic(S :: string()) -> string().
encode_cyclic([A, B, C | Rest]) ->
    [B, C, A | encode_cyclic(Rest)];
encode_cyclic(Rest) ->
    Rest.

-doc """
Takes as input a string encoded with `encode_cyclic/1`. Returns the decoded
string.
""".
-spec decode_cyclic(S :: string()) -> string().
decode_cyclic([B, C, A | Rest]) ->
    [A, B, C | decode_cyclic(Rest)];
decode_cyclic(Rest) ->
    Rest.
